package com.amap.api.location;

import android.app.Notification;
import android.content.Context;
import android.content.Intent;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import android.webkit.WebView;
import com.amap.api.col.p1093sl.C0573d;
import com.amap.api.col.p1093sl.C0720il;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.C0726ir;
import com.amap.api.col.p1093sl.C0784kv;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1081d;
import com.autonavi.aps.amapapi.utils.C1085h;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class AMapLocationClient {

    /* JADX INFO: renamed from: a */
    Context f2890a;

    /* JADX INFO: renamed from: b */
    C0573d f2891b;

    public String getVersion() {
        return "6.4.5";
    }

    public AMapLocationClient(Context context) throws Exception {
        m3795a(context);
        try {
            if (context == null) {
                throw new IllegalArgumentException("Context参数不能为null");
            }
            Context applicationContext = context.getApplicationContext();
            this.f2890a = applicationContext;
            C1081d.m4626a(applicationContext);
            this.f2891b = new C0573d(context, null, null);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "ne1");
        }
    }

    public AMapLocationClient(Context context, Intent intent) throws Exception {
        m3795a(context);
        try {
            if (context == null) {
                throw new IllegalArgumentException("Context参数不能为null");
            }
            this.f2890a = context.getApplicationContext();
            this.f2891b = new C0573d(this.f2890a, intent, null);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "ne2");
        }
    }

    public AMapLocationClient(Looper looper, Context context) throws Exception {
        m3795a(context);
        try {
            if (context == null) {
                throw new IllegalArgumentException("Context参数不能为null");
            }
            this.f2890a = context.getApplicationContext();
            this.f2891b = new C0573d(this.f2890a, null, looper);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "ne3");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m3795a(Context context) throws Exception {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C1079b.m4616c());
        if (c0726irM2596a.f1681a == C0725iq.c.SuccessCode) {
            return;
        }
        Log.e("AMapLocationClient", c0726irM2596a.f1682b);
        throw new Exception(c0726irM2596a.f1682b);
    }

    public void setLocationOption(AMapLocationClientOption aMapLocationClientOption) {
        try {
            if (aMapLocationClientOption == null) {
                throw new IllegalArgumentException("LocationManagerOption参数不能为null");
            }
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1376a(aMapLocationClientOption);
            }
            if (aMapLocationClientOption.f2907b) {
                aMapLocationClientOption.f2907b = false;
                JSONObject jSONObject = new JSONObject();
                if (!TextUtils.isEmpty(aMapLocationClientOption.f2908c)) {
                    jSONObject.put("amap_loc_scenes_type", aMapLocationClientOption.f2908c);
                }
                C1085h.m4673a(this.f2890a, "O019", jSONObject);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "sLocnO");
        }
    }

    public void setLocationListener(AMapLocationListener aMapLocationListener) {
        try {
            if (aMapLocationListener == null) {
                throw new IllegalArgumentException("listener参数不能为null");
            }
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1377a(aMapLocationListener);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "sLocL");
        }
    }

    public void startLocation() {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1380b();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "stl");
        }
    }

    public void stopLocation() {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1382c();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "stl");
        }
    }

    public AMapLocation getLastKnownLocation() {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                return c0573d.m1384e();
            }
            return null;
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "gLastL");
            return null;
        }
    }

    public void startAssistantLocation(WebView webView) {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1375a(webView);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "sttAssL1");
        }
    }

    public void stopAssistantLocation() {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1385f();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "stAssL");
        }
    }

    public static void updatePrivacyShow(Context context, boolean z, boolean z2) {
        C0725iq.m2605a(context, z, z2, C1079b.m4616c());
    }

    public static void updatePrivacyAgree(Context context, boolean z) {
        C0725iq.m2604a(context, z, C1079b.m4616c());
    }

    public static void setApiKey(String str) {
        try {
            AMapLocationClientOption.f2892a = str;
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "sKey");
        }
    }

    public boolean isStarted() {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                return c0573d.m1379a();
            }
            return false;
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "isS");
            return false;
        }
    }

    public void unRegisterLocationListener(AMapLocationListener aMapLocationListener) {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1381b(aMapLocationListener);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "unRL");
        }
    }

    public void onDestroy() {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1383d();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "onDy");
        }
    }

    public void enableBackgroundLocation(int i, Notification notification) {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1374a(i, notification);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "eBackL");
        }
    }

    public void disableBackgroundLocation(boolean z) {
        try {
            C0573d c0573d = this.f2891b;
            if (c0573d != null) {
                c0573d.m1378a(z);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMClt", "dBackL");
        }
    }

    public static String getDeviceId(Context context) {
        return C0720il.m2545q(context);
    }

    public static void setHost(String str) {
        if (TextUtils.isEmpty(str)) {
            C0784kv.f2030a = -1;
            C0784kv.f2031b = "";
        } else {
            C0784kv.f2030a = 1;
            C0784kv.f2031b = str;
        }
    }
}
