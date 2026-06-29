package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClient;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.AMapLocationListener;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.district.DistrictSearchQuery;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.taobao.weex.bridge.WXBridgeManager;
import com.taobao.weex.common.Constants;
import io.dcloud.common.constant.AbsoluteConst;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.i */
/* JADX INFO: compiled from: H5LocationClient.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0708i {

    /* JADX INFO: renamed from: c */
    a f1394c;

    /* JADX INFO: renamed from: d */
    private Context f1395d;

    /* JADX INFO: renamed from: f */
    private WebView f1397f;

    /* JADX INFO: renamed from: a */
    Object f1392a = new Object();

    /* JADX INFO: renamed from: e */
    private AMapLocationClient f1396e = null;

    /* JADX INFO: renamed from: g */
    private String f1398g = "AMap.Geolocation.cbk";

    /* JADX INFO: renamed from: b */
    AMapLocationClientOption f1393b = null;

    /* JADX INFO: renamed from: h */
    private volatile boolean f1399h = false;

    public C0708i(Context context, WebView webView) {
        this.f1397f = null;
        this.f1394c = null;
        this.f1395d = context.getApplicationContext();
        this.f1397f = webView;
        this.f1394c = new a();
    }

    /* JADX INFO: renamed from: a */
    public final void m2352a() {
        if (this.f1397f == null || this.f1395d == null || this.f1399h) {
            return;
        }
        try {
            this.f1397f.getSettings().setJavaScriptEnabled(true);
            this.f1397f.addJavascriptInterface(this, "AMapAndroidLoc");
            if (!TextUtils.isEmpty(this.f1397f.getUrl())) {
                this.f1397f.reload();
            }
            if (this.f1396e == null) {
                AMapLocationClient aMapLocationClient = new AMapLocationClient(this.f1395d);
                this.f1396e = aMapLocationClient;
                aMapLocationClient.setLocationListener(this.f1394c);
            }
            this.f1399h = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m2353b() {
        synchronized (this.f1392a) {
            this.f1399h = false;
            AMapLocationClient aMapLocationClient = this.f1396e;
            if (aMapLocationClient != null) {
                aMapLocationClient.unRegisterLocationListener(this.f1394c);
                this.f1396e.stopLocation();
                this.f1396e.onDestroy();
                this.f1396e = null;
            }
            this.f1393b = null;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2347a(String str) {
        boolean z;
        if (this.f1393b == null) {
            this.f1393b = new AMapLocationClientOption();
        }
        int iOptInt = 5;
        long jOptLong = 30000;
        try {
            JSONObject jSONObject = new JSONObject(str);
            jOptLong = jSONObject.optLong("to", 30000L);
            z = jSONObject.optInt("useGPS", 1) == 1;
            try {
                z = jSONObject.optInt("watch", 0) == 1;
                try {
                    iOptInt = jSONObject.optInt("interval", 5);
                    String strOptString = jSONObject.optString(WXBridgeManager.METHOD_CALLBACK, null);
                    if (TextUtils.isEmpty(strOptString)) {
                        this.f1398g = "AMap.Geolocation.cbk";
                    } else {
                        this.f1398g = strOptString;
                    }
                } catch (Throwable unused) {
                    z = z;
                    z = z;
                }
            } catch (Throwable unused2) {
                z = z;
                boolean z2 = z;
                z = false;
                z = z2;
            }
        } catch (Throwable unused3) {
        }
        try {
            this.f1393b.setHttpTimeOut(jOptLong);
            if (z) {
                this.f1393b.setLocationMode(AMapLocationClientOption.AMapLocationMode.Hight_Accuracy);
            } else {
                this.f1393b.setLocationMode(AMapLocationClientOption.AMapLocationMode.Battery_Saving);
            }
            this.f1393b.setOnceLocation(!z);
            if (z) {
                this.f1393b.setInterval(iOptInt * 1000);
            }
        } catch (Throwable unused4) {
        }
    }

    @JavascriptInterface
    public final void getLocation(String str) {
        synchronized (this.f1392a) {
            if (this.f1399h) {
                m2347a(str);
                AMapLocationClient aMapLocationClient = this.f1396e;
                if (aMapLocationClient != null) {
                    aMapLocationClient.setLocationOption(this.f1393b);
                    this.f1396e.stopLocation();
                    this.f1396e.startLocation();
                }
            }
        }
    }

    @JavascriptInterface
    public final void stopLocation() {
        AMapLocationClient aMapLocationClient;
        if (this.f1399h && (aMapLocationClient = this.f1396e) != null) {
            aMapLocationClient.stopLocation();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m2350b(String str) {
        try {
            if (this.f1397f != null) {
                this.f1397f.evaluateJavascript(AbsoluteConst.PROTOCOL_JAVASCRIPT + this.f1398g + "('" + str + "')", new ValueCallback<String>() { // from class: com.amap.api.col.3sl.i.1
                    @Override // android.webkit.ValueCallback
                    public final /* bridge */ /* synthetic */ void onReceiveValue(String str2) {
                    }
                });
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "H5LocationClient", "callbackJs()");
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.i$2, reason: invalid class name */
    /* JADX INFO: compiled from: H5LocationClient.java */
    final class AnonymousClass2 implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f1401a;

        AnonymousClass2(String str) {
            this.f1401a = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            C0708i.this.f1397f.loadUrl(AbsoluteConst.PROTOCOL_JAVASCRIPT + C0708i.this.f1398g + "('" + this.f1401a + "')");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static String m2349b(AMapLocation aMapLocation) {
        JSONObject jSONObject = new JSONObject();
        try {
            if (aMapLocation == null) {
                jSONObject.put(MyLocationStyle.ERROR_CODE, -1);
                jSONObject.put(MyLocationStyle.ERROR_INFO, "unknownError");
            } else if (aMapLocation.getErrorCode() == 0) {
                jSONObject.put(MyLocationStyle.ERROR_CODE, 0);
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put(Constants.Name.f4645X, aMapLocation.getLongitude());
                jSONObject2.put(Constants.Name.f4646Y, aMapLocation.getLatitude());
                jSONObject2.put("precision", aMapLocation.getAccuracy());
                jSONObject2.put("type", aMapLocation.getLocationType());
                jSONObject2.put(DistrictSearchQuery.KEYWORDS_COUNTRY, aMapLocation.getCountry());
                jSONObject2.put(DistrictSearchQuery.KEYWORDS_PROVINCE, aMapLocation.getProvince());
                jSONObject2.put(DistrictSearchQuery.KEYWORDS_CITY, aMapLocation.getCity());
                jSONObject2.put("cityCode", aMapLocation.getCityCode());
                jSONObject2.put(DistrictSearchQuery.KEYWORDS_DISTRICT, aMapLocation.getDistrict());
                jSONObject2.put("adCode", aMapLocation.getAdCode());
                jSONObject2.put("street", aMapLocation.getStreet());
                jSONObject2.put("streetNum", aMapLocation.getStreetNum());
                jSONObject2.put("floor", aMapLocation.getFloor());
                jSONObject2.put("address", aMapLocation.getAddress());
                jSONObject.put("result", jSONObject2);
            } else {
                jSONObject.put(MyLocationStyle.ERROR_CODE, aMapLocation.getErrorCode());
                jSONObject.put(MyLocationStyle.ERROR_INFO, aMapLocation.getErrorInfo());
                jSONObject.put("locationDetail", aMapLocation.getLocationDetail());
            }
        } catch (Throwable unused) {
        }
        return jSONObject.toString();
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.i$a */
    /* JADX INFO: compiled from: H5LocationClient.java */
    class a implements AMapLocationListener {
        a() {
        }

        @Override // com.amap.api.location.AMapLocationListener
        public final void onLocationChanged(AMapLocation aMapLocation) {
            if (C0708i.this.f1399h) {
                C0708i.this.m2350b(C0708i.m2349b(aMapLocation));
            }
        }
    }
}
