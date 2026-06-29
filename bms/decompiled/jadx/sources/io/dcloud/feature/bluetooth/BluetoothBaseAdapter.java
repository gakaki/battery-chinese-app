package io.dcloud.feature.bluetooth;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCallback;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.bluetooth.BluetoothGattService;
import android.bluetooth.BluetoothManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class BluetoothBaseAdapter implements MessageHandler.IMessages {
    private static String CALLBACK_ADAPTER_STATUS_CHANGED = "callback_adapter_status_changed";
    private static String CALLBACK_BLECHARACTERISTIC_VALUE_CHANGE = "callback_blecharacteristicvaluechange";
    private static String CALLBACK_CONNECTION_STATUS_CHANGED = "callback_connection_status_change";
    static String CALLBACK_DEVICE_FOUND = "callback_device_found";
    public static String CLIENT_CHARACTERISTIC_CONFIG = "00002902-0000-1000-8000-00805f9b34fb";
    private Map<String, BluetoothGatt> bleConnected;
    private Map<String, HashMap<String, IWebview>> callbacks;
    private HashMap<String, BluetoothGatt> createGatt;
    private BTBluetoothGattCallback gattCallback;
    private String getDeviceRSSICallback;
    private IWebview getDeviceRSSIWebview;
    boolean allowDuplicatesDevice = false;
    boolean isInit = false;
    boolean isSearchBTDevice = false;
    final String _JS_FUNCTION = DOMException.JSON_ERROR_INFO;
    String STATUS_ACTION = "io.dcloud.bluetooth.sendsearch";
    private BroadcastReceiver bluetoothStatuReceiver = new BroadcastReceiver() { // from class: io.dcloud.feature.bluetooth.BluetoothBaseAdapter.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if (action.equals("android.bluetooth.adapter.action.STATE_CHANGED")) {
                int intExtra = intent.getIntExtra("android.bluetooth.adapter.extra.STATE", 0);
                BluetoothBaseAdapter bluetoothBaseAdapter = BluetoothBaseAdapter.this;
                String str = BluetoothBaseAdapter.CALLBACK_ADAPTER_STATUS_CHANGED;
                Object[] objArr = new Object[2];
                objArr[0] = Boolean.valueOf(BluetoothBaseAdapter.this.isSearchBTDevice);
                objArr[1] = Boolean.valueOf(intExtra == 12);
                bluetoothBaseAdapter.execJsCallback(str, StringUtil.format("{discovering:%b,available:%b}", objArr), true);
                return;
            }
            if (action.equalsIgnoreCase(BluetoothBaseAdapter.this.STATUS_ACTION)) {
                BluetoothBaseAdapter.this.execJsCallback(BluetoothBaseAdapter.CALLBACK_ADAPTER_STATUS_CHANGED, StringUtil.format("{discovering:%b,available:%b}", Boolean.valueOf(BluetoothBaseAdapter.this.isSearchBTDevice), true), true);
            }
        }
    };

    public void getBluetoothDevices(IWebview pwebview, JSONArray args) {
    }

    public void startBluetoothDevicesDiscovery(IWebview pwebview, JSONArray args) {
    }

    public void stopBluetoothDevicesDiscovery(IWebview pwebview, JSONArray args) {
    }

    public void openBluetoothAdapter(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        if (!pwebview.getContext().getPackageManager().hasSystemFeature("android.hardware.bluetooth_le")) {
            execCallback(pwebview, strOptString, 10009, "system not support", JSUtil.ERROR);
            return;
        }
        if (defaultAdapter == null) {
            execCallback(pwebview, strOptString, 10010, "unsupport", JSUtil.ERROR);
            return;
        }
        if (!defaultAdapter.isEnabled()) {
            execCallback(pwebview, strOptString, GLMapStaticValue.AM_CALLBACK_CHANGEMAPLOGO, "not available", JSUtil.ERROR);
            return;
        }
        defaultAdapter.enable();
        this.isInit = true;
        this.gattCallback = new BTBluetoothGattCallback();
        execCallback(pwebview, strOptString, 0, "ok", JSUtil.f5263OK);
    }

    public void dispose(String pAppid) {
        Map<String, HashMap<String, IWebview>> map = this.callbacks;
        if (map != null) {
            HashMap<String, IWebview> map2 = map.get(CALLBACK_ADAPTER_STATUS_CHANGED);
            if (map2 != null) {
                for (String str : map2.keySet()) {
                    if (map2.get(str) != null) {
                        map2.get(str).getContext().unregisterReceiver(this.bluetoothStatuReceiver);
                    }
                }
            }
            this.callbacks.clear();
        }
        this.isInit = false;
        Map<String, BluetoothGatt> map3 = this.bleConnected;
        if (map3 == null || map3.size() <= 0) {
            return;
        }
        Iterator<String> it = this.bleConnected.keySet().iterator();
        while (it.hasNext()) {
            BluetoothGatt bluetoothGatt = this.bleConnected.get(it.next());
            bluetoothGatt.disconnect();
            bluetoothGatt.close();
        }
        this.bleConnected.clear();
    }

    public void closeBluetoothAdapter(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        if (!pwebview.getContext().getPackageManager().hasSystemFeature("android.hardware.bluetooth_le")) {
            execCallback(pwebview, strOptString, 10009, "system not support", JSUtil.ERROR);
            return;
        }
        if (defaultAdapter == null) {
            execCallback(pwebview, strOptString, 10010, "unsupport", JSUtil.ERROR);
            return;
        }
        if (!defaultAdapter.isEnabled()) {
            execCallback(pwebview, strOptString, GLMapStaticValue.AM_CALLBACK_CHANGEMAPLOGO, "not available", JSUtil.ERROR);
            return;
        }
        this.isInit = false;
        Map<String, BluetoothGatt> map = this.bleConnected;
        if (map != null && map.size() > 0) {
            Iterator<String> it = this.bleConnected.keySet().iterator();
            while (it.hasNext()) {
                BluetoothGatt bluetoothGatt = this.bleConnected.get(it.next());
                bluetoothGatt.disconnect();
                bluetoothGatt.close();
            }
            this.bleConnected.clear();
        }
        HashMap<String, BluetoothGatt> map2 = this.createGatt;
        if (map2 != null) {
            map2.clear();
        }
        execCallback(pwebview, strOptString, 0, "ok", JSUtil.f5263OK);
    }

    public void getBluetoothAdapterState(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        if (this.isInit) {
            Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format("{discovering:%b,available:true}", Boolean.valueOf(this.isSearchBTDevice)), JSUtil.f5263OK, true, false);
        } else {
            execCallback(pwebview, strOptString, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
        }
    }

    public void onBluetoothDeviceFound(IWebview pwebview, JSONArray args) {
        HashMap<String, IWebview> stringIWebviewHashMap = getStringIWebviewHashMap(CALLBACK_DEVICE_FOUND);
        stringIWebviewHashMap.put(args.optString(0), pwebview);
        this.callbacks.put(CALLBACK_DEVICE_FOUND, stringIWebviewHashMap);
    }

    public void onBluetoothAdapterStateChange(IWebview pwebview, JSONArray args) {
        HashMap<String, IWebview> stringIWebviewHashMap = getStringIWebviewHashMap(CALLBACK_ADAPTER_STATUS_CHANGED);
        stringIWebviewHashMap.put(args.optString(0), pwebview);
        this.callbacks.put(CALLBACK_ADAPTER_STATUS_CHANGED, stringIWebviewHashMap);
        IntentFilter intentFilter = new IntentFilter("android.bluetooth.adapter.action.STATE_CHANGED");
        IntentFilter intentFilter2 = new IntentFilter("android.bluetooth.device.action.ACL_CONNECTED");
        IntentFilter intentFilter3 = new IntentFilter("android.bluetooth.device.action.ACL_DISCONNECTED");
        IntentFilter intentFilter4 = new IntentFilter(this.STATUS_ACTION);
        pwebview.getContext().registerReceiver(this.bluetoothStatuReceiver, intentFilter);
        pwebview.getContext().registerReceiver(this.bluetoothStatuReceiver, intentFilter2);
        pwebview.getContext().registerReceiver(this.bluetoothStatuReceiver, intentFilter3);
        if (Build.VERSION.SDK_INT >= 33) {
            pwebview.getContext().registerReceiver(this.bluetoothStatuReceiver, intentFilter4, 4);
        } else {
            pwebview.getContext().registerReceiver(this.bluetoothStatuReceiver, intentFilter4);
        }
    }

    private HashMap<String, IWebview> getStringIWebviewHashMap(String key) {
        if (this.callbacks == null) {
            this.callbacks = new HashMap();
        }
        return new HashMap<>();
    }

    public void getConnectedBluetoothDevices(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        args.optJSONObject(1).optJSONArray(IApp.ConfigProperty.CONFIG_SERVICES);
        if (this.isInit) {
            BluetoothManager bluetoothManager = (BluetoothManager) pwebview.getContext().getSystemService("bluetooth");
            if (bluetoothManager != null) {
                List<BluetoothDevice> connectedDevices = bluetoothManager.getConnectedDevices(7);
                JSONArray jSONArray = new JSONArray();
                Map<String, BluetoothGatt> map = this.bleConnected;
                if (map != null && map.size() > 0) {
                    try {
                        for (BluetoothDevice bluetoothDevice : connectedDevices) {
                            JSONObject jSONObject = new JSONObject();
                            if (this.bleConnected.containsKey(bluetoothDevice.getAddress())) {
                                jSONObject.put("name", bluetoothDevice.getName());
                                jSONObject.put("deviceId", bluetoothDevice.getAddress());
                                jSONArray.put(jSONObject);
                            }
                        }
                    } catch (Exception unused) {
                    }
                }
                Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format("{devices:%s}", jSONArray.toString()), JSUtil.f5263OK, true, false);
                return;
            }
            return;
        }
        execCallback(pwebview, strOptString, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
    }

    public void createBLEConnection(IWebview pwebview, JSONArray args) {
        BluetoothGatt bluetoothGattConnectGatt;
        String strOptString = args.optString(0);
        JSONObject jSONObjectOptJSONObject = args.optJSONObject(1);
        String strOptString2 = jSONObjectOptJSONObject.optString("deviceId");
        String strOptString3 = jSONObjectOptJSONObject.optString("timeout");
        if (checkNull(pwebview, strOptString, strOptString2)) {
            return;
        }
        if (this.isInit) {
            BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
            if (this.bleConnected == null) {
                this.bleConnected = new HashMap();
            }
            if (this.createGatt == null) {
                this.createGatt = new HashMap<>();
            }
            try {
                BluetoothDevice remoteDevice = defaultAdapter.getRemoteDevice(strOptString2);
                if (this.bleConnected.containsKey(strOptString2) && this.bleConnected.get(strOptString2) != null) {
                    execCallback(pwebview, strOptString, -1, "already connect", JSUtil.ERROR);
                    return;
                }
                HashMap<String, IWebview> stringIWebviewHashMap = getStringIWebviewHashMap("");
                stringIWebviewHashMap.put(strOptString, pwebview);
                this.callbacks.put(strOptString2, stringIWebviewHashMap);
                if (Build.VERSION.SDK_INT >= 23) {
                    bluetoothGattConnectGatt = remoteDevice.connectGatt(pwebview.getContext(), false, this.gattCallback, 2);
                } else {
                    bluetoothGattConnectGatt = remoteDevice.connectGatt(pwebview.getContext(), false, this.gattCallback);
                }
                this.createGatt.put(strOptString2, bluetoothGattConnectGatt);
                if (!jSONObjectOptJSONObject.has("timeout") || PdrUtil.isEmpty(strOptString3)) {
                    return;
                }
                try {
                    MessageHandler.sendMessage(this, Long.parseLong(strOptString3), bluetoothGattConnectGatt);
                    return;
                } catch (Exception unused) {
                    return;
                }
            } catch (Exception unused2) {
                execCallback(pwebview, strOptString, GLMapStaticValue.AM_CALLBACK_NEED_NEXTFRAME, "no device", JSUtil.ERROR);
                return;
            }
        }
        execCallback(pwebview, strOptString, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
    }

    public void setBLEMTU(IWebview pwebview, JSONArray args) {
        String strOptString = args.optJSONObject(1).optString("deviceId");
        String strOptString2 = args.optString(0);
        String strOptString3 = args.optJSONObject(1).optString("mtu");
        if (Build.VERSION.SDK_INT < 21) {
            execCallback(pwebview, strOptString2, 10004, "not support", JSUtil.ERROR);
            return;
        }
        if (!this.isInit) {
            execCallback(pwebview, strOptString2, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
            return;
        }
        if (checkNull(pwebview, strOptString2, strOptString, strOptString3)) {
            return;
        }
        try {
            int i = Integer.parseInt(strOptString3);
            if (i > 22 && i <= 512) {
                Map<String, BluetoothGatt> map = this.bleConnected;
                if (map != null && map.containsKey(strOptString)) {
                    BluetoothGatt bluetoothGatt = this.bleConnected.get(strOptString);
                    if (bluetoothGatt != null) {
                        bluetoothGatt.requestMtu(i);
                        execCallback(pwebview, strOptString2, 0, "ok", JSUtil.f5263OK);
                    } else {
                        execCallback(pwebview, strOptString2, 10004, "no service", JSUtil.ERROR);
                    }
                } else {
                    execCallback(pwebview, strOptString2, 10004, "no connection", JSUtil.ERROR);
                }
            } else {
                execCallback(pwebview, strOptString2, 10013, "invalid data", JSUtil.ERROR);
            }
        } catch (Exception unused) {
            execCallback(pwebview, strOptString2, 10013, "parameter.mtu should be Number", JSUtil.ERROR);
        }
    }

    public void getBLEDeviceRSSI(IWebview pwebview, JSONArray args) {
        String strOptString = args.optJSONObject(1).optString("deviceId");
        String strOptString2 = args.optString(0);
        if (!this.isInit) {
            execCallback(pwebview, strOptString2, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
            return;
        }
        if (checkNull(pwebview, strOptString2, strOptString)) {
            return;
        }
        Map<String, BluetoothGatt> map = this.bleConnected;
        if (map != null && map.containsKey(strOptString) && this.bleConnected.get(strOptString) != null) {
            BluetoothGatt bluetoothGatt = this.bleConnected.get(strOptString);
            if (bluetoothGatt == null) {
                execCallback(pwebview, strOptString2, 10004, "no service", JSUtil.ERROR);
                return;
            }
            this.getDeviceRSSIWebview = pwebview;
            this.getDeviceRSSICallback = strOptString2;
            bluetoothGatt.readRemoteRssi();
            return;
        }
        execCallback(pwebview, strOptString2, 10004, "no connection", JSUtil.ERROR);
    }

    public void closeBLEConnection(IWebview pwebview, JSONArray args) {
        String strOptString = args.optJSONObject(1).optString("deviceId");
        String strOptString2 = args.optString(0);
        if (checkNull(pwebview, strOptString2, strOptString)) {
            return;
        }
        if (!this.isInit) {
            execCallback(pwebview, strOptString2, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
            return;
        }
        Map<String, BluetoothGatt> map = this.bleConnected;
        if (map == null) {
            execCallback(pwebview, strOptString2, 10004, "no connection", JSUtil.ERROR);
            return;
        }
        if (map.containsKey(strOptString) && this.bleConnected.get(strOptString) != null) {
            this.bleConnected.get(strOptString).disconnect();
        } else {
            HashMap<String, BluetoothGatt> map2 = this.createGatt;
            if (map2 != null && map2.containsKey(strOptString) && this.createGatt.get(strOptString) != null) {
                this.createGatt.get(strOptString).disconnect();
            }
        }
        execCallback(pwebview, strOptString2, 0, "ok", JSUtil.f5263OK);
    }

    public void getBLEDeviceCharacteristics(IWebview pwebview, JSONArray args) {
        JSONObject jSONObject;
        String strOptString = args.optString(0);
        JSONObject jSONObjectOptJSONObject = args.optJSONObject(1);
        String strOptString2 = jSONObjectOptJSONObject.optString("deviceId");
        String strOptString3 = jSONObjectOptJSONObject.optString("serviceId");
        if (checkNull(pwebview, strOptString, strOptString2, strOptString3)) {
            return;
        }
        if (this.isInit) {
            Map<String, BluetoothGatt> map = this.bleConnected;
            if (map != null && map.containsKey(strOptString2) && this.bleConnected.get(strOptString2) != null) {
                BluetoothGattService service = this.bleConnected.get(strOptString2).getService(UUID.fromString(strOptString3));
                if (service == null) {
                    execCallback(pwebview, strOptString, 10004, "no service", JSUtil.ERROR);
                    return;
                }
                List<BluetoothGattCharacteristic> characteristics = service.getCharacteristics();
                JSONArray jSONArray = new JSONArray();
                for (int i = 0; i < characteristics.size(); i++) {
                    BluetoothGattCharacteristic bluetoothGattCharacteristic = characteristics.get(i);
                    JSONObject jSONObject2 = null;
                    try {
                        jSONObject = new JSONObject();
                        try {
                            jSONObject.put("uuid", bluetoothGattCharacteristic.getUuid().toString().toUpperCase());
                            JSONObject jSONObject3 = new JSONObject();
                            int properties = bluetoothGattCharacteristic.getProperties();
                            jSONObject3.put("read", (properties & 2) > 0);
                            jSONObject3.put("write", (properties & 8) > 0 || (properties & 4) > 0);
                            jSONObject3.put("notify", (properties & 16) > 0);
                            jSONObject3.put("indicate", (properties & 32) > 0);
                            jSONObject.put("properties", jSONObject3);
                        } catch (JSONException unused) {
                            jSONObject2 = jSONObject;
                            jSONObject = jSONObject2;
                        }
                    } catch (JSONException unused2) {
                    }
                    jSONArray.put(jSONObject);
                }
                Deprecated_JSUtil.execCallback(pwebview, strOptString, StringUtil.format("{'characteristics':%s}", jSONArray.toString()), JSUtil.f5263OK, true, false);
                return;
            }
            execCallback(pwebview, strOptString, 10004, "no connection", JSUtil.ERROR);
            return;
        }
        execCallback(pwebview, strOptString, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
    }

    public void getBLEDeviceServices(IWebview pwebview, JSONArray args) {
        String strOptString = args.optJSONObject(1).optString("deviceId");
        String strOptString2 = args.optString(0);
        if (checkNull(pwebview, strOptString2, strOptString)) {
            return;
        }
        if (this.isInit) {
            BluetoothGatt bluetoothGatt = getBluetoothGatt(strOptString);
            if (bluetoothGatt != null) {
                List<BluetoothGattService> services = bluetoothGatt.getServices();
                JSONArray jSONArray = new JSONArray();
                for (BluetoothGattService bluetoothGattService : services) {
                    JSONObject jSONObject = new JSONObject();
                    try {
                        jSONObject.put("uuid", bluetoothGattService.getUuid().toString().toUpperCase());
                        jSONObject.put("isPrimary", bluetoothGattService.getType() == 0);
                    } catch (JSONException unused) {
                    }
                    jSONArray.put(jSONObject);
                }
                Deprecated_JSUtil.execCallback(pwebview, strOptString2, StringUtil.format("{'services':%s}", jSONArray.toString()), JSUtil.f5263OK, true, false);
                return;
            }
            execCallback(pwebview, strOptString2, 10004, "no connection", JSUtil.ERROR);
            return;
        }
        execCallback(pwebview, strOptString2, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
    }

    public void notifyBLECharacteristicValueChange(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        JSONObject jSONObjectOptJSONObject = args.optJSONObject(1);
        String strOptString2 = jSONObjectOptJSONObject.optString("serviceId");
        String strOptString3 = jSONObjectOptJSONObject.optString("deviceId");
        String strOptString4 = jSONObjectOptJSONObject.optString("characteristicId");
        boolean zOptBoolean = jSONObjectOptJSONObject.optBoolean("state", true);
        if (checkNull(pwebview, strOptString, strOptString2, strOptString3, strOptString4)) {
            return;
        }
        if (this.isInit) {
            BluetoothGatt bluetoothGatt = getBluetoothGatt(strOptString3);
            if (bluetoothGatt != null) {
                BluetoothGattService service = bluetoothGatt.getService(UUID.fromString(strOptString2));
                if (service != null) {
                    BluetoothGattCharacteristic characteristic = service.getCharacteristic(UUID.fromString(strOptString4));
                    if (characteristic == null) {
                        execCallback(pwebview, strOptString, 10005, "no characteristic", JSUtil.ERROR);
                        return;
                    }
                    boolean characteristicNotification = bluetoothGatt.setCharacteristicNotification(characteristic, true);
                    BluetoothGattDescriptor descriptor = characteristic.getDescriptor(UUID.fromString(CLIENT_CHARACTERISTIC_CONFIG));
                    if (descriptor == null) {
                        execCallback(pwebview, strOptString, 10008, "no descriptor", JSUtil.ERROR);
                        return;
                    }
                    if (!zOptBoolean) {
                        descriptor.setValue(BluetoothGattDescriptor.DISABLE_NOTIFICATION_VALUE);
                        bluetoothGatt.writeDescriptor(descriptor);
                    } else if ((characteristic.getProperties() & 32) == 32) {
                        descriptor.setValue(BluetoothGattDescriptor.ENABLE_INDICATION_VALUE);
                        bluetoothGatt.writeDescriptor(descriptor);
                    } else {
                        descriptor.setValue(BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE);
                        bluetoothGatt.writeDescriptor(descriptor);
                    }
                    if (characteristicNotification) {
                        execCallback(pwebview, strOptString, 0, "ok", JSUtil.f5263OK);
                        return;
                    } else {
                        execCallback(pwebview, strOptString, 10011, "notify fail", JSUtil.ERROR);
                        return;
                    }
                }
                execCallback(pwebview, strOptString, 10004, "no service", JSUtil.ERROR);
                return;
            }
            execCallback(pwebview, strOptString, 10004, "no connection", JSUtil.ERROR);
            return;
        }
        execCallback(pwebview, strOptString, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
    }

    private void execCallback(IWebview pwebview, String callbackid, int i, String s, int error) {
        Deprecated_JSUtil.execCallback(pwebview, callbackid, StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), s), error, true, false);
    }

    private BluetoothGatt getBluetoothGatt(String deviceid) {
        Map<String, BluetoothGatt> map = this.bleConnected;
        if (map == null || !map.containsKey(deviceid) || this.bleConnected.get(deviceid) == null) {
            return null;
        }
        return this.bleConnected.get(deviceid);
    }

    public void onBLECharacteristicValueChange(IWebview pwebview, JSONArray args) {
        HashMap<String, IWebview> stringIWebviewHashMap = getStringIWebviewHashMap(CALLBACK_BLECHARACTERISTIC_VALUE_CHANGE);
        stringIWebviewHashMap.put(args.optString(0), pwebview);
        this.callbacks.put(CALLBACK_BLECHARACTERISTIC_VALUE_CHANGE, stringIWebviewHashMap);
    }

    public void onBLEConnectionStateChange(IWebview pwebview, JSONArray args) {
        HashMap<String, IWebview> stringIWebviewHashMap = getStringIWebviewHashMap(CALLBACK_CONNECTION_STATUS_CHANGED);
        stringIWebviewHashMap.put(args.optString(0), pwebview);
        this.callbacks.put(CALLBACK_CONNECTION_STATUS_CHANGED, stringIWebviewHashMap);
    }

    public void readBLECharacteristicValue(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        JSONObject jSONObjectOptJSONObject = args.optJSONObject(1);
        String strOptString2 = jSONObjectOptJSONObject.optString("serviceId");
        String strOptString3 = jSONObjectOptJSONObject.optString("deviceId");
        String strOptString4 = jSONObjectOptJSONObject.optString("characteristicId");
        if (checkNull(pwebview, strOptString, strOptString2, strOptString3, strOptString4)) {
            return;
        }
        if (this.isInit) {
            BluetoothGatt bluetoothGatt = getBluetoothGatt(strOptString3);
            if (bluetoothGatt != null) {
                BluetoothGattService service = bluetoothGatt.getService(UUID.fromString(strOptString2));
                if (service != null) {
                    BluetoothGattCharacteristic characteristic = service.getCharacteristic(UUID.fromString(strOptString4));
                    if (characteristic == null) {
                        execCallback(pwebview, strOptString, 10005, "no characteristic", JSUtil.ERROR);
                        return;
                    } else if (bluetoothGatt.readCharacteristic(characteristic)) {
                        execCallback(pwebview, strOptString, 0, "ok", JSUtil.f5263OK);
                        return;
                    } else {
                        execCallback(pwebview, strOptString, 10007, "property not support", JSUtil.ERROR);
                        return;
                    }
                }
                return;
            }
            execCallback(pwebview, strOptString, 10004, "no connection", JSUtil.ERROR);
            return;
        }
        execCallback(pwebview, strOptString, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
    }

    public static byte[] hexToByte(String str) {
        byte[] bArr = new byte[str.length() / 2];
        for (int i = 0; i < str.length() / 2; i++) {
            int i2 = i * 2;
            bArr[i] = (byte) Integer.parseInt(str.substring(i2, i2 + 2), 16);
        }
        return bArr;
    }

    public static String bytesToHexString(byte[] bArray) {
        StringBuilder sb = new StringBuilder(bArray.length);
        for (byte b : bArray) {
            String hexString = Integer.toHexString(b & 255);
            if (hexString.length() < 2) {
                sb.append(0);
            }
            sb.append(hexString.toUpperCase());
        }
        return sb.toString();
    }

    public void writeBLECharacteristicValue(IWebview pwebview, JSONArray args) {
        String strOptString = args.optString(0);
        JSONObject jSONObjectOptJSONObject = args.optJSONObject(1);
        String strOptString2 = jSONObjectOptJSONObject.optString("serviceId");
        String strOptString3 = jSONObjectOptJSONObject.optString("deviceId");
        String strOptString4 = jSONObjectOptJSONObject.optString("characteristicId");
        String strOptString5 = jSONObjectOptJSONObject.optString("value");
        if (checkNull(pwebview, strOptString, strOptString2, strOptString3, strOptString4, strOptString5)) {
            return;
        }
        byte[] bArrHexToByte = hexToByte(strOptString5);
        if (this.isInit) {
            BluetoothGatt bluetoothGatt = getBluetoothGatt(strOptString3);
            if (bluetoothGatt != null) {
                BluetoothGattService service = bluetoothGatt.getService(UUID.fromString(strOptString2));
                if (service != null) {
                    BluetoothGattCharacteristic characteristic = service.getCharacteristic(UUID.fromString(strOptString4));
                    if (characteristic == null) {
                        execCallback(pwebview, strOptString, 10005, "no characteristic", JSUtil.ERROR);
                        return;
                    }
                    characteristic.setValue(bArrHexToByte);
                    if (bluetoothGatt.writeCharacteristic(characteristic)) {
                        execCallback(pwebview, strOptString, 0, "ok", JSUtil.f5263OK);
                        return;
                    } else {
                        execCallback(pwebview, strOptString, 10007, "property not support", JSUtil.ERROR);
                        return;
                    }
                }
                return;
            }
            execCallback(pwebview, strOptString, 10004, "no connection", JSUtil.ERROR);
            return;
        }
        execCallback(pwebview, strOptString, ADSim.INTISPLSH, "not init", JSUtil.ERROR);
    }

    boolean checkNull(IWebview pwebview, String callbackid, String... param) {
        for (String str : param) {
            if (PdrUtil.isEmpty(str)) {
                execCallback(pwebview, callbackid, 10013, "invalid data,please check parameters", JSUtil.ERROR);
                return true;
            }
        }
        return false;
    }

    protected void execJsCallback(String type, String msg, boolean keepCallback, boolean isResultOk) {
        HashMap<String, IWebview> map;
        Map<String, HashMap<String, IWebview>> map2 = this.callbacks;
        if (map2 == null || (map = map2.get(type)) == null) {
            return;
        }
        for (String str : map.keySet()) {
            Deprecated_JSUtil.execCallback(map.get(str), str, msg, isResultOk ? JSUtil.f5263OK : JSUtil.ERROR, true, keepCallback);
        }
    }

    protected void execJsCallback(String type, String msg, boolean keepCallback) {
        execJsCallback(type, msg, keepCallback, true);
    }

    @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
    public void execute(Object pArgs) {
        HashMap<String, IWebview> map;
        try {
            BluetoothGatt bluetoothGatt = (BluetoothGatt) pArgs;
            String address = bluetoothGatt.getDevice().getAddress();
            if ((!this.bleConnected.containsKey(address) || this.bleConnected.get(address) == null) && (map = this.callbacks.get(address)) != null && map.size() > 0) {
                Iterator<Map.Entry<String, IWebview>> it = map.entrySet().iterator();
                if (it.hasNext()) {
                    Map.Entry<String, IWebview> next = it.next();
                    IWebview value = next.getValue();
                    String key = next.getKey();
                    Iterator<BluetoothDevice> it2 = ((BluetoothManager) value.getContext().getSystemService("bluetooth")).getConnectedDevices(7).iterator();
                    while (it2.hasNext()) {
                        if (it2.next().getAddress().equals(address)) {
                            return;
                        }
                    }
                    bluetoothGatt.disconnect();
                    execCallback(value, key, 10012, "operate time out", JSUtil.ERROR);
                    this.callbacks.remove(address);
                }
            }
        } catch (Exception unused) {
        }
    }

    private class BTBluetoothGattCallback extends BluetoothGattCallback {
        @Override // android.bluetooth.BluetoothGattCallback
        public void onCharacteristicWrite(BluetoothGatt gatt, BluetoothGattCharacteristic characteristic, int status) {
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onServicesDiscovered(BluetoothGatt gatt, int status) {
        }

        private BTBluetoothGattCallback() {
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onConnectionStateChange(BluetoothGatt gatt, int status, int newState) {
            String address = gatt.getDevice().getAddress();
            if (status != 0 || newState != 2) {
                if (newState == 0) {
                    BluetoothBaseAdapter.this.execJsCallback(address, StringUtil.format(DOMException.JSON_ERROR_INFO, 10012, "operate time out"), false, false);
                    BluetoothBaseAdapter.this.callbacks.remove(address);
                }
                if (BluetoothBaseAdapter.this.bleConnected != null && BluetoothBaseAdapter.this.bleConnected.containsKey(address)) {
                    ((BluetoothGatt) BluetoothBaseAdapter.this.bleConnected.get(address)).disconnect();
                    ((BluetoothGatt) BluetoothBaseAdapter.this.bleConnected.get(address)).close();
                    BluetoothBaseAdapter.this.bleConnected.remove(address);
                    BluetoothBaseAdapter.this.execJsCallback(BluetoothBaseAdapter.CALLBACK_CONNECTION_STATUS_CHANGED, StringUtil.format("{deviceId:'%s',connected:%b}", address, false), true);
                    return;
                }
                gatt.disconnect();
                gatt.close();
                return;
            }
            gatt.discoverServices();
            BluetoothBaseAdapter.this.bleConnected.put(address, gatt);
            BluetoothBaseAdapter.this.execJsCallback(address, StringUtil.format(DOMException.JSON_ERROR_INFO, 0, "ok"), false);
            BluetoothBaseAdapter.this.callbacks.remove(address);
            BluetoothBaseAdapter.this.execJsCallback(BluetoothBaseAdapter.CALLBACK_CONNECTION_STATUS_CHANGED, StringUtil.format("{deviceId:'%s',connected:%b}", address, true), true);
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onCharacteristicChanged(BluetoothGatt gatt, BluetoothGattCharacteristic characteristic) {
            BluetoothBaseAdapter.this.execJsCallback(BluetoothBaseAdapter.CALLBACK_BLECHARACTERISTIC_VALUE_CHANGE, StringUtil.format("{deviceId:'%s',serviceId:'%s',characteristicId:'%s',value:'%s'}", gatt.getDevice().getAddress().toUpperCase(), characteristic.getService().getUuid().toString().toUpperCase(), characteristic.getUuid().toString().toUpperCase(), BluetoothBaseAdapter.bytesToHexString(characteristic.getValue())), true);
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onCharacteristicRead(BluetoothGatt gatt, BluetoothGattCharacteristic characteristic, int status) {
            BluetoothBaseAdapter.this.execJsCallback(BluetoothBaseAdapter.CALLBACK_BLECHARACTERISTIC_VALUE_CHANGE, StringUtil.format("{deviceId:'%s',serviceId:'%s',characteristicId:'%s',value:'%s'}", gatt.getDevice().getAddress().toUpperCase(), characteristic.getService().getUuid().toString().toUpperCase(), characteristic.getUuid().toString().toUpperCase(), BluetoothBaseAdapter.bytesToHexString(characteristic.getValue())), true);
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onReadRemoteRssi(BluetoothGatt gatt, int rssi, int status) {
            if (BluetoothBaseAdapter.this.getDeviceRSSIWebview == null || BluetoothBaseAdapter.this.getDeviceRSSICallback == null) {
                return;
            }
            Deprecated_JSUtil.execCallback(BluetoothBaseAdapter.this.getDeviceRSSIWebview, BluetoothBaseAdapter.this.getDeviceRSSICallback, StringUtil.format("{RSSI:%d,code:%d}", Integer.valueOf(rssi), 0), JSUtil.f5263OK, true, false);
            BluetoothBaseAdapter.this.getDeviceRSSIWebview = null;
            BluetoothBaseAdapter.this.getDeviceRSSICallback = null;
        }
    }
}
