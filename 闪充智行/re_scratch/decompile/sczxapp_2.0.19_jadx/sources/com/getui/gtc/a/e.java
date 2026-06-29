package com.getui.gtc.a;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.os.Bundle;
import android.text.TextUtils;
import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.util.CommonUtil;
import com.getui.gtc.e.c;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class e implements b {
    private String a;
    private boolean b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f479c = 43200000;

    private static String a() {
        StringBuilder sb = new StringBuilder("GTC-3.2.16.7,");
        try {
            Class<?> cls = Class.forName("com.igexin.sdk.PushManager");
            Method declaredMethod = cls.getDeclaredMethod("getInstance", null);
            declaredMethod.setAccessible(true);
            Object objInvoke = declaredMethod.invoke(null, null);
            Method declaredMethod2 = cls.getDeclaredMethod("getVersion", Context.class);
            declaredMethod2.setAccessible(true);
            sb.append("GT-".concat(String.valueOf((String) declaredMethod2.invoke(objInvoke, GtcProvider.context()))));
            sb.append(",");
        } catch (Throwable unused) {
        }
        try {
            Class<?> cls2 = Class.forName("com.getui.gis.sdk.GInsightManager");
            Method declaredMethod3 = cls2.getDeclaredMethod("getInstance", null);
            declaredMethod3.setAccessible(true);
            Object objInvoke2 = declaredMethod3.invoke(null, null);
            Method declaredMethod4 = cls2.getDeclaredMethod("version", null);
            declaredMethod4.setAccessible(true);
            sb.append((String) declaredMethod4.invoke(objInvoke2, null));
            sb.append(",");
        } catch (Throwable unused2) {
        }
        try {
            Class<?> cls3 = Class.forName("com.getui.gs.sdk.GsManager");
            Method declaredMethod5 = cls3.getDeclaredMethod("getInstance", null);
            declaredMethod5.setAccessible(true);
            Object objInvoke3 = declaredMethod5.invoke(null, null);
            Method declaredMethod6 = cls3.getDeclaredMethod("getVersion", null);
            declaredMethod6.setAccessible(true);
            sb.append((String) declaredMethod6.invoke(objInvoke3, null));
            sb.append(",");
        } catch (Throwable unused3) {
        }
        try {
            Class<?> cls4 = Class.forName("com.g.gysdk.GYManager");
            Method declaredMethod7 = cls4.getDeclaredMethod("getInstance", null);
            declaredMethod7.setAccessible(true);
            Object objInvoke4 = declaredMethod7.invoke(null, null);
            Method declaredMethod8 = cls4.getDeclaredMethod("getVersion", null);
            declaredMethod8.setAccessible(true);
            sb.append((String) declaredMethod8.invoke(objInvoke4, null));
            sb.append(",");
        } catch (Throwable unused4) {
        }
        try {
            Class<?> cls5 = Class.forName("com.getui.ctid.CTIDManager");
            Method declaredMethod9 = cls5.getDeclaredMethod("getInstance", null);
            declaredMethod9.setAccessible(true);
            Object objInvoke5 = declaredMethod9.invoke(null, null);
            Method declaredMethod10 = cls5.getDeclaredMethod("getVersion", null);
            declaredMethod10.setAccessible(true);
            sb.append((String) declaredMethod10.invoke(objInvoke5, null));
            sb.append(",");
        } catch (Throwable unused5) {
        }
        try {
            Method declaredMethod11 = Class.forName("com.getui.iop.IopManager").getDeclaredMethod("getVersion", null);
            declaredMethod11.setAccessible(true);
            sb.append((String) declaredMethod11.invoke(null, null));
            sb.append(",");
        } catch (Throwable unused6) {
        }
        try {
            Class<?> cls6 = Class.forName("com.sdk.plus.WusManager");
            Method declaredMethod12 = cls6.getDeclaredMethod("getInstance", null);
            declaredMethod12.setAccessible(true);
            Object objInvoke6 = declaredMethod12.invoke(null, null);
            Method declaredMethod13 = cls6.getDeclaredMethod("getVersion", null);
            declaredMethod13.setAccessible(true);
            sb.append((String) declaredMethod13.invoke(objInvoke6, null));
            sb.append(",");
        } catch (Throwable unused7) {
        }
        try {
            Class<?> cls7 = Class.forName("com.getui.oneid.OneIDManager");
            Method declaredMethod14 = cls7.getDeclaredMethod("getInstance", null);
            declaredMethod14.setAccessible(true);
            Object objInvoke7 = declaredMethod14.invoke(null, null);
            Method declaredMethod15 = cls7.getDeclaredMethod("getVersion", null);
            declaredMethod15.setAccessible(true);
            sb.append((String) declaredMethod15.invoke(objInvoke7, null));
            sb.append(",");
        } catch (Throwable unused8) {
        }
        String string = sb.toString();
        return string.endsWith(",") ? string.substring(0, string.length() - 1) : string;
    }

    private static void a(Bundle bundle, StringBuilder sb, String str) {
        String string = bundle.getString(str);
        if (TextUtils.isEmpty(string)) {
            return;
        }
        sb.append(str);
        sb.append(":");
        sb.append(string);
        sb.append(",");
    }

    private static String b() {
        try {
            StringBuilder sb = new StringBuilder();
            Bundle bundle = CommonUtil.getAppInfoForSelf(GtcProvider.context()).metaData;
            if (bundle == null) {
                return "";
            }
            a(bundle, sb, "GETUI_APPID");
            a(bundle, sb, "GETUI_APP_ID");
            a(bundle, sb, "PUSH_APPID");
            a(bundle, sb, "GI_APPID");
            a(bundle, sb, "GI_APP_ID");
            a(bundle, sb, "GS_APPID");
            a(bundle, sb, "GS_APP_ID");
            a(bundle, sb, "GY_APPID");
            a(bundle, sb, "GY_APP_ID");
            a(bundle, sb, "com.sdk.plus.appid");
            String string = sb.toString();
            return string.endsWith(",") ? string.substring(0, string.length() - 1) : string;
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c(th);
            return "";
        }
    }

    private static String c() {
        try {
            if (!d()) {
                return "0,-1";
            }
            return "1," + e();
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c(th);
            return "0,-1";
        }
    }

    private static boolean d() {
        String str;
        try {
            Class<?> cls = Class.forName("com.huawei.system.BuildEx");
            return "harmony".equals(cls.getMethod("getOsBrand", null).invoke(cls, null));
        } catch (ClassNotFoundException unused) {
            str = "occured ClassNotFoundException";
            com.getui.gtc.i.c.a.c(str);
            return false;
        } catch (NoSuchMethodException unused2) {
            str = "occured NoSuchMethodException";
            com.getui.gtc.i.c.a.c(str);
            return false;
        } catch (Exception unused3) {
            str = "occur other problem";
            com.getui.gtc.i.c.a.c(str);
            return false;
        }
    }

    private static String e() {
        try {
            Method method = null;
            for (Method method2 : Class.forName("android.os.SystemProperties").getMethods()) {
                if (method2.getName().equals("get")) {
                    method = method2;
                }
            }
            return method != null ? (String) method.invoke(null, com.alipay.sdk.m.d.a.b, "error") : "error";
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c(th);
            return "error";
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        String strValueOf = "";
        Map<String, String> mapA = com.getui.gtc.f.c.a(43200000L, (com.getui.gtc.f.e) null);
        if (mapA != null && mapA.size() > 0) {
            try {
                if (mapA.containsKey("sdk.gtc.type302.enable")) {
                    this.b = Boolean.parseBoolean(mapA.get("sdk.gtc.type302.enable"));
                }
            } catch (Exception e) {
                com.getui.gtc.i.c.a.b(e);
            }
            try {
                if (mapA.containsKey("sdk.gtc.type302.interval")) {
                    this.f479c = Long.parseLong(mapA.get("sdk.gtc.type302.interval")) * 1000;
                }
            } catch (Exception e2) {
                com.getui.gtc.i.c.a.b(e2);
            }
        }
        if (!this.b) {
            com.getui.gtc.i.c.a.b("type 302 is not enabled");
            return;
        }
        if (CommonUtil.isAppDebugEnable()) {
            com.getui.gtc.i.c.a.b("type 302 is debug, disallow");
            return;
        }
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.CHINA);
        String packageName = GtcProvider.context().getPackageName();
        try {
            PackageInfo packageInfoA = com.getui.gtc.i.d.a.a(packageName);
            str = packageInfoA.versionName;
            try {
                strValueOf = String.valueOf(packageInfoA.versionCode);
            } catch (Throwable th) {
                th = th;
                com.getui.gtc.i.c.a.b(th);
            }
        } catch (Throwable th2) {
            th = th2;
            str = "";
        }
        this.a = a.a(simpleDateFormat.format(new Date())) + "|" + a.a(com.getui.gtc.c.b.d) + "|" + a.a(com.getui.gtc.c.b.a) + "|" + a.a(packageName) + "|" + a.a(str) + "|" + a.a(strValueOf) + "|android|" + a.a(a()) + "|" + a.a(b()) + "|" + c();
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (jCurrentTimeMillis - c.a.a.a.k < this.f479c) {
                return;
            }
            com.getui.gtc.h.a.a(this.a, 302);
            com.getui.gtc.e.d dVar = c.a.a.a;
            if (dVar.a(15, jCurrentTimeMillis)) {
                dVar.k = jCurrentTimeMillis;
            }
        } catch (Exception e3) {
            com.getui.gtc.i.c.a.c("type 302 report error: " + e3.toString());
        }
    }
}
