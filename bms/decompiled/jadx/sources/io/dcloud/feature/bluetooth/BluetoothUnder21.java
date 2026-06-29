package io.dcloud.feature.bluetooth;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.content.Intent;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class BluetoothUnder21 extends BluetoothBaseAdapter {
    private BTScanCallback m21ScanCallback;

    @Override // io.dcloud.feature.bluetooth.BluetoothBaseAdapter
    public void closeBluetoothAdapter(IWebview pwebview, JSONArray args) {
        BluetoothAdapter defaultAdapter;
        BTScanCallback bTScanCallback;
        super.closeBluetoothAdapter(pwebview, args);
        if (!this.isSearchBTDevice || (defaultAdapter = BluetoothAdapter.getDefaultAdapter()) == null || (bTScanCallback = this.m21ScanCallback) == null) {
            return;
        }
        defaultAdapter.stopLeScan(bTScanCallback);
        this.isSearchBTDevice = false;
    }

    @Override // io.dcloud.feature.bluetooth.BluetoothBaseAdapter
    public void startBluetoothDevicesDiscovery(IWebview pwebview, JSONArray args) {
        ArrayList arrayList;
        String strOptString = args.optString(0);
        JSONObject jSONObjectOptJSONObject = args.optJSONObject(1);
        JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray(IApp.ConfigProperty.CONFIG_SERVICES);
        this.allowDuplicatesDevice = jSONObjectOptJSONObject.optBoolean("allowDuplicatesKey", false);
        jSONObjectOptJSONObject.optString("interval");
        if (!this.isInit) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(ADSim.INTISPLSH), "not init"), JSUtil.ERROR, true, false);
            return;
        }
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        if (defaultAdapter == null) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, 10010, "unsupport"), JSUtil.ERROR, true, false);
            return;
        }
        this.m21ScanCallback = new BTScanCallback();
        if (jSONArrayOptJSONArray != null) {
            arrayList = new ArrayList();
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                try {
                    arrayList.add(UUID.fromString(jSONArrayOptJSONArray.optString(i)));
                } catch (Exception unused) {
                }
            }
        } else {
            arrayList = null;
        }
        if (!defaultAdapter.startLeScan(arrayList != null ? (UUID[]) arrayList.toArray(new UUID[0]) : null, this.m21ScanCallback)) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, 10015, "startBluetoothDevicesDiscovery fail"), JSUtil.ERROR, true, false);
            return;
        }
        Intent intent = new Intent();
        intent.setAction(this.STATUS_ACTION);
        intent.setPackage(pwebview.getContext().getPackageName());
        intent.putExtra("android.bluetooth.adapter.extra.STATE", 12);
        pwebview.getContext().sendBroadcast(intent);
        this.isSearchBTDevice = true;
        Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, 0, "ok"), JSUtil.f5263OK, true, false);
    }

    @Override // io.dcloud.feature.bluetooth.BluetoothBaseAdapter
    public void stopBluetoothDevicesDiscovery(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        if (!this.isInit) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(ADSim.INTISPLSH), "not init"), JSUtil.ERROR, true, false);
            return;
        }
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        BTScanCallback bTScanCallback = this.m21ScanCallback;
        if (bTScanCallback == null || defaultAdapter == null) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, 10015, "stopBluetoothDevicesDiscovery fail"), JSUtil.ERROR, true, false);
            return;
        }
        defaultAdapter.stopLeScan(bTScanCallback);
        this.isSearchBTDevice = false;
        Intent intent = new Intent();
        intent.setAction(this.STATUS_ACTION);
        intent.setPackage(pwebview.getContext().getPackageName());
        intent.putExtra("android.bluetooth.adapter.extra.STATE", 12);
        pwebview.getContext().sendBroadcast(intent);
        Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, 0, "ok"), JSUtil.f5263OK, true, false);
    }

    @Override // io.dcloud.feature.bluetooth.BluetoothBaseAdapter
    public void getBluetoothDevices(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        if (!this.isInit) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(ADSim.INTISPLSH), "not init"), JSUtil.ERROR, true, false);
            return;
        }
        StringBuilder sb = new StringBuilder();
        BTScanCallback bTScanCallback = this.m21ScanCallback;
        if (bTScanCallback != null) {
            Map<String, DCBluetoothDevice> scanList = bTScanCallback.getScanList();
            Iterator<String> it = scanList.keySet().iterator();
            while (it.hasNext()) {
                sb.append(scanList.get(it.next()).toString() + ",");
            }
        }
        if (sb.lastIndexOf(",") > 5) {
            sb.deleteCharAt(sb.lastIndexOf(","));
        }
        Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format("{devices:[%s]}", sb.toString()), JSUtil.f5263OK, true, false);
    }

    @Override // io.dcloud.feature.bluetooth.BluetoothBaseAdapter
    public void dispose(String pAppid) {
        super.dispose(pAppid);
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        if (defaultAdapter != null) {
            defaultAdapter.stopLeScan(this.m21ScanCallback);
            this.isSearchBTDevice = false;
        }
    }

    class BTScanCallback implements BluetoothAdapter.LeScanCallback {
        private String __JS__FUNCTION = "{devices:[%s]}";
        private Map<String, DCBluetoothDevice> scanList = new HashMap();

        public Map<String, DCBluetoothDevice> getScanList() {
            return this.scanList;
        }

        public BTScanCallback() {
        }

        @Override // android.bluetooth.BluetoothAdapter.LeScanCallback
        public void onLeScan(BluetoothDevice device1, int rssi, byte[] scanRecord) {
            DCBluetoothDevice dCBluetoothDevice = new DCBluetoothDevice(device1, scanRecord);
            dCBluetoothDevice.setRSSI(rssi);
            if (BluetoothUnder21.this.allowDuplicatesDevice) {
                BluetoothUnder21.this.execJsCallback(BluetoothBaseAdapter.CALLBACK_DEVICE_FOUND, StringUtil.format(this.__JS__FUNCTION, dCBluetoothDevice.toString()), true);
                this.scanList.put(device1.getAddress(), dCBluetoothDevice);
                return;
            }
            String address = device1.getAddress();
            if (this.scanList.containsKey(address)) {
                return;
            }
            this.scanList.put(address, dCBluetoothDevice);
            BluetoothUnder21.this.execJsCallback(BluetoothBaseAdapter.CALLBACK_DEVICE_FOUND, StringUtil.format(this.__JS__FUNCTION, dCBluetoothDevice.toString()), true);
        }
    }
}
