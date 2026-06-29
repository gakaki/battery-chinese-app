package io.dcloud.feature.iBeacon;

import android.bluetooth.BluetoothDevice;
import com.taobao.weex.p023el.parse.Operators;
import java.util.Calendar;

/* JADX INFO: loaded from: classes2.dex */
public class IBeaconRecord {
    private static final char[] hexArray = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};
    String address;
    int major;
    int minor;
    int rssi;
    long timeStampMillis;
    int txPower;
    String uuid;

    public String getAddress() {
        return this.address;
    }

    public int getMajor() {
        return this.major;
    }

    public int getMinor() {
        return this.minor;
    }

    public int getRssi() {
        return this.rssi;
    }

    public long getTimeStampMillis() {
        return this.timeStampMillis;
    }

    public int getTxPower() {
        return this.txPower;
    }

    public String getUuid() {
        return this.uuid;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public void setMajor(int major) {
        this.major = major;
    }

    public void setMinor(int minor) {
        this.minor = minor;
    }

    public void setRssi(int rssi) {
        this.rssi = rssi;
    }

    public void setTimeStampMillis(long timeStampMillis) {
        this.timeStampMillis = timeStampMillis;
    }

    public void setTxPower(int txPower) {
        this.txPower = txPower;
    }

    public void setUuid(String uuid) {
        this.uuid = uuid;
    }

    public double getAccuracy() {
        int i = this.rssi;
        if (i >= -1 || this.txPower >= 0) {
            return -1.0d;
        }
        double d = Double.parseDouble(String.valueOf(i));
        double d2 = this.txPower;
        Double.isNaN(d2);
        double d3 = d / d2;
        double dPow = ((Math.pow(Math.abs(this.rssi), 3.0d) % 10.0d) / 150.0d) + 0.96d;
        if (d3 <= 1.0d) {
            return Math.pow(d3, 9.98d) * dPow;
        }
        double dMax = Math.max(0.0d, ((Math.pow(d3, 7.5d) * 0.89978d) + 0.103d) * dPow);
        if (Double.NaN == dMax) {
            return -1.0d;
        }
        return dMax;
    }

    public static IBeaconRecord fromScanData(BluetoothDevice device, byte[] scanData, int rssi) {
        for (int i = 2; i <= 5; i++) {
            byte b = scanData[i + 2];
            int i2 = b & 255;
            byte b2 = scanData[i + 3];
            int i3 = b2 & 255;
            if (i2 != 2 || i3 != 21) {
                byte b3 = scanData[i];
                if ((b3 & 255) == 45 && (scanData[i + 1] & 255) == 36 && (b & 255) == 191 && (b2 & 255) == 22) {
                    return null;
                }
                if ((b3 & 255) == 173 && (scanData[i + 1] & 255) == 119 && (b & 255) == 0 && (b2 & 255) == 198) {
                    return null;
                }
            } else {
                IBeaconRecord iBeaconRecord = new IBeaconRecord();
                iBeaconRecord.address = device.getAddress();
                iBeaconRecord.major = ((scanData[i + 20] & 255) * 256) + (scanData[i + 21] & 255);
                iBeaconRecord.minor = ((scanData[i + 22] & 255) * 256) + (scanData[i + 23] & 255);
                iBeaconRecord.txPower = scanData[i + 24];
                iBeaconRecord.rssi = rssi;
                try {
                    byte[] bArr = new byte[16];
                    System.arraycopy(scanData, i + 4, bArr, 0, 16);
                    String strBytesToHex = bytesToHex(bArr);
                    iBeaconRecord.uuid = strBytesToHex.substring(0, 8) + Operators.SUB + strBytesToHex.substring(8, 12) + Operators.SUB + strBytesToHex.substring(12, 16) + Operators.SUB + strBytesToHex.substring(16, 20) + Operators.SUB + strBytesToHex.substring(20, 32);
                } catch (Exception e) {
                    e.printStackTrace();
                }
                iBeaconRecord.timeStampMillis = Calendar.getInstance().getTimeInMillis();
                return iBeaconRecord;
            }
        }
        return null;
    }

    private static String bytesToHex(byte[] bytes) {
        char[] cArr = new char[bytes.length * 2];
        for (int i = 0; i < bytes.length; i++) {
            byte b = bytes[i];
            int i2 = i * 2;
            char[] cArr2 = hexArray;
            cArr[i2] = cArr2[(b & 255) >>> 4];
            cArr[i2 + 1] = cArr2[b & 15];
        }
        return new String(cArr);
    }
}
