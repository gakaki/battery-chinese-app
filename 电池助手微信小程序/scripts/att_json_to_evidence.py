#!/usr/bin/env python3
"""
Convert a Wireshark/tshark JSON export containing btatt packets into a rough
evidence CSV. This is intentionally conservative: it extracts packet time,
ATT opcode, handle, UUID-like fields, and payload-like values when Wireshark
exposes them. Human review is still required.

Example:
  tshark -r captures/extracted/0_btsnoop_hci.log -Y btatt -T json \
    > captures/att_packets.json
  python3 scripts/att_json_to_evidence.py captures/att_packets.json \
    > captures/att_evidence.csv
"""

from __future__ import annotations

import csv
import json
import sys
from typing import Any


OPERATION_BY_OPCODE = {
    "0x08": "read_by_type_req",
    "0x09": "read_by_type_resp",
    "0x0a": "read_req",
    "0x0b": "read_resp",
    "0x12": "write_req",
    "0x13": "write_resp",
    "0x52": "write_cmd",
    "0x1b": "notify",
    "0x1d": "indicate",
}


def walk(obj: Any, path: str = ""):
    if isinstance(obj, dict):
        for key, value in obj.items():
            next_path = f"{path}.{key}" if path else key
            yield next_path, value
            yield from walk(value, next_path)
    elif isinstance(obj, list):
        for idx, value in enumerate(obj):
            yield from walk(value, f"{path}[{idx}]")


def first_value(layers: dict[str, Any], suffixes: tuple[str, ...]) -> str:
    for path, value in walk(layers):
        if isinstance(value, (str, int, float)):
            leaf = path.rsplit(".", 1)[-1]
            if leaf in suffixes or path.endswith(suffixes):
                return str(value)
    return ""


def collect_payload(layers: dict[str, Any]) -> str:
    preferred_suffixes = (
        "btatt.value",
        "btatt.handle_value",
        "btatt.value_raw",
        "btatt.value_tree.btatt.value",
    )
    for path, value in walk(layers):
        if isinstance(value, str) and path.endswith(preferred_suffixes):
            return normalize_hex(value)

    candidates: list[str] = []
    for path, value in walk(layers):
        if not isinstance(value, str):
            continue
        leaf = path.rsplit(".", 1)[-1].lower()
        if "value" in leaf or "data" in leaf:
            normalized = normalize_hex(value)
            if normalized:
                candidates.append(normalized)
    return candidates[0] if candidates else ""


def normalize_hex(value: str) -> str:
    value = value.strip().lower()
    if not value:
        return ""
    value = value.replace(":", "").replace(" ", "").replace("-", "")
    if value.startswith("0x"):
        value = value[2:]
    if len(value) % 2 != 0:
        return ""
    if all(ch in "0123456789abcdef" for ch in value):
        return value
    return ""


def payload_len(payload_hex: str) -> int:
    return len(payload_hex) // 2 if payload_hex else 0


def operation(opcode: str) -> str:
    opcode = opcode.lower()
    if not opcode.startswith("0x") and opcode:
        try:
            opcode = f"0x{int(opcode):02x}"
        except ValueError:
            pass
    return OPERATION_BY_OPCODE.get(opcode, opcode)


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} captures/att_packets.json", file=sys.stderr)
        return 2

    with open(sys.argv[1], "r", encoding="utf-8") as f:
        packets = json.load(f)

    writer = csv.DictWriter(
        sys.stdout,
        fieldnames=[
            "packet_no",
            "time",
            "operation",
            "opcode",
            "handle",
            "service_uuid",
            "char_uuid",
            "direction",
            "payload_hex",
            "payload_len",
            "note",
        ],
    )
    writer.writeheader()

    for packet in packets:
        layers = packet.get("_source", {}).get("layers", {})
        frame = layers.get("frame", {})
        btatt = layers.get("btatt", {})

        opcode = first_value({"btatt": btatt}, ("btatt.opcode", "opcode"))
        handle = first_value({"btatt": btatt}, ("btatt.handle", "handle"))
        uuid = first_value({"btatt": btatt}, ("btatt.uuid128", "btatt.uuid16", "uuid128", "uuid16"))
        payload = collect_payload({"btatt": btatt})

        writer.writerow(
            {
                "packet_no": frame.get("frame.number", ""),
                "time": frame.get("frame.time_iso8601", frame.get("frame.time", "")),
                "operation": operation(opcode),
                "opcode": opcode,
                "handle": handle,
                "service_uuid": "",
                "char_uuid": uuid,
                "direction": "",
                "payload_hex": payload,
                "payload_len": payload_len(payload),
                "note": "auto-extracted; review in Wireshark",
            }
        )

    return 0


if __name__ == "__main__":
    raise SystemExit(main())

