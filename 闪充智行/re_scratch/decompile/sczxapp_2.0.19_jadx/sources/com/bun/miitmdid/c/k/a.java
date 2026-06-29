package com.bun.miitmdid.c.k;

import android.content.Context;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private static Object a;
    private static Class<?> b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static Method f364c;
    private static Method d;
    private static Method e;

    static {
        try {
            Class<?> cls = Class.forName("com.android.id.impl.IdProviderImpl");
            b = cls;
            a = cls.newInstance();
        } catch (Exception e2) {
            com.bun.lib.a.a(com.alipay.sdk.m.n0.b.a, "reflect exception!", e2);
        }
        try {
            Class<?> cls2 = b;
            if (cls2 != null) {
                f364c = cls2.getMethod("getOAID", Context.class);
            }
        } catch (Exception e3) {
            com.bun.lib.a.a(com.alipay.sdk.m.n0.b.a, "reflect exception!", e3);
        }
        try {
            Class<?> cls3 = b;
            if (cls3 != null) {
                d = cls3.getMethod("getVAID", Context.class);
            }
        } catch (Exception e4) {
            com.bun.lib.a.a(com.alipay.sdk.m.n0.b.a, "reflect exception!", e4);
        }
        try {
            Class<?> cls4 = b;
            if (cls4 != null) {
                e = cls4.getMethod("getAAID", Context.class);
            }
        } catch (Exception e5) {
            com.bun.lib.a.a(com.alipay.sdk.m.n0.b.a, "reflect exception!", e5);
        }
    }

    public static native String a(Context context);

    private static native String a(Context context, Method method);

    public static native boolean a();

    public static native String b(Context context);

    public static native String c(Context context);
}
