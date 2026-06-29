package io.dcloud.feature.iBeacon;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.location.LocationManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.util.Log;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;
import com.hjq.permissions.Permission;
import com.taobao.weex.p024ui.component.WXImage;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.DHInterface.StandardFeature;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class WxBluetoothFeatureImpl extends StandardFeature {
    private static final int MSG_BEACON_SCAN_RESTART_NOTIFY = 2;
    private static final int MSG_BEACON_SCAN_UPDATE_NOTIFY = 1;
    private static final String TAG = "WxBluetoothFeatureImpl";
    private IBeaconContainer iBeaconContainer = new IBeaconContainer();
    private boolean mBeaconScanFlag = false;
    private long beaconScanUpdateMillis = 1000;
    private long beaconScanRestartMillis = 15000;
    private Handler handler = new Handler() { // from class: io.dcloud.feature.iBeacon.WxBluetoothFeatureImpl.1
        @Override // android.os.Handler
        public void handleMessage(Message msg) {
            BluetoothAdapter defaultAdapter;
            super.handleMessage(msg);
            int i = msg.what;
            if (i == 1) {
                WxBluetoothFeatureImpl.this.processBeaconRecords();
                WxBluetoothFeatureImpl.this.startBeaconScanNotifyCheck();
            } else {
                if (i != 2) {
                    return;
                }
                if (WxBluetoothFeatureImpl.this.mBeaconScanFlag && (defaultAdapter = BluetoothAdapter.getDefaultAdapter()) != null && defaultAdapter.isEnabled()) {
                    defaultAdapter.stopLeScan(WxBluetoothFeatureImpl.this.leScanCallback);
                    defaultAdapter.stopLeScan(WxBluetoothFeatureImpl.this.leScanCallback);
                }
                WxBluetoothFeatureImpl.this.startBeaconScanRestartNotify();
            }
        }
    };

    /* JADX INFO: renamed from: sm */
    private SensorManager f5790sm = null;
    private Sensor orientationSensor = null;
    private Sensor accelerometerSensor = null;
    private Sensor magneticSensor = null;
    private float[] accelerometerValues = null;
    private float[] magneticValues = null;
    private float[] rotateValues = new float[9];
    private float[] resultValues = new float[3];
    private double rotateDegree = 0.0d;
    private IWebview bindWebview = null;
    private String bindCallbackID = null;
    private Map<String, IWebview> updateListener = null;
    private BluetoothAdapter.LeScanCallback leScanCallback = new BluetoothAdapter.LeScanCallback() { // from class: io.dcloud.feature.iBeacon.WxBluetoothFeatureImpl.5
        @Override // android.bluetooth.BluetoothAdapter.LeScanCallback
        public void onLeScan(BluetoothDevice device, int rssi, byte[] scanRecord) {
            WxBluetoothFeatureImpl.this.iBeaconContainer.update(device, rssi, scanRecord);
            Log.d(WxBluetoothFeatureImpl.TAG, "onLeScan: " + WxBluetoothFeatureImpl.this.iBeaconContainer.getBeacons().size());
        }
    };

    /* JADX INFO: renamed from: df */
    private DecimalFormat f5789df = new DecimalFormat("0.000000");
    private DecimalFormat df_heading = new DecimalFormat("0.0000");
    private SensorEventListener sensorEventListener = new SensorEventListener() { // from class: io.dcloud.feature.iBeacon.WxBluetoothFeatureImpl.7
        private long lastRotateUpdateMillis = 0;

        @Override // android.hardware.SensorEventListener
        public void onAccuracyChanged(Sensor sensor, int accuracy) {
        }

        @Override // android.hardware.SensorEventListener
        public void onSensorChanged(SensorEvent event) {
            int type = event.sensor.getType();
            if (type == 1) {
                WxBluetoothFeatureImpl.this.accelerometerValues = event.values;
            } else {
                if (type != 2) {
                    return;
                }
                WxBluetoothFeatureImpl.this.magneticValues = event.values;
            }
            if (WxBluetoothFeatureImpl.this.accelerometerValues == null || WxBluetoothFeatureImpl.this.magneticValues == null) {
                return;
            }
            SensorManager.getRotationMatrix(WxBluetoothFeatureImpl.this.rotateValues, null, WxBluetoothFeatureImpl.this.accelerometerValues, WxBluetoothFeatureImpl.this.magneticValues);
            SensorManager.getOrientation(WxBluetoothFeatureImpl.this.rotateValues, WxBluetoothFeatureImpl.this.resultValues);
            WxBluetoothFeatureImpl.this.rotateDegree = (Math.toDegrees(WxBluetoothFeatureImpl.this.resultValues[0]) + 360.0d) % 360.0d;
            long timeInMillis = Calendar.getInstance().getTimeInMillis();
            if (timeInMillis - this.lastRotateUpdateMillis >= 250) {
                WxBluetoothFeatureImpl.this.processBeaconRecords();
                this.lastRotateUpdateMillis = timeInMillis;
            }
        }
    };
    private BroadcastReceiver bluetoothStatuReceiver = new BroadcastReceiver() { // from class: io.dcloud.feature.iBeacon.WxBluetoothFeatureImpl.8
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent.getAction() == "android.bluetooth.adapter.action.STATE_CHANGED") {
                int intExtra = intent.getIntExtra("android.bluetooth.adapter.extra.STATE", 0);
                if (intExtra == 12) {
                    Deprecated_JSUtil.execCallback(WxBluetoothFeatureImpl.this.bindWebview, WxBluetoothFeatureImpl.this.bindCallbackID, StringUtil.format("{discovering:%b,available:true}", Boolean.valueOf(WxBluetoothFeatureImpl.this.mBeaconScanFlag)), JSUtil.f5263OK, true, true);
                } else if (intExtra == 10) {
                    WxBluetoothFeatureImpl.this.stopDiscovery();
                    Deprecated_JSUtil.execCallback(WxBluetoothFeatureImpl.this.bindWebview, WxBluetoothFeatureImpl.this.bindCallbackID, StringUtil.format("{discovering:%b,available:false}", Boolean.valueOf(WxBluetoothFeatureImpl.this.mBeaconScanFlag)), JSUtil.f5263OK, true, true);
                }
            }
        }
    };

    public void getBluetoothAdapterState(IWebview pWebview, JSONArray array) {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startBeaconScanNotifyCheck() {
        this.handler.removeMessages(1);
        this.handler.sendEmptyMessageDelayed(1, this.beaconScanUpdateMillis);
    }

    private void stopBeaconScanNotifyCheck() {
        this.handler.removeMessages(1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startBeaconScanRestartNotify() {
        this.handler.removeMessages(2);
        this.handler.sendEmptyMessageDelayed(2, this.beaconScanRestartMillis);
    }

    private void stopBeaconScanRestartNotify() {
        this.handler.removeMessages(2);
    }

    @Override // io.dcloud.common.DHInterface.StandardFeature, io.dcloud.common.DHInterface.BaseFeature, io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String s) {
        super.init(absMgr, s);
        startBeaconScanNotifyCheck();
        SensorManager sensorManager = (SensorManager) this.mApplicationContext.getSystemService("sensor");
        this.f5790sm = sensorManager;
        this.orientationSensor = sensorManager.getDefaultSensor(3);
        this.accelerometerSensor = this.f5790sm.getDefaultSensor(1);
        this.magneticSensor = this.f5790sm.getDefaultSensor(2);
        this.f5790sm.registerListener(this.sensorEventListener, this.accelerometerSensor, 1);
        this.f5790sm.registerListener(this.sensorEventListener, this.magneticSensor, 1);
        this.updateListener = new HashMap();
    }

    @Override // io.dcloud.common.DHInterface.BaseFeature, io.dcloud.common.DHInterface.IFeature
    public void dispose(String s) {
        BluetoothAdapter defaultAdapter;
        super.dispose(s);
        stopBeaconScanNotifyCheck();
        this.f5790sm.unregisterListener(this.sensorEventListener, this.accelerometerSensor);
        this.f5790sm.unregisterListener(this.sensorEventListener, this.magneticSensor);
        if (this.mBeaconScanFlag && (defaultAdapter = BluetoothAdapter.getDefaultAdapter()) != null) {
            defaultAdapter.stopLeScan(this.leScanCallback);
            this.mBeaconScanFlag = false;
        }
        IWebview iWebview = this.bindWebview;
        if (iWebview != null) {
            iWebview.getContext().unregisterReceiver(this.bluetoothStatuReceiver);
        }
    }

    @Override // io.dcloud.common.DHInterface.BaseFeature, io.dcloud.common.DHInterface.IBoot
    public void onStart(Context context, Bundle bundle, String[] strings) {
        super.onStart(context, bundle, strings);
    }

    @Override // io.dcloud.common.DHInterface.BaseFeature, io.dcloud.common.DHInterface.IBoot
    public void onStop() {
        super.onStop();
    }

    public void openBluetoothAdapter(IWebview pWebview, JSONArray array) {
        AppRuntime.checkPrivacyComplianceAndPrompt(pWebview.getContext(), "Geolocation-openBluetoothAdapter");
        String strOptString = array.optString(0);
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        int i = GLMapStaticValue.AM_CALLBACK_CHANGEMAPLOGO;
        if (defaultAdapter != null && defaultAdapter.enable()) {
            i = 0;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("code", i);
        } catch (Exception e) {
            e.printStackTrace();
        }
        JSUtil.execCallback(pWebview, strOptString, jSONObject, i == 0 ? JSUtil.f5263OK : JSUtil.ERROR, false);
    }

    public void closeBluetoothAdapter(IWebview pWebview, JSONArray array) {
        AppRuntime.checkPrivacyComplianceAndPrompt(pWebview.getContext(), "Geolocation-closeBluetoothAdapter");
        String strOptString = array.optString(0);
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        int i = GLMapStaticValue.AM_CALLBACK_CHANGEMAPLOGO;
        if (defaultAdapter != null && defaultAdapter.disable()) {
            i = 0;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("code", i);
        } catch (Exception e) {
            e.printStackTrace();
        }
        JSUtil.execCallback(pWebview, strOptString, jSONObject, i == 0 ? JSUtil.f5263OK : JSUtil.ERROR, false);
    }

    public static final boolean isGpsEnable(final Context context) {
        LocationManager locationManager = (LocationManager) context.getSystemService("location");
        return locationManager.isProviderEnabled(GeocodeSearch.GPS) || locationManager.isProviderEnabled("network");
    }

    public void startBeaconDiscovery(final IWebview pWebview, final JSONArray array) {
        AppRuntime.checkPrivacyComplianceAndPrompt(pWebview.getContext(), "Geolocation-startBeaconDiscovery");
        final ICallBack iCallBack = new ICallBack() { // from class: io.dcloud.feature.iBeacon.WxBluetoothFeatureImpl.2
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int pType, Object pArgs) {
                String str;
                int i;
                String strOptString = array.optString(0);
                JSONArray jSONArrayOptJSONArray = array.optJSONArray(1);
                BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
                defaultAdapter.enable();
                if (defaultAdapter == null) {
                    WxBluetoothFeatureImpl.this.mBeaconScanFlag = false;
                    i = 11000;
                    str = "Bluetooth is not supported on this hardware platform";
                } else if (!defaultAdapter.isEnabled()) {
                    WxBluetoothFeatureImpl.this.mBeaconScanFlag = false;
                    i = 11001;
                    str = "Bluetooth is off";
                } else {
                    if (WxBluetoothFeatureImpl.this.mBeaconScanFlag) {
                        Deprecated_JSUtil.execCallback(pWebview, strOptString, "{code:11003,message:'already start'}", JSUtil.ERROR, true, false);
                        return null;
                    }
                    if (!WxBluetoothFeatureImpl.isGpsEnable(pWebview.getContext())) {
                        WxBluetoothFeatureImpl.this.mBeaconScanFlag = false;
                        i = 11002;
                        str = "location service unavailable";
                    } else {
                        defaultAdapter.stopLeScan(WxBluetoothFeatureImpl.this.leScanCallback);
                        defaultAdapter.startLeScan(WxBluetoothFeatureImpl.this.leScanCallback);
                        WxBluetoothFeatureImpl.this.mBeaconScanFlag = true;
                        str = "";
                        i = 0;
                    }
                }
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("code", i);
                    jSONObject.put("message", str);
                } catch (Exception e) {
                    e.printStackTrace();
                }
                IBeaconContainer.setWxBeaconUUID(jSONArrayOptJSONArray);
                JSUtil.execCallback(pWebview, strOptString, jSONObject, i == 0 ? JSUtil.f5263OK : JSUtil.ERROR, false);
                return null;
            }
        };
        if (Build.VERSION.SDK_INT >= 31) {
            PermissionUtil.useSystemPermissions(pWebview.getActivity(), new String[]{Permission.BLUETOOTH_SCAN, Permission.BLUETOOTH_CONNECT, Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION}, new PermissionUtil.Request() { // from class: io.dcloud.feature.iBeacon.WxBluetoothFeatureImpl.3
                int time = 0;

                @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                public void onGranted(String streamPerName) {
                    int i = this.time + 1;
                    this.time = i;
                    if (i == 4) {
                        iCallBack.onCallBack(0, null);
                    }
                }

                @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                public void onDenied(String streamPerName) {
                    String strOptString = array.optString(0);
                    Deprecated_JSUtil.execCallback(pWebview, strOptString, StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(ADSim.INTISPLSH), streamPerName + "permission denied"), JSUtil.ERROR, true, false);
                }
            });
        } else {
            PermissionUtil.useSystemPermission(pWebview.getActivity(), Permission.ACCESS_COARSE_LOCATION, new PermissionUtil.Request() { // from class: io.dcloud.feature.iBeacon.WxBluetoothFeatureImpl.4
                @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                public void onDenied(String streamPerName) {
                }

                @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                public void onGranted(String streamPerName) {
                }
            });
            iCallBack.onCallBack(0, null);
        }
    }

    public void stopBeaconDiscovery(IWebview pWebview, JSONArray array) {
        String str;
        int i;
        AppRuntime.checkPrivacyComplianceAndPrompt(pWebview.getContext(), "Geolocation-stopBeaconDiscovery");
        String strOptString = array.optString(0);
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        if (defaultAdapter == null) {
            i = 11000;
            str = "Bluetooth is not supported on this hardware platform";
        } else if (!defaultAdapter.isEnabled()) {
            i = 11001;
            str = "Bluetooth is off";
        } else if (isGpsEnable(pWebview.getContext())) {
            defaultAdapter.stopLeScan(this.leScanCallback);
            str = WXImage.SUCCEED;
            i = 0;
        } else {
            i = 11002;
            str = "location service unavailable";
        }
        this.mBeaconScanFlag = false;
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("code", i);
            jSONObject.put("message", str);
        } catch (Exception e) {
            e.printStackTrace();
        }
        JSUtil.execCallback(pWebview, strOptString, jSONObject, i == 0 ? JSUtil.f5263OK : JSUtil.ERROR, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopDiscovery() {
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        if (defaultAdapter != null && defaultAdapter.isEnabled()) {
            defaultAdapter.stopLeScan(this.leScanCallback);
        }
        this.mBeaconScanFlag = false;
    }

    public void getBeacons(IWebview pWebview, JSONArray array) {
        String str;
        int i;
        AppRuntime.checkPrivacyComplianceAndPrompt(pWebview.getContext(), "Geolocation-getBeacons");
        String strOptString = array.optString(0);
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        JSONArray beaconsJSON = null;
        if (defaultAdapter == null) {
            i = 11000;
            str = "Bluetooth is not supported on this hardware platform";
        } else if (defaultAdapter.isEnabled()) {
            beaconsJSON = getBeaconsJSON();
            str = WXImage.SUCCEED;
            i = 0;
        } else {
            i = 11001;
            str = "Bluetooth is off";
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("code", i);
            if (beaconsJSON != null) {
                jSONObject.put("beacons", beaconsJSON);
            } else {
                jSONObject.put("message", str);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        JSUtil.execCallback(pWebview, strOptString, jSONObject, i == 0 ? JSUtil.f5263OK : JSUtil.ERROR, false);
    }

    public void onBeaconUpdate(IWebview pWebview, JSONArray array) {
        AppRuntime.checkPrivacyComplianceAndPrompt(pWebview.getContext(), "Geolocation-onBeaconUpdate");
        this.updateListener.put(array.optString(0), pWebview);
    }

    public void onBeaconServiceChange(IWebview pWebview, JSONArray array) {
        AppRuntime.checkPrivacyComplianceAndPrompt(pWebview.getContext(), "Geolocation-onBeaconServiceChange");
        this.bindCallbackID = array.optString(0);
        this.bindWebview = pWebview;
        IntentFilter intentFilter = new IntentFilter("android.bluetooth.adapter.action.STATE_CHANGED");
        IntentFilter intentFilter2 = new IntentFilter("android.bluetooth.device.action.ACL_CONNECTED");
        IntentFilter intentFilter3 = new IntentFilter("android.bluetooth.device.action.ACL_DISCONNECTED");
        pWebview.getContext().registerReceiver(this.bluetoothStatuReceiver, intentFilter);
        pWebview.getContext().registerReceiver(this.bluetoothStatuReceiver, intentFilter2);
        pWebview.getContext().registerReceiver(this.bluetoothStatuReceiver, intentFilter3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void processBeaconRecords() {
        if (this.mBeaconScanFlag) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("code", 0);
                jSONObject.put("beacons", getBeaconsJSON());
            } catch (Exception e) {
                e.printStackTrace();
            }
            for (String str : this.updateListener.keySet()) {
                JSUtil.execCallback(this.updateListener.get(str), str, jSONObject, JSUtil.f5263OK, true);
            }
        }
    }

    private JSONArray getBeaconsJSON() {
        JSONArray jSONArray = new JSONArray();
        Map<String, IBeaconRecord> beacons = this.iBeaconContainer.getBeacons();
        if (!beacons.isEmpty()) {
            ArrayList<IBeaconRecord> arrayList = new ArrayList(beacons.values());
            Collections.sort(arrayList, new Comparator<IBeaconRecord>() { // from class: io.dcloud.feature.iBeacon.WxBluetoothFeatureImpl.6
                @Override // java.util.Comparator
                public int compare(IBeaconRecord o1, IBeaconRecord o2) {
                    return o1.getRssi() - o2.getRssi();
                }
            });
            try {
                for (IBeaconRecord iBeaconRecord : arrayList) {
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("uuid", iBeaconRecord.getUuid());
                    jSONObject.put("major", String.valueOf(iBeaconRecord.getMajor()));
                    jSONObject.put("minor", String.valueOf(iBeaconRecord.getMinor()));
                    jSONObject.put("rssi", String.valueOf(iBeaconRecord.getRssi()));
                    jSONObject.put("accuracy", this.f5789df.format(iBeaconRecord.getAccuracy()));
                    jSONObject.put("heading", this.df_heading.format(this.rotateDegree));
                    jSONArray.put(jSONObject);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return jSONArray;
    }
}
