package com.qingfeng.bms

import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import kotlin.math.abs
import kotlin.math.roundToInt

object BmsProtocol {
    const val TYPE_PROTECTION_SETTINGS = 0x83
    const val TYPE_TOTAL_COUNTERS = 0xCA
    const val TYPE_BT_CODE = 0x18
    const val TYPE_TELEMETRY = 0x3A
    const val TYPE_ALARMS = 0x07

    val pollCommands: List<PollCommand> = listOf(
        PollCommand("读取主遥测", TYPE_TELEMETRY, buildReadCommand(TYPE_TELEMETRY)),
        PollCommand("读取告警", TYPE_ALARMS, buildReadCommand(TYPE_ALARMS)),
        PollCommand("读取保护参数", TYPE_PROTECTION_SETTINGS, buildReadCommand(TYPE_PROTECTION_SETTINGS)),
        PollCommand("读取累计充放电", TYPE_TOTAL_COUNTERS, buildReadCommand(TYPE_TOTAL_COUNTERS)),
        PollCommand("读取蓝牙编号", TYPE_BT_CODE, buildReadCommand(TYPE_BT_CODE)),
    )

    fun buildReadCommand(type: Int): ByteArray {
        return writeCrc16(byteArrayOf(0xDD.toByte(), 0xA5.toByte(), type.toByte(), 0x00, 0xFF.toByte(), 0xFF.toByte(), 0x77))
    }

    fun buildWriteCommand(type: Int, payload: ByteArray): ByteArray {
        val frame = ByteArray(4 + payload.size + 3)
        frame[0] = 0xDD.toByte()
        frame[1] = 0x5A.toByte()
        frame[2] = type.toByte()
        frame[3] = payload.size.toByte()
        payload.copyInto(frame, 4)
        frame[frame.lastIndex - 2] = 0xFF.toByte()
        frame[frame.lastIndex - 1] = 0xFF.toByte()
        frame[frame.lastIndex] = 0x77
        return writeComplementChecksum(frame)
    }

    fun parsePacket(bytes: ByteArray): BmsPacket {
        if (bytes.size < 5) return BmsPacket.Invalid("packet too short", bytes)
        return when (val type = u(bytes, 2)) {
            TYPE_PROTECTION_SETTINGS -> {
                if (bytes.size > 65) BmsPacket.Protection(parseProtectionSettings(bytes)) else BmsPacket.Invalid("protection packet too short", bytes)
            }
            TYPE_TOTAL_COUNTERS -> BmsPacket.Totals(parseTotalCounters(bytes))
            TYPE_BT_CODE -> {
                val crcError = validateVisibleCrc(bytes)
                if (crcError != null) crcError else BmsPacket.BluetoothCode(parseBluetoothCode(bytes))
            }
            TYPE_TELEMETRY -> {
                val crcError = validateVisibleCrc(bytes)
                if (crcError != null) crcError else BmsPacket.Telemetry(parseTelemetry(bytes))
            }
            TYPE_ALARMS -> {
                val crcError = validateVisibleCrc(bytes)
                if (crcError != null) crcError else BmsPacket.Alarms(parseAlarms(bytes))
            }
            else -> BmsPacket.Unknown(type, bytes)
        }
    }

    private fun validateVisibleCrc(bytes: ByteArray): BmsPacket.Invalid? {
        val type = u(bytes, 2)
        val crcOffset = type + 3
        if (bytes.size <= crcOffset + 1) return BmsPacket.Invalid("packet length does not contain crc", bytes)
        val actual = readU16(bytes, crcOffset)
        val expected = crc16ModbusSwapped(bytes, crcOffset)
        return if (actual == expected) null else BmsPacket.Invalid("CRC 校验未通过", bytes)
    }

    private fun parseTelemetry(bytes: ByteArray): BatteryTelemetry {
        val totalVoltage = readU16(bytes, 3) / 100.0
        val seriesCount = readU16(bytes, 5)
        val soc = readU16(bytes, 7)
        val remainingAh = readU16(bytes, 9) / 100.0
        val healthPercent = readU16(bytes, 11)
        val rawCurrent = readU16(bytes, 13)

        var signedCurrent = 0.0
        var statusText = "静止中"
        var restTime = ""
        if (rawCurrent > 0 && rawCurrent < 25536) {
            signedCurrent = rawCurrent / 100.0
            statusText = "充电中"
            if (remainingAh > 0.0 && soc > 0 && signedCurrent > 0.0) {
                val fullAh = 100.0 * remainingAh / soc
                restTime = "%.2f小时充满".format(Locale.US, (fullAh - remainingAh) / signedCurrent)
            }
        } else if (rawCurrent != 0) {
            signedCurrent = (rawCurrent - 65536) / 100.0
            statusText = "放电中"
            if (signedCurrent != 0.0) {
                restTime = "%.2f小时放完".format(Locale.US, abs(remainingAh / signedCurrent))
            }
        }

        val cellVoltages = mutableListOf<Double>()
        for (cell in 0 until seriesCount) {
            val offset = 21 + cell * 2
            if (offset + 1 >= bytes.size) break
            cellVoltages += readU16(bytes, offset) / 1000.0
        }

        val maxVoltage = cellVoltages.maxOrNull() ?: 0.0
        val minVoltage = cellVoltages.minOrNull() ?: 0.0
        val currentCapacity = if (remainingAh > 0.0 && soc > 0) ((remainingAh / soc) * 100.0).roundToInt() else 0
        val designCapacity = if (currentCapacity > 0 && healthPercent > 0) (currentCapacity / (healthPercent / 100.0)).roundToInt() else 0

        return BatteryTelemetry(
            totalVoltage = totalVoltage,
            seriesCount = seriesCount,
            soc = soc,
            remainingAh = remainingAh,
            healthPercent = healthPercent,
            current = abs(signedCurrent),
            signedCurrent = signedCurrent,
            statusText = statusText,
            restTime = restTime,
            boxTemperature = normalizeTemperature(readU16(bytes, 15)),
            cellTemperature = normalizeTemperature(readU16(bytes, 17)),
            mosTemperature = normalizeTemperature(readU16(bytes, 19)),
            cellVoltages = cellVoltages,
            maxVoltage = maxVoltage,
            maxVoltageIndex = cellVoltages.indexOf(maxVoltage) + 1,
            minVoltage = minVoltage,
            minVoltageIndex = cellVoltages.indexOf(minVoltage) + 1,
            voltageSpread = ((maxVoltage - minVoltage) * 1000.0).roundToInt() / 1000.0,
            currentCapacity = currentCapacity,
            designCapacity = designCapacity,
            updateTime = nowText(),
        )
    }

    private fun parseAlarms(bytes: ByteArray): List<String> {
        val alarms = mutableListOf<String>()
        fun bit(byteIndex: Int, mask: Int, text: String) {
            if ((u(bytes, byteIndex) and mask) != 0) alarms += text
        }
        bit(3, 0x04, "充电过流")
        bit(3, 0x08, "放电过流")
        bit(3, 0x10, "短路保护")
        bit(3, 0x20, "充电高温")
        bit(3, 0x40, "放电高温")
        bit(3, 0x80, "充电低温")
        bit(4, 0x01, "放电低温")
        bit(4, 0x02, "充电 MOS 损坏")
        bit(4, 0x04, "放电 MOS 损坏")
        if ((u(bytes, 4) and 0xF0) != 0 || u(bytes, 5) != 0 || u(bytes, 6) != 0) alarms += "单体过压保护"
        if (u(bytes, 7) != 0 || u(bytes, 8) != 0 || u(bytes, 9) != 0) alarms += "单体欠压保护"
        return alarms
    }

    private fun parseProtectionSettings(bytes: ByteArray): ProtectionSettings {
        return ProtectionSettings(
            cellOverVoltage = readU16(bytes, 10),
            cellOverVoltageRecovery = readU16(bytes, 12),
            cellOverVoltageDelay = readU16(bytes, 14) / 2.0,
            cellUnderVoltage = readU16(bytes, 30),
            cellUnderVoltageRecovery = readU16(bytes, 32),
            cellUnderVoltageDelay = readU16(bytes, 34) / 2.0,
            chargeOverCurrent = readU16(bytes, 50) / 100.0,
            chargeOverCurrentDelay = readU16(bytes, 54) / 4.0,
            dischargeOverCurrent = readU16(bytes, 60) / 100.0,
            dischargeOverCurrentDelay = readU16(bytes, 64) / 4.0,
        )
    }

    private fun parseTotalCounters(bytes: ByteArray): TotalCounters {
        return TotalCounters(
            totalInput = readOriginalCounter(bytes, 5) / 1000.0,
            totalOutput = readOriginalCounter(bytes, 9) / 1000.0,
        )
    }

    private fun parseBluetoothCode(bytes: ByteArray): String {
        val chars = StringBuilder()
        for (index in 3..26) {
            if (index >= bytes.size) break
            val value = u(bytes, index)
            if (value > 0) chars.append(value.toChar())
        }
        return chars.toString()
    }

    private fun readU16(bytes: ByteArray, offset: Int): Int {
        return (u(bytes, offset) shl 8) + u(bytes, offset + 1)
    }

    // Source-faithful to the recovered JS counter formula.
    private fun readOriginalCounter(bytes: ByteArray, offset: Int): Long {
        return u(bytes, offset).toLong() * 4_294_967_296L +
            u(bytes, offset + 1).toLong() * 65_536L +
            u(bytes, offset + 2).toLong() * 256L +
            u(bytes, offset + 3).toLong()
    }

    private fun normalizeTemperature(raw: Int): Int {
        return if (raw > 100) 100 - raw else raw
    }

    private fun writeComplementChecksum(input: ByteArray): ByteArray {
        var sum = 0
        for (index in 1 until input.size - 3) sum += u(input, index) % 65536
        val complement = (65536 - sum) and 0xFFFF
        input[input.size - 3] = (complement shr 8).toByte()
        input[input.size - 2] = complement.toByte()
        return input
    }

    private fun writeCrc16(input: ByteArray): ByteArray {
        val checksumOffset = if (u(input, input.lastIndex) == 0x77) input.size - 3 else input.size - 2
        val crc = crc16ModbusSwapped(input, checksumOffset)
        input[checksumOffset] = (crc shr 8).toByte()
        input[checksumOffset + 1] = crc.toByte()
        return input
    }

    private fun crc16ModbusSwapped(bytes: ByteArray, length: Int): Int {
        var crc = 0xFFFF
        for (index in 0 until length) {
            var value = u(bytes, index)
            repeat(8) {
                crc = if (((value xor crc) and 1) != 0) (crc shr 1) xor 0xA001 else crc shr 1
                value = value shr 1
            }
        }
        return ((crc shl 8) or (crc shr 8)) and 0xFFFF
    }

    private fun u(bytes: ByteArray, index: Int): Int {
        return if (index in bytes.indices) bytes[index].toInt() and 0xFF else 0
    }

    private fun nowText(): String {
        return SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US).format(Date())
    }

    class PacketAssembler {
        private val buffer = mutableListOf<Byte>()
        private var collecting = false

        fun reset() {
            collecting = false
            buffer.clear()
        }

        fun begin() {
            collecting = true
            buffer.clear()
        }

        fun push(chunk: ByteArray): BmsPacket? {
            if (chunk.isEmpty()) return null
            if (chunk.size == 20) {
                collecting = true
                buffer.addAll(chunk.toList())
                return null
            }

            if (collecting) {
                buffer.addAll(chunk.toList())
                val packet = parsePacket(buffer.toByteArray())
                reset()
                return packet
            }

            return parsePacket(chunk)
        }
    }
}
