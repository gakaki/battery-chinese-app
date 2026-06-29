package io.dcloud.feature.bluetooth;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.le.BluetoothLeScanner;
import android.bluetooth.le.ScanCallback;
import android.bluetooth.le.ScanFilter;
import android.bluetooth.le.ScanResult;
import android.bluetooth.le.ScanSettings;
import android.content.Intent;
import android.os.Build;
import android.os.ParcelUuid;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class BluetoothOver21 extends BluetoothBaseAdapter {
    private BTScanCallback mScanCallback;
    private BluetoothLeScanner scanner;

    @Override // io.dcloud.feature.bluetooth.BluetoothBaseAdapter
    public void closeBluetoothAdapter(IWebview pwebview, JSONArray args) {
        BluetoothLeScanner bluetoothLeScanner;
        BTScanCallback bTScanCallback;
        super.closeBluetoothAdapter(pwebview, args);
        if (!this.isSearchBTDevice || Build.VERSION.SDK_INT < 21 || (bluetoothLeScanner = this.scanner) == null || (bTScanCallback = this.mScanCallback) == null) {
            return;
        }
        bluetoothLeScanner.stopScan(bTScanCallback);
        this.isSearchBTDevice = false;
    }

    @Override // io.dcloud.feature.bluetooth.BluetoothBaseAdapter
    public void getBluetoothDevices(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        if (!this.isInit) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(ADSim.INTISPLSH), "not init"), JSUtil.ERROR, true, false);
            return;
        }
        StringBuilder sb = new StringBuilder();
        BTScanCallback bTScanCallback = this.mScanCallback;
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
    public void startBluetoothDevicesDiscovery(IWebview pwebview, JSONArray args) {
        ArrayList arrayList;
        String strOptString = args.optString(0);
        JSONObject jSONObjectOptJSONObject = args.optJSONObject(1);
        JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray(IApp.ConfigProperty.CONFIG_SERVICES);
        this.allowDuplicatesDevice = jSONObjectOptJSONObject.optBoolean("allowDuplicatesKey", false);
        String strOptString2 = jSONObjectOptJSONObject.optString("interval");
        if (!this.isInit) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(ADSim.INTISPLSH), "not init"), JSUtil.ERROR, true, false);
            return;
        }
        this.mScanCallback = new BTScanCallback(this);
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        if (defaultAdapter == null || Build.VERSION.SDK_INT < 21) {
            return;
        }
        this.scanner = defaultAdapter.getBluetoothLeScanner();
        ScanSettings.Builder builder = new ScanSettings.Builder();
        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0) {
            arrayList = null;
        } else {
            arrayList = new ArrayList();
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                ScanFilter.Builder builder2 = new ScanFilter.Builder();
                builder2.setServiceUuid(new ParcelUuid(UUID.fromString(jSONArrayOptJSONArray.optString(i))));
                arrayList.add(builder2.build());
            }
        }
        if (!PdrUtil.isEmpty(strOptString2)) {
            try {
                builder.setReportDelay(Long.parseLong(strOptString2));
            } catch (Exception unused) {
            }
        }
        this.scanner.startScan((List<ScanFilter>) arrayList, builder.build(), this.mScanCallback);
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
        BluetoothLeScanner bluetoothLeScanner;
        BTScanCallback bTScanCallback;
        String strOptString = args.optString(0);
        if (!this.isInit) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(ADSim.INTISPLSH), "not init"), JSUtil.ERROR, true, false);
            return;
        }
        if (Build.VERSION.SDK_INT < 21 || (bluetoothLeScanner = this.scanner) == null || (bTScanCallback = this.mScanCallback) == null) {
            return;
        }
        bluetoothLeScanner.stopScan(bTScanCallback);
        this.isSearchBTDevice = false;
        Intent intent = new Intent();
        intent.setAction(this.STATUS_ACTION);
        intent.setPackage(pwebview.getContext().getPackageName());
        intent.putExtra("android.bluetooth.adapter.extra.STATE", 12);
        pwebview.getContext().sendBroadcast(intent);
        Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, 0, "ok"), JSUtil.f5263OK, true, false);
    }

    @Override // io.dcloud.feature.bluetooth.BluetoothBaseAdapter
    public void dispose(String pAppid) {
        super.dispose(pAppid);
        if (!this.isSearchBTDevice || Build.VERSION.SDK_INT < 21) {
            return;
        }
        this.scanner.stopScan(this.mScanCallback);
        this.isSearchBTDevice = false;
    }

    private class BTScanCallback extends ScanCallback {
        private String __JS__FUNCTION;
        private String callbackId;
        private IWebview pwebview;
        private Map<String, DCBluetoothDevice> scanList;

        public Map<String, DCBluetoothDevice> getScanList() {
            return this.scanList;
        }

        @Override // android.bluetooth.le.ScanCallback
        public void onScanFailed(int errorCode) {
        }

        public BTScanCallback(final BluetoothOver21 this$0) {
            this(null, null);
        }

        public BTScanCallback(IWebview pwebview, String callbackId) {
            this.__JS__FUNCTION = "{devices:[%s]}";
            this.pwebview = pwebview;
            this.callbackId = callbackId;
            this.scanList = new HashMap();
        }

        @Override // android.bluetooth.le.ScanCallback
        public void onScanResult(int callbackType, ScanResult result) {
            DCBluetoothDevice dCBluetoothDevice = new DCBluetoothDevice(result);
            if (BluetoothOver21.this.allowDuplicatesDevice) {
                BluetoothOver21.this.execJsCallback(BluetoothBaseAdapter.CALLBACK_DEVICE_FOUND, StringUtil.format(this.__JS__FUNCTION, dCBluetoothDevice.toString()), true);
                return;
            }
            String address = result.getDevice().getAddress();
            if (this.scanList.containsKey(address)) {
                return;
            }
            this.scanList.put(address, dCBluetoothDevice);
            BluetoothOver21.this.execJsCallback(BluetoothBaseAdapter.CALLBACK_DEVICE_FOUND, StringUtil.format(this.__JS__FUNCTION, dCBluetoothDevice.toString()), true);
        }
    }
}
