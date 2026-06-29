export const STATUS = {
  REST: "静止中",
  CHARGING: "充电中",
  DISCHARGING: "放电中"
};

export const ALARM_TEXT = {
  chargeOvercurrent: "充电过流",
  dischargeOvercurrent: "放电过流",
  shortCircuitProtection: "短路保护",
  highChargeTemperature: "充电高温",
  highDischargeTemperature: "放电高温",
  lowChargeTemperature: "充电低温",
  lowDischargeTemperature: "放电低温",
  chargeMosBroken: "充电MOS坏",
  dischargeMosBroken: "放电MOS坏",
  cellOvervoltageProtection: "单体过压保护",
  cellUndervoltageProtection: "单体欠压保护"
};

export const PACKET_TYPES = Object.freeze({
  PROTECTION_SETTINGS: 0x83,
  TOTAL_COUNTERS: 0xca,
  BT_CODE: 0x18,
  TELEMETRY: 0x3a,
  ALARMS: 0x07
});

export const DEFAULT_BATTERY_STATE = Object.freeze({
  bluetoothCode: "",
  totalVoltage: 0,
  current: 0,
  currentDirection: 0,
  statusText: "--",
  restTime: "",
  soc: 0,
  remainingAh: 0,
  healthPercent: 0,
  currentCapacity: 0,
  designCapacity: 0,
  seriesCount: 0,
  cellVoltages: [],
  maxVoltage: 0,
  maxVoltageIndex: 0,
  minVoltage: 0,
  minVoltageIndex: 0,
  voltageSpread: 0,
  cellTemperature: 0,
  boxTemperature: 0,
  mosTemperature: 0,
  totalInput: 0,
  totalOutput: 0,
  alarms: [],
  updateTime: "--"
});

export const DEFAULT_PROTECTION_STATE = Object.freeze({
  cellOverVoltage: 0,
  cellOverVoltageRecovery: 0,
  cellOverVoltageDelay: 0,
  cellUnderVoltage: 0,
  cellUnderVoltageRecovery: 0,
  cellUnderVoltageDelay: 0,
  chargeOverCurrent: 0,
  chargeOverCurrentDelay: 0,
  dischargeOverCurrent: 0,
  dischargeOverCurrentDelay: 0
});

// The original page imports these byte arrays from webpack module `f641`.
// That module is hidden inside DCloud app-confusion data in the APK, so keep
// write-command templates explicit and replaceable instead of inventing bytes.
export const COMMAND_TEMPLATES = {
  updateBluetooth1: null,
  updateBluetooth2: null,
  updateBluetooth3: null,
  updateBluetooth4: null,
  updateBluetooth5: null,
  updateBluetooth6: null,
  setChargeMosOn: null,
  setChargeMosOff: null,
  setDischargeMosOn: null,
  setDischargeMosOff: null,
  setBalanceOn: null,
  setBalanceOff: null,
  setFanOn: null,
  setFanOff: null,
  clearAlarm: null,
  clearAlarmNoResponse: null,
  setChargeMatchOn: null,
  setChargeMatchOff: null,
  sleep: null,
  reinit: null,
  setBluetoothCode: null,
  setDesignCapacity: null,
  setCurrentCapacity: null,
  setCellOverVoltage: null,
  setCellOverVoltageRecovery: null,
  setCellOverVoltageDelay: null,
  setCellUnderVoltage: null,
  setCellUnderVoltageRecovery: null,
  setCellUnderVoltageDelay: null,
  setChargeOverCurrent: null,
  setChargeOverCurrentDelay: null,
  setDischargeOverCurrent: null,
  setDischargeOverCurrentDelay: null,
  setMosOverTemp: null,
  setMosRecoveryTemp: null
};

// Read frames are reconstructed from the visible packet family. If a target BMS
// only accepts the exact obfuscated `f641` command table, replace these bytes
// with device-verified templates and keep the parser below unchanged.
export const POLL_COMMANDS = [
  { name: "读取主遥测", type: PACKET_TYPES.TELEMETRY, bytes: buildReadCommand(PACKET_TYPES.TELEMETRY) },
  { name: "读取告警", type: PACKET_TYPES.ALARMS, bytes: buildReadCommand(PACKET_TYPES.ALARMS) },
  { name: "读取保护参数", type: PACKET_TYPES.PROTECTION_SETTINGS, bytes: buildReadCommand(PACKET_TYPES.PROTECTION_SETTINGS) },
  { name: "读取累计充放电", type: PACKET_TYPES.TOTAL_COUNTERS, bytes: buildReadCommand(PACKET_TYPES.TOTAL_COUNTERS) },
  { name: "读取蓝牙编号", type: PACKET_TYPES.BT_CODE, bytes: buildReadCommand(PACKET_TYPES.BT_CODE) }
];

export function createBatteryState() {
  return clone(DEFAULT_BATTERY_STATE);
}

export function createProtectionState() {
  return clone(DEFAULT_PROTECTION_STATE);
}

export function clone(value) {
  return JSON.parse(JSON.stringify(value));
}

export function bytesToArrayBuffer(bytes) {
  return new Uint8Array(bytes).buffer;
}

export function arrayBufferToBytes(buffer) {
  return Array.from(new Uint8Array(buffer));
}

export function toBytes(value) {
  if (!value) return [];
  if (value instanceof ArrayBuffer) return arrayBufferToBytes(value);
  if (ArrayBuffer.isView(value)) {
    return Array.from(new Uint8Array(value.buffer, value.byteOffset, value.byteLength));
  }
  if (Array.isArray(value)) return value.map((item) => Number(item || 0) & 255);
  return [];
}

export function bytesToHex(bytes, separator = "-") {
  return toBytes(bytes)
    .map((byte) => byte.toString(16).padStart(2, "0"))
    .join(separator);
}

export function asciiToHexNumber(text) {
  if (!text) return 0;
  const hex = Array.from(text)
    .map((char) => char.charCodeAt(0).toString(16))
    .join("");
  return Number(`0x${hex}`);
}

export function hexByteToAscii(hexText) {
  const normalized = hexText.trim().replace(/^0x/i, "");
  if (!normalized || normalized.length % 2 !== 0) return "";
  const chars = [];
  for (let index = 0; index < normalized.length; index += 2) {
    chars.push(String.fromCharCode(parseInt(normalized.slice(index, index + 2), 16)));
  }
  return chars.join("");
}

export function readU16(bytes, offset) {
  return ((bytes[offset] || 0) << 8) + (bytes[offset + 1] || 0);
}

export function readU32(bytes, offset) {
  return (
    ((bytes[offset] || 0) * 16777216) +
    ((bytes[offset + 1] || 0) * 65536) +
    ((bytes[offset + 2] || 0) * 256) +
    (bytes[offset + 3] || 0)
  );
}

export function normalizeTemperature(raw) {
  return raw > 100 ? 100 - raw : raw;
}

export function formatTime(date = new Date()) {
  const pad = (value) => String(value).padStart(2, "0");
  return `${date.getFullYear()}/${pad(date.getMonth() + 1)}/${pad(date.getDate())} ${pad(
    date.getHours()
  )}:${pad(date.getMinutes())}:${pad(date.getSeconds())}`;
}

export function additiveChecksum(bytes, length = bytes.length) {
  let total = 0;
  for (let index = 0; index < length; index += 1) total += Number(bytes[index] || 0);
  return total;
}

export function complementChecksum(bytes, length = bytes.length) {
  const next = bytes.slice();
  let total = 0;
  for (let index = 1; index < length - 3; index += 1) total += next[index] % 65536;
  total = 65536 - total;
  next[length - 3] = Math.floor(total / 256);
  next[length - 2] = total % 256;
  return next;
}

export function crc16ModbusSwapped(bytes, length = bytes.length) {
  let crc = 65535;
  for (let index = 0; index < length; index += 1) {
    let value = bytes[index] || 0;
    for (let bit = 0; bit < 8; bit += 1) {
      crc = (value ^ crc) & 1 ? (crc >> 1) ^ 40961 : crc >> 1;
      value >>= 1;
    }
  }
  return ((crc << 8) | (crc >> 8)) & 65535;
}

export function writeCrc16(bytes, length = bytes.length) {
  const next = bytes.slice();
  const hasTail = next[length - 1] === 0x77;
  const checksumOffset = hasTail ? length - 3 : length - 2;
  const crc = crc16ModbusSwapped(next, checksumOffset) & 65535;
  next[checksumOffset] = crc >> 8;
  next[checksumOffset + 1] = crc & 255;
  return next;
}

export function writeU16(bytes, offset, value) {
  const normalized = Number(65535 & Math.round(Number(value) || 0));
  bytes[offset] = normalized >> 8;
  bytes[offset + 1] = normalized & 255;
  return bytes;
}

export function buildReadCommand(type) {
  return writeCrc16([0xdd, 0xa5, Number(type) & 255, 0x00, 0xff, 0xff, 0x77], 7);
}

export function buildWriteCommand(type, payload = []) {
  const data = toBytes(payload);
  return complementChecksum([0xdd, 0x5a, Number(type) & 255, data.length, ...data, 0xff, 0xff, 0x77]);
}

export function buildTextCommand(type, text, maxLength = 24) {
  const data = String(text || "")
    .slice(0, maxLength)
    .split("")
    .map((char) => char.charCodeAt(0) & 255);
  while (data.length < maxLength) data.push(0x20);
  return buildWriteCommand(type, data);
}

export function buildScaledUInt16Command(type, value, scale = 1) {
  const payload = [0x00, 0x00];
  writeU16(payload, 0, Number(value || 0) * scale);
  return buildWriteCommand(type, payload);
}

export function buildMosTemperatureCommand(type, celsius) {
  return buildScaledUInt16Command(type, Number(celsius || 0) * 10 + 2731);
}

export function parsePacket(bytes, now = new Date()) {
  bytes = toBytes(bytes);
  if (!bytes || bytes.length < 5) {
    return { type: "invalid", error: "packet too short", raw: bytes || [] };
  }

  const code = bytes[2];

  if (code === 0x83 && bytes.length > 65) {
    return {
      type: "protection",
      protection: parseProtectionSettings(bytes),
      raw: bytes
    };
  }

  if (code === 0xca) {
    return {
      type: "totals",
      totals: {
        totalInput: Number((readOriginalCounter(bytes, 5) / 1000).toFixed(1)),
        totalOutput: Number((readOriginalCounter(bytes, 9) / 1000).toFixed(1))
      },
      raw: bytes
    };
  }

  const expectedCrcOffset = code + 3;
  if (bytes.length <= expectedCrcOffset + 1) {
    return { type: "invalid", code, error: "packet length does not contain crc", raw: bytes };
  }

  const actualCrc = readU16(bytes, expectedCrcOffset);
  const expectedCrc = crc16ModbusSwapped(bytes, expectedCrcOffset) & 65535;
  if (actualCrc !== expectedCrc) {
    return { type: "crc-error", code, actualCrc, expectedCrc, raw: bytes };
  }

  if (code === 0x18) {
    return {
      type: "bluetooth-code",
      bluetoothCode: parseBluetoothCode(bytes),
      raw: bytes
    };
  }

  if (code === 0x3a) {
    return {
      type: "main-status",
      battery: parseMainStatus(bytes, now),
      raw: bytes
    };
  }

  if (code === 0x07) {
    return {
      type: "alarms",
      alarms: parseAlarms(bytes),
      updateTime: formatTime(now),
      raw: bytes
    };
  }

  return { type: "unknown", code, raw: bytes };
}

export function readOriginalCounter(bytes, offset) {
  return (
    ((bytes[offset] || 0) * 4294967296) +
    ((bytes[offset + 1] || 0) * 65536) +
    ((bytes[offset + 2] || 0) * 256) +
    (bytes[offset + 3] || 0)
  );
}

export function parseProtectionSettings(bytes) {
  return {
    cellOverVoltage: readU16(bytes, 10),
    cellOverVoltageRecovery: readU16(bytes, 12),
    cellOverVoltageDelay: readU16(bytes, 14) / 2,
    cellUnderVoltage: readU16(bytes, 30),
    cellUnderVoltageRecovery: readU16(bytes, 32),
    cellUnderVoltageDelay: readU16(bytes, 34) / 2,
    chargeOverCurrent: readU16(bytes, 50) / 100,
    chargeOverCurrentDelay: readU16(bytes, 54) / 4,
    dischargeOverCurrent: readU16(bytes, 60) / 100,
    dischargeOverCurrentDelay: readU16(bytes, 64) / 4
  };
}

export function parseBluetoothCode(bytes) {
  let code = "";
  for (let offset = 3; offset <= 26; offset += 1) {
    code += hexByteToAscii((bytes[offset] || 0).toString(16));
  }
  return code;
}

export function parseMainStatus(bytes, now = new Date()) {
  const totalVoltage = readU16(bytes, 3) / 100;
  const seriesCount = readU16(bytes, 5);
  const soc = readU16(bytes, 7);
  const remainingAh = readU16(bytes, 9) / 100;
  const healthPercent = readU16(bytes, 11);
  const rawCurrent = readU16(bytes, 13);

  let signedCurrent = 0;
  let statusText = STATUS.REST;
  let restTime = "";
  if (rawCurrent > 0 && rawCurrent < 25536) {
    signedCurrent = rawCurrent / 100;
    statusText = STATUS.CHARGING;
    if (remainingAh > 0 && soc > 0 && signedCurrent > 0) {
      restTime = `${(((100 * remainingAh) / soc - remainingAh) / signedCurrent).toFixed(2)}小时充满`;
    }
  } else if (rawCurrent !== 0) {
    signedCurrent = (rawCurrent - 65536) / 100;
    statusText = STATUS.DISCHARGING;
    if (signedCurrent !== 0) restTime = `${Math.abs(remainingAh / signedCurrent).toFixed(2)}小时放完`;
  }

  const boxTemperature = normalizeTemperature(readU16(bytes, 15));
  const cellTemperature = normalizeTemperature(readU16(bytes, 17));
  const mosTemperature = normalizeTemperature(readU16(bytes, 19));
  const cellVoltages = [];
  for (let cell = 0; cell < seriesCount; cell += 1) {
    const offset = 21 + cell * 2;
    if (offset + 1 >= bytes.length) break;
    cellVoltages.push(readU16(bytes, offset) / 1000);
  }

  const voltageStats = summarizeVoltages(cellVoltages);
  const currentCapacity = remainingAh > 0 && soc > 0 ? Number(((remainingAh / soc) * 100).toFixed(0)) : 0;
  const designCapacity =
    currentCapacity > 0 && healthPercent > 0
      ? Number((currentCapacity / (healthPercent / 100)).toFixed(0))
      : 0;

  return {
    totalVoltage,
    current: Math.abs(signedCurrent),
    currentDirection: signedCurrent === 0 ? 0 : signedCurrent > 0 ? 1 : -1,
    statusText,
    restTime,
    soc,
    remainingAh,
    healthPercent,
    currentCapacity,
    designCapacity,
    seriesCount,
    cellVoltages,
    boxTemperature,
    cellTemperature,
    mosTemperature,
    updateTime: formatTime(now),
    ...voltageStats
  };
}

export function summarizeVoltages(cellVoltages) {
  if (!cellVoltages.length) {
    return {
      maxVoltage: 0,
      maxVoltageIndex: 0,
      minVoltage: 0,
      minVoltageIndex: 0,
      voltageSpread: 0
    };
  }
  let maxVoltage = cellVoltages[0];
  let minVoltage = cellVoltages[0];
  let maxVoltageIndex = 1;
  let minVoltageIndex = 1;
  cellVoltages.forEach((value, index) => {
    if (value > maxVoltage) {
      maxVoltage = value;
      maxVoltageIndex = index + 1;
    }
    if (value < minVoltage) {
      minVoltage = value;
      minVoltageIndex = index + 1;
    }
  });
  return {
    maxVoltage,
    maxVoltageIndex,
    minVoltage,
    minVoltageIndex,
    voltageSpread: Number((maxVoltage - minVoltage).toFixed(3))
  };
}

export function parseAlarms(bytes) {
  const alarms = [];
  const first = bytes[3] || 0;
  const second = bytes[4] || 0;
  if (first & 4) alarms.push(ALARM_TEXT.chargeOvercurrent);
  if (first & 8) alarms.push(ALARM_TEXT.dischargeOvercurrent);
  if (first & 16) alarms.push(ALARM_TEXT.shortCircuitProtection);
  if (first & 32) alarms.push(ALARM_TEXT.highChargeTemperature);
  if (first & 64) alarms.push(ALARM_TEXT.highDischargeTemperature);
  if (first & 128) alarms.push(ALARM_TEXT.lowChargeTemperature);
  if (second & 1) alarms.push(ALARM_TEXT.lowDischargeTemperature);
  if (second & 2) alarms.push(ALARM_TEXT.chargeMosBroken);
  if (second & 4) alarms.push(ALARM_TEXT.dischargeMosBroken);
  if ((second & 240) || (bytes[5] & 255) || (bytes[6] & 255)) {
    alarms.push(ALARM_TEXT.cellOvervoltageProtection);
  }
  if ((bytes[7] & 255) || (bytes[8] & 255) || (bytes[9] & 255)) {
    alarms.push(ALARM_TEXT.cellUndervoltageProtection);
  }
  return alarms;
}

export function createPacketAssembler() {
  let collecting = false;
  let packet = [];

  return {
    reset() {
      collecting = false;
      packet = [];
    },
    begin() {
      collecting = true;
      packet = [];
    },
    push(input, now = new Date()) {
      const bytes = toBytes(input);
      if (!bytes.length) return null;

      if (bytes.length === 20) {
        collecting = true;
        packet.push(...bytes);
        return null;
      }

      if (collecting) {
        packet.push(...bytes);
        const result = parsePacket(packet, now);
        this.reset();
        return result;
      }

      return parsePacket(bytes, now);
    }
  };
}

export function buildCommand(template, patches = [], options = {}) {
  if (!template || !template.length) {
    throw new Error("Command template is not configured");
  }
  let bytes = template.slice();
  patches.forEach(({ offset, value, scale = 1 }) => {
    const scaled = Number(value) * scale;
    const normalized = Number(65535 & Math.round(scaled));
    bytes[offset] = normalized >> 8;
    bytes[offset + 1] = normalized & 255;
  });

  if (options.checksum === "additive") {
    const total = additiveChecksum(bytes, bytes.length - 4);
    bytes[bytes.length - 2] = total >> 8;
    bytes[bytes.length - 1] = total & 255;
    return bytes;
  }

  return complementChecksum(bytes, bytes.length);
}

export function buildBluetoothCodeCommand(template, code) {
  if (String(code).length !== 24) {
    throw new Error("蓝牙码不是24位");
  }
  if (!template || !template.length) {
    throw new Error("Command template is not configured");
  }
  const bytes = template.slice();
  String(code)
    .split("")
    .forEach((char, index) => {
      bytes[9 + index] = asciiToHexNumber(char);
    });
  return complementChecksum(bytes, bytes.length);
}
