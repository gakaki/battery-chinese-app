#!/usr/bin/env python3
"""Read authorized Mingtang BMS battery data.

This client mirrors the public app request signing observed in the APK/H5
bundle. It does not bypass authentication: use your own account or an existing
sid/userkey issued to you by the official app.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import sys
import time
import urllib.parse
import urllib.request
from dataclasses import dataclass
from pathlib import Path
from typing import Any


BASE_URL = "https://app.mtbms.com:883/index.php/app/v1.0/"


def _now_seconds() -> str:
    return str(int(time.time()))


def _md5(text: str) -> str:
    return hashlib.md5(text.encode("utf-8")).hexdigest()


def _compact_json(value: Any) -> str:
    return json.dumps(value, ensure_ascii=False, separators=(",", ":"))


def sign_params(params: dict[str, Any], userkey: str) -> str:
    """Match APK/H5 token algorithm: sorted non-empty key=value joined by & + userkey."""
    parts: list[str] = []
    for key in sorted(params):
        value = params[key]
        if value is None or value == "":
            continue
        if isinstance(value, (dict, list)):
            value = _compact_json(value)
        parts.append(f"{key}={value}")
    return _md5("&".join(parts) + userkey)


def post_form(path: str, params: dict[str, Any], timeout: float = 30.0) -> dict[str, Any]:
    url = path if path.startswith("http") else urllib.parse.urljoin(BASE_URL, path)
    encoded = urllib.parse.urlencode(params).encode("utf-8")
    request = urllib.request.Request(
        url,
        data=encoded,
        headers={
            "Content-Type": "application/x-www-form-urlencoded",
            "Accept": "application/json, text/plain, */*",
            "User-Agent": "MingTangBatteryMonitor/0.1",
        },
        method="POST",
    )
    with urllib.request.urlopen(request, timeout=timeout) as response:
        payload = response.read().decode("utf-8", errors="replace")
    try:
        return json.loads(payload)
    except json.JSONDecodeError:
        return {"result": "0", "message": "Non-JSON response", "raw": payload}


@dataclass
class Config:
    username: str = ""
    password: str = ""
    sid: str = ""
    userkey: str = ""
    key: str = ""
    device_number: str = ""
    device_id: str = ""
    lang: str = "zh_CN"
    h5versions: str = "mt_v1.1"
    poll_seconds: int = 10
    include_graph: bool = False

    @classmethod
    def from_file(cls, path: Path) -> "Config":
        data: dict[str, Any] = {}
        if path.exists():
            data = json.loads(path.read_text("utf-8"))
        env_map = {
            "username": "MT_BMS_USERNAME",
            "password": "MT_BMS_PASSWORD",
            "sid": "MT_BMS_SID",
            "userkey": "MT_BMS_USERKEY",
            "key": "MT_BMS_KEY",
            "device_number": "MT_BMS_DEVICE_NUMBER",
            "device_id": "MT_BMS_DEVICE_ID",
        }
        for field, env_name in env_map.items():
            if os.getenv(env_name):
                data[field] = os.environ[env_name]
        return cls(**{k: v for k, v in data.items() if k in cls.__dataclass_fields__})


class MingTangClient:
    def __init__(self, config: Config):
        self.config = config

    def common_params(self, *, h5: bool = False) -> dict[str, Any]:
        params: dict[str, Any] = {
            "key": self.config.key,
            "temptime": _now_seconds(),
            "apiversions": "v1.0",
            "lang": self.config.lang,
        }
        if self.config.sid:
            params["sid"] = self.config.sid
        if h5:
            params["h5versions"] = self.config.h5versions
        return params

    def signed(self, params: dict[str, Any]) -> dict[str, Any]:
        if not self.config.userkey:
            raise RuntimeError("Missing userkey. Login first or set sid/userkey in config.")
        signed_params = dict(params)
        signed_params["token"] = sign_params(signed_params, self.config.userkey)
        return signed_params

    def login(self) -> dict[str, Any]:
        if not self.config.username or not self.config.password:
            raise RuntimeError("Missing username/password.")
        params = {
            "username": self.config.username,
            "password": self.config.password,
            "loginDevice": self.config.key,
            "loginDeviceType": "1",
            **self.common_params(h5=False),
        }
        # Login token is signed with the current local userkey. The official app
        # uses an empty userkey before login.
        params["token"] = sign_params(params, self.config.userkey or "")
        response = post_form("login", params)
        data = response.get("data") or {}
        if str(response.get("result")) == "1":
            self.config.sid = str(data.get("sid", ""))
            self.config.userkey = str(data.get("userkey", ""))
        return response

    def get_device_info(self, number: str | None = None) -> dict[str, Any]:
        params = {
            "number": number or self.config.device_number,
            **self.common_params(h5=False),
        }
        return post_form("device/getAppDeviceInfo", self.signed(params))

    def get_realtime_info(self, device_id: str | None = None) -> dict[str, Any]:
        params = {
            "device_id": device_id or self.config.device_id,
            **self.common_params(h5=True),
        }
        return post_form("device/appRealtimeInfo", self.signed(params))

    def get_graph_data(self, device_number: str | None = None, date: str | None = None) -> dict[str, Any]:
        # The H5 route names this query value "device_id", but the native app
        # passes the device number into the diagram URL.
        params = {
            "devId": device_number or self.config.device_number or self.config.device_id,
            "datetime": date or time.strftime("%Y-%-m-%-d"),
            **self.common_params(h5=True),
        }
        return post_form("device/appGetGraphData", self.signed(params))

    def get_bms_auth(self, device_id: str | None = None) -> dict[str, Any]:
        params = {
            "device_id": device_id or self.config.device_id,
            **self.common_params(h5=True),
        }
        return post_form("device/bmsAuth", self.signed(params))

    def list_devices(
        self,
        *,
        status: str = "0",
        keyword: str = "",
        page: int = 1,
        limit: int = 50,
        user_type: str = "",
        user_id: str = "",
    ) -> dict[str, Any]:
        params = {
            "status": status,
            "device_ion": keyword,
            "user_type": user_type,
            "user_id": user_id,
            "page": str(page),
            "limit": str(limit),
            **self.common_params(h5=False),
        }
        return post_form("applist/getListExt", self.signed(params))

    def autodiscover_device(self) -> dict[str, Any]:
        response = self.list_devices()
        rows = ((response.get("data") or {}).get("rows") or []) if isinstance(response, dict) else []
        if rows:
            first = rows[0]
            self.config.device_number = str(first.get("number") or self.config.device_number)
            self.config.device_id = str(first.get("id") or self.config.device_id)
        elif self.config.username and not self.config.device_number:
            self.config.device_number = self.config.username
        if self.config.device_number and not self.config.device_id:
            info = self.get_device_info(self.config.device_number)
            if str(info.get("result")) == "1":
                self.config.device_id = str((info.get("data") or {}).get("id", ""))
                response = {"list": response, "deviceInfo": info}
        return response

    def snapshot(self, *, include_graph: bool | None = None) -> dict[str, Any]:
        info: dict[str, Any] | None = None
        realtime: dict[str, Any] | None = None
        graph: dict[str, Any] | None = None
        if include_graph is None:
            include_graph = self.config.include_graph
        if self.config.device_number:
            info = self.get_device_info()
            if str(info.get("result")) == "1" and not self.config.device_id:
                self.config.device_id = str((info.get("data") or {}).get("id", ""))
        if self.config.device_id:
            realtime = self.get_realtime_info()
        if include_graph and self.config.device_number:
            graph = self.get_graph_data()
        return normalize_snapshot(info, realtime, graph)

    def snapshot_with_reauth(self, *, include_graph: bool | None = None, config_path: Path | None = None) -> dict[str, Any]:
        result = self.snapshot(include_graph=include_graph)
        if not is_login_expired(result):
            return result
        login_result = self.login()
        if str(login_result.get("result")) != "1":
            result["reauth_attempted"] = True
            result["reauth_ok"] = False
            result["reauth_message"] = login_result.get("message", "")
            return result
        if config_path is not None:
            save_config(config_path, self.config)
        self.autodiscover_device()
        if config_path is not None:
            save_config(config_path, self.config)
        retry = self.snapshot(include_graph=include_graph)
        if isinstance(retry, dict):
            retry["reauth_attempted"] = True
            retry["reauth_ok"] = True
        return retry


def _last(items: Any) -> Any:
    if isinstance(items, list) and items:
        return items[-1]
    return None


def normalize_snapshot(
    info: dict[str, Any] | None,
    realtime: dict[str, Any] | None,
    graph: dict[str, Any] | None = None,
) -> dict[str, Any]:
    info_data = (info or {}).get("data") or {}
    rt_data = (realtime or {}).get("data") or {}
    graph_data = (graph or {}).get("data") or {}
    bms = graph_data.get("bms") or rt_data.get("bms") or {}
    result = {
        "ok": str((realtime or info or {}).get("result", "")) == "1",
        "message": (realtime or info or {}).get("message", ""),
        "device_id": rt_data.get("id") or info_data.get("id"),
        "number": rt_data.get("device_number") or info_data.get("number"),
        "name": rt_data.get("name") or info_data.get("name"),
        "soc_percent": rt_data.get("soc") or rt_data.get("leftPer") or info_data.get("soc") or _last(bms.get("leftPer")),
        "left_soc_ah": rt_data.get("leftSoc") or _last(bms.get("leftSoc")),
        "voltage_v": rt_data.get("volt") or rt_data.get("batV") or info_data.get("volt") or _last(bms.get("batV")),
        "charge_current_a": rt_data.get("chCur") or rt_data.get("cc") or info_data.get("chCur") or _last(bms.get("cc")),
        "discharge_current_a": rt_data.get("dChCur") or rt_data.get("dcc") or info_data.get("dChCur") or _last(bms.get("dcc")),
        "max_cell_v": rt_data.get("maxV") or _last(bms.get("maxV")),
        "min_cell_v": rt_data.get("minV") or _last(bms.get("minV")),
        "delta_mv": rt_data.get("offsetV") or _last(bms.get("offsetV")),
        "cell_v": rt_data.get("cellV") or _last(bms.get("cellV")),
        "lat": rt_data.get("lat") or info_data.get("lat"),
        "lng": rt_data.get("lng") or info_data.get("lng"),
        "locatetime": rt_data.get("locatetime") or rt_data.get("gpsTime") or info_data.get("locatetime"),
        "raw_info_result": (info or {}).get("result"),
        "raw_realtime_result": (realtime or {}).get("result"),
        "raw_graph_result": (graph or {}).get("result"),
    }
    return {k: v for k, v in result.items() if v not in (None, "")}


def is_login_expired(payload: dict[str, Any] | None) -> bool:
    if not isinstance(payload, dict):
        return False
    text = " ".join(
        str(payload.get(key, ""))
        for key in ("message", "error", "reauth_message")
    )
    return "登录失效" in text or "重新登录" in text or "login" in text.lower() and "invalid" in text.lower()


def save_config(path: Path, config: Config) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(config.__dict__, ensure_ascii=False, indent=2) + "\n", "utf-8")
    try:
        path.chmod(0o600)
    except OSError:
        pass


def default_config_path() -> Path:
    return Path(os.environ.get("MT_BMS_CONFIG", Path.home() / ".config" / "mt-battery-monitor" / "config.json"))


def main() -> int:
    parser = argparse.ArgumentParser(description="Authorized Mingtang BMS API client")
    parser.add_argument("--config", type=Path, default=default_config_path())
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("login")
    sub.add_parser("device-info")
    sub.add_parser("realtime")
    sub.add_parser("graph")
    sub.add_parser("auth")
    sub.add_parser("list-devices")
    sub.add_parser("autodiscover")
    snapshot_parser = sub.add_parser("snapshot")
    snapshot_parser.add_argument("--with-graph", action="store_true")
    args = parser.parse_args()

    config = Config.from_file(args.config)
    client = MingTangClient(config)
    try:
        if args.command == "login":
            result = client.login()
            if str(result.get("result")) == "1":
                save_config(args.config, config)
        elif args.command == "device-info":
            result = client.get_device_info()
        elif args.command == "realtime":
            result = client.get_realtime_info()
        elif args.command == "graph":
            result = client.get_graph_data()
        elif args.command == "auth":
            result = client.get_bms_auth()
        elif args.command == "list-devices":
            result = client.list_devices()
        elif args.command == "autodiscover":
            result = client.autodiscover_device()
            save_config(args.config, config)
        else:
            result = client.snapshot_with_reauth(include_graph=args.with_graph, config_path=args.config)
    except Exception as exc:
        result = {"ok": False, "error": str(exc)}
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return 0 if not isinstance(result, dict) or result.get("ok", True) is not False else 1


if __name__ == "__main__":
    raise SystemExit(main())
