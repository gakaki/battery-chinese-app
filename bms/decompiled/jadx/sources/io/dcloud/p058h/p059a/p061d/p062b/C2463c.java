package io.dcloud.p058h.p059a.p061d.p062b;

import android.content.Context;
import java.lang.reflect.Method;

/* JADX INFO: renamed from: io.dcloud.h.a.d.b.c */
/* JADX INFO: loaded from: classes.dex */
public class C2463c {

    /* JADX INFO: renamed from: a */
    private static volatile C2463c f6296a;

    private C2463c() {
    }

    /* JADX INFO: renamed from: a */
    public static C2463c m6454a() {
        if (f6296a == null) {
            synchronized (C2463c.class) {
                if (f6296a == null) {
                    f6296a = new C2463c();
                }
            }
        }
        return f6296a;
    }

    /* JADX INFO: renamed from: a */
    public String m6455a(Context context) {
        try {
            if (!context.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData.containsKey("com.google.android.gms.ads.APPLICATION_ID")) {
                return "";
            }
            Method declaredMethod = Class.forName("com.google.android.gms.ads.identifier.AdvertisingIdClient").getDeclaredMethod("getAdvertisingIdInfo", Context.class);
            declaredMethod.setAccessible(true);
            Object objInvoke = declaredMethod.invoke(null, context);
            Method declaredMethod2 = objInvoke.getClass().getDeclaredMethod("getId", new Class[0]);
            declaredMethod2.setAccessible(true);
            return (String) declaredMethod2.invoke(objInvoke, new Object[0]);
        } catch (Throwable unused) {
            return "";
        }
    }
}
