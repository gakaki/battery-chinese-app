#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 captures/ble-bms-bugreport.zip [output_dir]" >&2
  exit 2
fi

bugreport_zip="$1"
output_dir="${2:-captures/extracted}"

if [[ ! -f "$bugreport_zip" ]]; then
  echo "Bugreport zip not found: $bugreport_zip" >&2
  exit 1
fi

mkdir -p "$output_dir"
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

unzip -q "$bugreport_zip" -d "$tmp_dir"

mapfile -t candidates < <(find "$tmp_dir" -type f \( \
  -name 'btsnoop_hci.log' -o \
  -name '*btsnoop*.log' -o \
  -path '*/bluetooth/logs/*' \
\) | sort)

if [[ "${#candidates[@]}" -eq 0 ]]; then
  echo "No btsnoop candidates found in $bugreport_zip" >&2
  exit 1
fi

idx=0
for file in "${candidates[@]}"; do
  base="$(basename "$file")"
  target="$output_dir/${idx}_${base}"
  cp "$file" "$target"
  shasum -a 256 "$target"
  idx=$((idx + 1))
done

echo "Extracted ${#candidates[@]} candidate file(s) into $output_dir"

