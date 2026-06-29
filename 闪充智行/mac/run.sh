#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

CONFIG_PATH="${SCZX_CONFIG:-$PWD/config.local.json}"
mkdir -p .build/mac
swiftc mac/SCZXBatteryMonitor.swift -o .build/mac/sczx-battery-monitor
SCZX_CONFIG="$CONFIG_PATH" .build/mac/sczx-battery-monitor
