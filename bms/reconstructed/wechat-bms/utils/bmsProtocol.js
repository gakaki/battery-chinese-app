const PACKET_TYPES = {
  PROTECTION_SETTINGS: 0x83,
  TOTAL_COUNTERS: 0xca,
  BT_CODE: 0x18,
  TELEMETRY: 0x3a,
  ALARMS: 0x07
};

const ALARM_BITS = [
  { byte: 3, mask: 0x04, text: "充电过流" },
  { byte: 3, mask: 0x08, text: "放电过流" },
  { byte: 3, mask: 0x10, text: "短路保护" },
  { byte: 3, mask: 0x20, text: "充电高温" },
  { byte: 3, mask: 0x40, text: "放电高温" },
  { byte: 3, mask: 0x80, text: "充电低温" },
  { byte: 4, mask: 0x01, text: "放电低温" },
  { byte: 4, mask: 0x02, text: "充电 MOS 损坏" },
  { byte: 4, mask: 0x04, text: "放电 MOS 损坏" }
];

// Read frames are reconstructed from the visible UniApp protocol family. If the
// target hardware requires the exact obfuscated `f641/cm` table, replace these
// bytes with device-verified command templates.
const POLL_COMMANDS = [
  { name: "读取主遥测", type: PACKET_TYPES.TELEMETRY, bytes: buildReadCommand(PACKET_TYPES.TELEMETRY) },
  { name: "读取告警", type: PACKET_TYPES.ALARMS, bytes: buildReadCommand(PACKET_TYPES.ALARMS) },
  { name: "读取保护参数", type: PACKET_TYPES.PROTECTION_SETTINGS, bytes: buildReadCommand(PACKET_TYPES.PROTECTION_SETTINGS) },
  { name: "读取累计充放电", type: PACKET_TYPES.TOTAL_COUNTERS, bytes: buildReadCommand(PACKET_TYPES.TOTAL_COUNTERS) },
  { name: "读取蓝牙编号", type: PACKET_TYPES.BT_CODE, bytes: buildReadCommand(PACKET_TYPES.BT_CODE) }
];

function toBytes(value) {
  if (!value) return [];
  if (value instanceof ArrayBuffer) return Array.prototype.slice.call(new Uint8Array(value));
  if (ArrayBuffer.isView(value)) return Array.prototype.slice.call(new Uint8Array(value.buffer, value.byteOffset, value.byteLength));
  if (Array.isArray(value)) return value.map(normalizeByte);
  return [];
}

function normalizeByte(value) {
  return Number(value || 0) & 0xff;
}

function readUInt16(bytes, offset) {
  return ((bytes[offset] || 0) << 8) + (bytes[offset + 1] || 0);
}

function writeUInt16(bytes, offset, value) {
  const safeValue = Math.max(0, Math.round(Number(value) || 0)) & 0xffff;
  bytes[offset] = (safeValue >> 8) & 0xff;
  bytes[offset + 1] = safeValue & 0xff;
  return bytes;
}

function charToHexString(text) {
  if (!text) return "";
  let output = "0x";
  for (let index = 0; index < text.length; index += 1) {
    output += text.charCodeAt(index).toString(16);
  }
  return output;
}

function hexByteToChar(hexByte) {
  const raw = String(hexByte || "").trim();
  const clean = raw.toLowerCase().indexOf("0x") === 0 ? raw.slice(2) : raw;
  if (clean.length % 2 !== 0) return "";
  let output = "";
  for (let index = 0; index < clean.length; index += 2) {
    output += String.fromCharCode(parseInt(clean.slice(index, index + 2), 16));
  }
  return output;
}

function additiveChecksum(bytes, len) {
  let sum = 0;
  for (let index = 0; index < len; index += 1) {
    sum += Number(bytes[index] || 0);
  }
  return sum;
}

function crc16(bytes, len) {
  let crc = 0xffff;
  for (let index = 0; index < len; index += 1) {
    let data = bytes[index] || 0;
    for (let bit = 0; bit < 8; bit += 1) {
      crc = (data ^ crc) & 1 ? (crc >> 1) ^ 0xa001 : crc >> 1;
      data >>= 1;
    }
  }
  return ((crc << 8) | (crc >> 8)) & 0xffff;
}

function writeComplementChecksum(bytes, len) {
  let sum = 0;
  for (let index = 1; index < len - 3; index += 1) {
    sum += bytes[index] % 65536;
  }
  const complement = (65536 - sum) & 0xffff;
  bytes[len - 3] = (complement >> 8) & 0xff;
  bytes[len - 2] = complement & 0xff;
  return bytes;
}

function writeCrc16(bytes, len) {
  const hasTail = bytes[len - 1] === 0x77;
  const checksumOffset = hasTail ? len - 3 : len - 2;
  const crc = crc16(bytes, checksumOffset);
  bytes[checksumOffset] = (crc >> 8) & 0xff;
  bytes[checksumOffset + 1] = crc & 0xff;
  return bytes;
}

function hasValidVisibleCrc(bytes) {
  const type = bytes[2];
  const lengthToCheck = type + 3;
  const high = bytes[type + 3];
  const low = bytes[type + 4];
  if (high === undefined || low === undefined) return true;
  return (crc16(bytes, lengthToCheck) & 0xffff) === (((high || 0) << 8) + (low || 0));
}

function createPacketAssembler() {
  let buffer = [];
  let accepting = false;

  return {
    reset() {
      buffer = [];
      accepting = false;
    },

    begin() {
      buffer = [];
      accepting = true;
    },

    push(chunk) {
      const bytes = toBytes(chunk);
      if (!accepting) {
        buffer = [];
        accepting = true;
      }
      buffer = buffer.concat(bytes);
      if (bytes.length === 20) {
        return null;
      }
      const packet = buffer.slice();
      buffer = [];
      accepting = false;
      return parsePacket(packet);
    }
  };
}

function parsePacket(input) {
  const bytes = toBytes(input);
  const type = bytes[2];
  const base = {
    ok: true,
    type,
    typeHex: type === undefined ? "" : "0x" + type.toString(16).padStart(2, "0"),
    raw: bytes
  };

  if (type === PACKET_TYPES.PROTECTION_SETTINGS && bytes.length > 20) {
    return Object.assign(base, { kind: "protectionSettings", data: parseProtectionSettings(bytes) });
  }

  if (type === PACKET_TYPES.TOTAL_COUNTERS) {
    return Object.assign(base, { kind: "totalCounters", data: parseTotalCounters(bytes) });
  }

  if (!hasValidVisibleCrc(bytes)) {
    return Object.assign(base, {
      ok: false,
      kind: "checksumError",
      error: "CRC 校验未通过"
    });
  }

  if (type === PACKET_TYPES.BT_CODE) {
    return Object.assign(base, { kind: "btCode", data: parseBtCode(bytes) });
  }

  if (type === PACKET_TYPES.TELEMETRY) {
    return Object.assign(base, { kind: "telemetry", data: parseTelemetry(bytes) });
  }

  if (type === PACKET_TYPES.ALARMS) {
    return Object.assign(base, { kind: "alarms", data: parseAlarms(bytes) });
  }

  return Object.assign(base, { kind: "unknown", data: {} });
}

function parseProtectionSettings(bytes) {
  return {
    cellOverVoltage: readUInt16(bytes, 10),
    cellOverVoltageRecovery: readUInt16(bytes, 12),
    cellOverVoltageDelay: readUInt16(bytes, 14) / 2,
    cellUnderVoltage: readUInt16(bytes, 30),
    cellUnderVoltageRecovery: readUInt16(bytes, 32),
    cellUnderVoltageDelay: readUInt16(bytes, 34) / 2,
    chargeOverCurrent: readUInt16(bytes, 50) / 100,
    chargeOverCurrentDelay: readUInt16(bytes, 54) / 4,
    dischargeOverCurrent: readUInt16(bytes, 60) / 100,
    dischargeOverCurrentDelay: readUInt16(bytes, 64) / 4
  };
}

function parseTotalCounters(bytes) {
  const totalInput = ((4294967296 * (bytes[5] || 0)) + (65536 * (bytes[6] || 0)) + (256 * (bytes[7] || 0)) + (bytes[8] || 0)) / 1000;
  const totalOutput = ((4294967296 * (bytes[9] || 0)) + (65536 * (bytes[10] || 0)) + (256 * (bytes[11] || 0)) + (bytes[12] || 0)) / 1000;
  return {
    totalInput: totalInput.toFixed(1),
    totalOutput: totalOutput.toFixed(1)
  };
}

function parseBtCode(bytes) {
  let code = "";
  for (let index = 3; index <= 26; index += 1) {
    code += hexByteToChar((bytes[index] || 0).toString(16).padStart(2, "0"));
  }
  return { btCode: code };
}

function normalizeTemperature(raw) {
  return raw > 100 ? 100 - raw : raw;
}

function parseTelemetry(bytes) {
  const voltage = readUInt16(bytes, 3) / 100;
  const seriesCount = readUInt16(bytes, 5);
  const soc = readUInt16(bytes, 7);
  const remainingAh = readUInt16(bytes, 9) / 100;
  const healthPercent = readUInt16(bytes, 11);
  const rawCurrent = readUInt16(bytes, 13);
  let signedCurrent = 0;
  let statusText = "静置";
  let statusFlag = 0;
  let restTime = "";

  if (rawCurrent > 0 && rawCurrent < 25536) {
    signedCurrent = rawCurrent / 100;
    statusText = "充电中";
    statusFlag = 2;
    if (signedCurrent > 0 && remainingAh > 0 && soc > 0) {
      restTime = "，" + (((100 * remainingAh) / soc - remainingAh) / signedCurrent).toFixed(2) + "小时充满";
    }
  } else if (rawCurrent >= 25536) {
    signedCurrent = (rawCurrent - 65536) / 100;
    statusText = "放电中";
    statusFlag = 1;
    if (signedCurrent !== 0) {
      restTime = "，" + Math.abs(remainingAh / signedCurrent).toFixed(2) + "小时放空";
    }
  }

  const temperatures = {
    internal: normalizeTemperature(readUInt16(bytes, 15)),
    sensor: normalizeTemperature(readUInt16(bytes, 17)),
    mos: normalizeTemperature(readUInt16(bytes, 19))
  };

  const cellVoltages = [];
  for (let cell = 0; cell < seriesCount; cell += 1) {
    const offset = 21 + cell * 2;
    if (bytes[offset] === undefined || bytes[offset + 1] === undefined) break;
    cellVoltages.push(readUInt16(bytes, offset) / 1000);
  }

  const maxVoltage = cellVoltages.length ? Math.max.apply(null, cellVoltages) : 0;
  const minVoltage = cellVoltages.length ? Math.min.apply(null, cellVoltages) : 0;
  const maxIndex = cellVoltages.indexOf(maxVoltage) + 1;
  const minIndex = cellVoltages.indexOf(minVoltage) + 1;
  const currentCapacity = remainingAh > 0 && soc > 0 ? Number(((remainingAh / soc) * 100).toFixed(0)) : 0;
  const designCapacity = currentCapacity > 0 && healthPercent > 0 ? Number((currentCapacity / (healthPercent / 100)).toFixed(0)) : 0;

  return {
    voltage,
    seriesCount,
    soc,
    remainingAh,
    healthPercent,
    rawCurrent,
    current: Math.abs(signedCurrent),
    signedCurrent,
    statusText,
    statusFlag,
    restTime,
    temperatures,
    cellVoltages,
    maxVoltage,
    minVoltage,
    spreadVoltage: Number((maxVoltage - minVoltage).toFixed(3)),
    maxVoltageCell: maxIndex,
    minVoltageCell: minIndex,
    currentCapacity,
    designCapacity
  };
}

function parseAlarms(bytes) {
  const alarms = [];
  ALARM_BITS.forEach((rule) => {
    if ((bytes[rule.byte] || 0) & rule.mask) alarms.push(rule.text);
  });
  if (((bytes[4] || 0) & 0xf0) || (bytes[5] || 0) || (bytes[6] || 0)) {
    alarms.push("单体过压保护");
  }
  if ((bytes[7] || 0) || (bytes[8] || 0) || (bytes[9] || 0)) {
    alarms.push("单体欠压保护");
  }
  return { alarms };
}

function buildReadCommand(type) {
  return writeCrc16([0xdd, 0xa5, normalizeByte(type), 0x00, 0xff, 0xff, 0x77], 7);
}

function buildWriteCommand(type, payload) {
  const data = toBytes(payload);
  const frame = [0xdd, 0x5a, normalizeByte(type), data.length].concat(data, [0xff, 0xff, 0x77]);
  return writeComplementChecksum(frame, frame.length);
}

function buildTextCommand(type, text, maxLength) {
  const bytes = [];
  const value = String(text || "").slice(0, maxLength || 24);
  for (let index = 0; index < value.length; index += 1) {
    bytes.push(value.charCodeAt(index) & 0xff);
  }
  while (bytes.length < (maxLength || 24)) bytes.push(0x20);
  return buildWriteCommand(type, bytes);
}

function buildScaledUInt16Command(type, value, scale) {
  const payload = [0x00, 0x00];
  writeUInt16(payload, 0, Number(value || 0) * (scale || 1));
  return buildWriteCommand(type, payload);
}

function buildMosTemperatureCommand(type, celsius) {
  return buildScaledUInt16Command(type, Number(celsius || 0) * 10 + 2731, 1);
}

function bytesToArrayBuffer(bytes) {
  const data = toBytes(bytes);
  const buffer = new ArrayBuffer(data.length);
  const view = new DataView(buffer);
  data.forEach((byte, index) => view.setUint8(index, byte));
  return buffer;
}

function bytesToHex(bytes) {
  return toBytes(bytes).map((byte) => byte.toString(16).padStart(2, "0")).join(" ");
}

module.exports = {
  PACKET_TYPES,
  POLL_COMMANDS,
  createPacketAssembler,
  parsePacket,
  parseTelemetry,
  parseAlarms,
  additiveChecksum,
  crc16,
  writeComplementChecksum,
  writeCrc16,
  charToHexString,
  hexByteToChar,
  buildReadCommand,
  buildWriteCommand,
  buildTextCommand,
  buildScaledUInt16Command,
  buildMosTemperatureCommand,
  bytesToArrayBuffer,
  bytesToHex,
  toBytes
};
