package io.dcloud.feature.iBeacon;

import android.bluetooth.BluetoothDevice;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class IBeaconContainer {
    private static JSONArray WxBeaconUUID;
    private Map<String, IBeaconRecord> iBeaconRecordMap = new HashMap();
    private long mExpireProcessTimeStampMillis = 0;
    private long mExpireTimeMillis = 8000;
    private int mRssiMinFilter = -75;

    public static void setWxBeaconUUID(JSONArray wxBeaconUUID) {
        WxBeaconUUID = wxBeaconUUID;
    }

    public synchronized void update(BluetoothDevice device, int rssi, byte[] scanData) {
        IBeaconRecord iBeaconRecordFromScanData;
        if (rssi >= this.mRssiMinFilter && rssi < -1 && (iBeaconRecordFromScanData = IBeaconRecord.fromScanData(device, scanData, rssi)) != null) {
            JSONArray jSONArray = WxBeaconUUID;
            if (jSONArray != null && jSONArray.length() > 0) {
                for (int i = 0; i < WxBeaconUUID.length(); i++) {
                    if (WxBeaconUUID.optString(i).equalsIgnoreCase(iBeaconRecordFromScanData.getUuid())) {
                        this.iBeaconRecordMap.put(iBeaconRecordFromScanData.address, iBeaconRecordFromScanData);
                    }
                }
            } else {
                this.iBeaconRecordMap.put(iBeaconRecordFromScanData.address, iBeaconRecordFromScanData);
            }
        }
        processExpireBeacons();
    }

    public synchronized Map<String, IBeaconRecord> getBeacons() {
        processExpireBeacons();
        return new HashMap(this.iBeaconRecordMap);
    }

    private void processExpireBeacons() {
        long timeInMillis = Calendar.getInstance().getTimeInMillis();
        if (timeInMillis - this.mExpireProcessTimeStampMillis >= 1000) {
            HashMap map = new HashMap();
            for (Map.Entry<String, IBeaconRecord> entry : this.iBeaconRecordMap.entrySet()) {
                if (timeInMillis - entry.getValue().timeStampMillis <= this.mExpireTimeMillis) {
                    map.put(entry.getKey(), entry.getValue());
                }
            }
            this.iBeaconRecordMap.clear();
            this.iBeaconRecordMap.putAll(map);
            this.mExpireProcessTimeStampMillis = timeInMillis;
        }
    }
}
