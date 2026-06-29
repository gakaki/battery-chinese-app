package io.dcloud.feature.bluetooth;

import android.bluetooth.BluetoothDevice;
import android.bluetooth.le.ScanResult;
import android.os.ParcelUuid;
import android.util.SparseArray;
import io.dcloud.common.util.PdrUtil;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class DCBluetoothDevice {
    public static final ParcelUuid BASE_UUID = ParcelUuid.fromString("00000000-0000-1000-8000-00805F9B34FB");
    private static final int DATA_TYPE_FLAGS = 1;
    private static final int DATA_TYPE_LOCAL_NAME_COMPLETE = 9;
    private static final int DATA_TYPE_LOCAL_NAME_SHORT = 8;
    private static final int DATA_TYPE_MANUFACTURER_SPECIFIC_DATA = 255;
    private static final int DATA_TYPE_SERVICE_DATA_128_BIT = 33;
    private static final int DATA_TYPE_SERVICE_DATA_16_BIT = 22;
    private static final int DATA_TYPE_SERVICE_DATA_32_BIT = 32;
    private static final int DATA_TYPE_SERVICE_UUIDS_128_BIT_COMPLETE = 7;
    private static final int DATA_TYPE_SERVICE_UUIDS_128_BIT_PARTIAL = 6;
    private static final int DATA_TYPE_SERVICE_UUIDS_16_BIT_COMPLETE = 3;
    private static final int DATA_TYPE_SERVICE_UUIDS_16_BIT_PARTIAL = 2;
    private static final int DATA_TYPE_SERVICE_UUIDS_32_BIT_COMPLETE = 5;
    private static final int DATA_TYPE_SERVICE_UUIDS_32_BIT_PARTIAL = 4;
    private static final int DATA_TYPE_TX_POWER_LEVEL = 10;
    public static final int UUID_BYTES_128_BIT = 16;
    public static final int UUID_BYTES_16_BIT = 2;
    public static final int UUID_BYTES_32_BIT = 4;
    private int RSSI;
    private String advertisData;
    private JSONArray advertisServiceUUIDs;
    private String deviceId;
    private String localName;
    private String name;
    private JSONObject serviceData;

    public String getAdvertisData() {
        return this.advertisData;
    }

    public JSONArray getAdvertisServiceUUIDs() {
        return this.advertisServiceUUIDs;
    }

    public String getDeviceId() {
        return this.deviceId;
    }

    public String getLocalName() {
        return this.localName;
    }

    public String getName() {
        return this.name;
    }

    public int getRSSI() {
        return this.RSSI;
    }

    public JSONObject getServiceData() {
        return this.serviceData;
    }

    public void setAdvertisData(String advertisData) {
        this.advertisData = advertisData;
    }

    public void setAdvertisServiceUUIDs(JSONArray advertisServiceUUIDs) {
        this.advertisServiceUUIDs = advertisServiceUUIDs;
    }

    public void setDeviceId(String deviceId) {
        this.deviceId = deviceId;
    }

    public void setLocalName(String localName) {
        this.localName = localName;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setRSSI(int RSSI) {
        this.RSSI = RSSI;
    }

    public void setServiceData(JSONObject serviceData) {
        this.serviceData = serviceData;
    }

    public DCBluetoothDevice(ScanResult result) {
        setDeviceId(result.getDevice().getAddress());
        setName(PdrUtil.isEmpty(result.getDevice().getName()) ? "" : result.getDevice().getName());
        setRSSI(result.getRssi());
        SparseArray manufacturerSpecificData = result.getScanRecord().getManufacturerSpecificData();
        if (manufacturerSpecificData != null && manufacturerSpecificData.size() > 0) {
            setAdvertisData(bytesToHexString((byte[]) manufacturerSpecificData.valueAt(0)));
        }
        setLocalName(PdrUtil.isEmpty(result.getScanRecord().getDeviceName()) ? "" : result.getScanRecord().getDeviceName());
        try {
            setServiceData(map2Str(result.getScanRecord().getServiceData()));
            setAdvertisServiceUUIDs(list2Str(result.getScanRecord().getServiceUuids()));
        } catch (JSONException unused) {
            setAdvertisServiceUUIDs(new JSONArray());
        }
    }

    static byte[] concat(byte[] a, byte[] b) {
        byte[] bArr = new byte[a.length + b.length];
        System.arraycopy(a, 0, bArr, 0, a.length);
        System.arraycopy(b, 0, bArr, a.length, b.length);
        return bArr;
    }

    public static String bytesToHexString(byte[] bArray) {
        StringBuffer stringBuffer = new StringBuffer(bArray.length);
        for (byte b : bArray) {
            String hexString = Integer.toHexString(b & 255);
            if (hexString.length() < 2) {
                stringBuffer.append(0);
            }
            stringBuffer.append(hexString.toUpperCase());
        }
        return stringBuffer.toString();
    }

    public DCBluetoothDevice(BluetoothDevice device, byte[] result) {
        setDeviceId(device.getAddress());
        setName(PdrUtil.isEmpty(device.getName()) ? "" : device.getName());
        parseFromBytes(result);
    }

    /* JADX WARN: Can't wrap try/catch for region: R(12:5|(4:8|(11:65|10|36|(1:38)|41|(1:44)|45|60|46|49|(5:51|(4:54|(2:56|78)(1:79)|57|52)|77|58|59)(1:80))(3:11|(3:(1:31)(1:(1:33))|34|66)(1:(1:(0)(1:SW:16))(2:24|(2:26|(2:28|75)(1:74))(2:29|76)))|35)|6|62)|64|36|(0)|41|(0)|45|60|46|49|(0)(0)) */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x00f4, code lost:
    
        setAdvertisServiceUUIDs(new org.json.JSONArray());
     */
    /* JADX WARN: Removed duplicated region for block: B:30:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00d4  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x00e1  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0102  */
    /* JADX WARN: Removed duplicated region for block: B:80:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void parseFromBytes(byte[] scanRecord) {
        int i;
        int i2;
        if (scanRecord == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        SparseArray sparseArray = new SparseArray();
        HashMap map = new HashMap();
        String str = "";
        int i3 = 0;
        while (i3 < scanRecord.length) {
            try {
                i = i3 + 1;
                i2 = scanRecord[i3] & 255;
            } catch (Exception e) {
                e.printStackTrace();
            }
            if (i2 != 0) {
                int i4 = i2 - 1;
                int i5 = i3 + 2;
                int i6 = scanRecord[i] & 255;
                int i7 = 2;
                if (i6 == 22) {
                    if (i6 == 32) {
                        i7 = 4;
                    } else if (i6 == 33) {
                        i7 = 16;
                    }
                    map.put(parseUuidFrom(extractBytes(scanRecord, i5, i7)), extractBytes(scanRecord, i5 + i7, i4 - i7));
                } else if (i6 == 255) {
                    int i8 = ((scanRecord[i3 + 3] & 255) << 8) + (scanRecord[i5] & 255);
                    byte[] bArrExtractBytes = extractBytes(scanRecord, i5, i4);
                    byte[] bArr = (byte[]) sparseArray.get(i8);
                    if (bArr != null) {
                        if (bArrExtractBytes.length > 2) {
                            byte[] bArr2 = new byte[(bArr.length + bArrExtractBytes.length) - 2];
                            System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
                            System.arraycopy(bArrExtractBytes, 2, bArr2, bArr.length, bArrExtractBytes.length - 2);
                            sparseArray.put(i8, bArr2);
                        }
                    } else {
                        sparseArray.put(i8, bArrExtractBytes);
                    }
                } else if (i6 != 32 && i6 != 33) {
                    switch (i6) {
                        case 1:
                            byte b = scanRecord[i5];
                            break;
                        case 2:
                        case 3:
                            parseServiceUuid(scanRecord, i5, i4, 2, arrayList);
                            break;
                        case 4:
                        case 5:
                            parseServiceUuid(scanRecord, i5, i4, 4, arrayList);
                            break;
                        case 6:
                        case 7:
                            parseServiceUuid(scanRecord, i5, i4, 16, arrayList);
                            break;
                        case 8:
                        case 9:
                            str = new String(extractBytes(scanRecord, i5, i4));
                            break;
                        case 10:
                            byte b2 = scanRecord[i5];
                            break;
                    }
                }
                i3 = i5 + i4;
            } else {
                if (arrayList.isEmpty()) {
                    arrayList = null;
                }
                setLocalName(PdrUtil.isEmpty(str) ? "" : str);
                setServiceData(map2Str(map));
                setAdvertisServiceUUIDs(list2Str(arrayList));
                if (sparseArray.size() <= 0) {
                    byte[] bArrConcat = new byte[0];
                    for (int i9 = 0; i9 < sparseArray.size(); i9++) {
                        if (sparseArray.valueAt(i9) != null) {
                            bArrConcat = concat(bArrConcat, (byte[]) sparseArray.valueAt(i9));
                        }
                    }
                    setAdvertisData(bytesToHexString(bArrConcat));
                    return;
                }
                return;
            }
        }
        if (arrayList.isEmpty()) {
        }
        setLocalName(PdrUtil.isEmpty(str) ? "" : str);
        setServiceData(map2Str(map));
        setAdvertisServiceUUIDs(list2Str(arrayList));
        if (sparseArray.size() <= 0) {
        }
    }

    private int parseServiceUuid(byte[] scanRecord, int currentPos, int dataLength, int uuidLength, List<ParcelUuid> serviceUuids) {
        while (dataLength > 0) {
            serviceUuids.add(parseUuidFrom(extractBytes(scanRecord, currentPos, uuidLength)));
            dataLength -= uuidLength;
            currentPos += uuidLength;
        }
        return currentPos;
    }

    public ParcelUuid parseUuidFrom(byte[] uuidBytes) {
        long j;
        if (uuidBytes == null) {
            throw new IllegalArgumentException("uuidBytes cannot be null");
        }
        int length = uuidBytes.length;
        if (length != 2 && length != 4 && length != 16) {
            throw new IllegalArgumentException("uuidBytes length invalid - " + length);
        }
        if (length == 16) {
            ByteBuffer byteBufferOrder = ByteBuffer.wrap(uuidBytes).order(ByteOrder.LITTLE_ENDIAN);
            return new ParcelUuid(new UUID(byteBufferOrder.getLong(8), byteBufferOrder.getLong(0)));
        }
        if (length == 2) {
            j = ((long) (uuidBytes[0] & 255)) + ((long) ((uuidBytes[1] & 255) << 8));
        } else {
            j = ((long) ((uuidBytes[3] & 255) << 24)) + ((long) (uuidBytes[0] & 255)) + ((long) ((uuidBytes[1] & 255) << 8)) + ((long) ((uuidBytes[2] & 255) << 16));
        }
        ParcelUuid parcelUuid = BASE_UUID;
        return new ParcelUuid(new UUID(parcelUuid.getUuid().getMostSignificantBits() + (j << 32), parcelUuid.getUuid().getLeastSignificantBits()));
    }

    private byte[] extractBytes(byte[] scanRecord, int start, int length) {
        byte[] bArr = new byte[length];
        System.arraycopy(scanRecord, start, bArr, 0, length);
        return bArr;
    }

    private JSONObject map2Str(Map<ParcelUuid, byte[]> map) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        if (map != null) {
            for (ParcelUuid parcelUuid : map.keySet()) {
                jSONObject.put(parcelUuid.toString().toUpperCase(), bytesToHexString(map.get(parcelUuid)));
            }
        }
        if (jSONObject.length() <= 0) {
            return null;
        }
        return jSONObject;
    }

    private JSONArray list2Str(List<ParcelUuid> list) {
        JSONArray jSONArray = new JSONArray();
        if (list != null) {
            Iterator<ParcelUuid> it = list.iterator();
            while (it.hasNext()) {
                jSONArray.put(it.next().toString().toUpperCase());
            }
        }
        return jSONArray;
    }

    public DCBluetoothDevice(String deviceId, String name, int RSSI, String advertisData, JSONObject serviceData, JSONArray advertisServiceUUIDs) {
        this.deviceId = deviceId;
        this.name = name;
        this.RSSI = RSSI;
        this.advertisData = advertisData;
        this.serviceData = serviceData;
        this.advertisServiceUUIDs = advertisServiceUUIDs;
    }

    public String toString() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("deviceId", this.deviceId);
            jSONObject.put("name", this.name);
            jSONObject.put("RSSI", this.RSSI);
            jSONObject.put("localName", this.localName);
            jSONObject.put("advertisServiceUUIDs", this.advertisServiceUUIDs);
            String str = this.advertisData;
            if (str != null) {
                jSONObject.put("advertisData", str);
            }
            JSONObject jSONObject2 = this.serviceData;
            if (jSONObject2 != null) {
                jSONObject.put("serviceData", jSONObject2);
            }
        } catch (JSONException unused) {
        }
        return jSONObject.toString();
    }
}
