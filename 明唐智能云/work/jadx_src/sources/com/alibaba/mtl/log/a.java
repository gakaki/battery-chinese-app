package com.alibaba.mtl.log;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.alibaba.mtl.log.d.i;
import com.alibaba.mtl.log.d.l;
import com.alibaba.mtl.log.d.s;
import com.alibaba.mtl.log.sign.IRequestAuth;
import com.alibaba.mtl.log.upload.UploadEngine;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: UTDC.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    public static String B = null;
    public static IRequestAuth a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static boolean f155a = false;
    public static long b = -1;
    public static final AtomicInteger d;
    private static Context mContext = null;
    public static boolean o = false;
    public static boolean p = false;
    private static boolean q = false;
    public static boolean r = false;
    public static int s = 10000;

    /* JADX INFO: renamed from: s, reason: collision with other field name */
    public static boolean f156s;
    public static int t;

    public static String d() {
        return "";
    }

    public static String e() {
        return "";
    }

    static {
        q = 0 <= 10000;
        B = String.valueOf(System.currentTimeMillis());
        d = new AtomicInteger(0);
        r = true;
        a = null;
        f156s = true;
    }

    public static synchronized void a(Context context) {
        if (context == null) {
            i.a("UTDC", "UTDC init failed ,context:" + context);
            return;
        }
        if (!f155a) {
            f155a = true;
            mContext = context.getApplicationContext();
            UploadEngine.getInstance().start();
        }
    }

    public static void a(IRequestAuth iRequestAuth) {
        a = iRequestAuth;
        if (iRequestAuth != null) {
            com.alibaba.mtl.log.d.b.p(iRequestAuth.getAppkey());
        }
    }

    public static void setChannel(String str) {
        com.alibaba.mtl.log.d.b.o(str);
    }

    public static void k() {
        i.a("UTDC", "[onBackground]");
        o = true;
        com.alibaba.mtl.log.b.a.C();
    }

    public static void l() {
        i.a("UTDC", "[onForeground]");
        o = false;
        UploadEngine.getInstance().start();
    }

    public static void a(String str, String str2, String str3, String str4, String str5, Map<String, String> map) {
        if (mContext == null) {
            i.a("UTDC", "please call UTDC.init(context) before commit log,and this log will be discarded");
        } else if (a == null) {
            i.a("UTDC", "please call UTDC.setRequestAuthentication(auth) before commit log,and this log will be discarded");
        } else {
            b(str, str2, str3, str4, str5, map);
        }
    }

    private static void b(final String str, final String str2, final String str3, final String str4, final String str5, Map<String, String> map) {
        final HashMap map2 = new HashMap(map);
        s.a().b(new Runnable() { // from class: com.alibaba.mtl.log.a.1
            @Override // java.lang.Runnable
            public void run() {
                i.a("UTDC", "[commit] page:", str, "eventId:", str2, "arg1:", str3, "arg2:", str4, "arg3:", str5, "args:", map2);
                try {
                    com.alibaba.mtl.log.b.a.m(str2);
                    com.alibaba.mtl.log.c.c.a().a(new com.alibaba.mtl.log.model.a(str, str2, str3, str4, str5, map2));
                } catch (Throwable unused) {
                }
            }
        });
    }

    public static Context getContext() {
        return mContext;
    }

    public static IRequestAuth a() {
        IRequestAuth iRequestAuth = a;
        if (iRequestAuth == null || TextUtils.isEmpty(iRequestAuth.getAppkey())) {
            if (i.l()) {
                throw new RuntimeException("please Set <meta-data android:value=\"YOU KEY\" android:name=\"com.alibaba.apmplus.app_key\"></meta-data> in app AndroidManifest.xml ");
            }
            Log.w("UTDC", "please Set <meta-data android:value=\"YOU KEY\" android:name=\"com.alibaba.apmplus.app_key\"></meta-data> in app AndroidManifest.xml ");
        }
        return a;
    }

    public static String b() {
        try {
            return l.getNetworkState(getContext())[0];
        } catch (Exception unused) {
            return "Unknown";
        }
    }

    public static String c() {
        try {
            String[] networkState = l.getNetworkState(getContext());
            return networkState[0].equals("2G/3G") ? networkState[1] : "Unknown";
        } catch (Exception unused) {
            return "Unknown";
        }
    }

    public static void m() {
        UploadEngine.getInstance().start();
    }
}
