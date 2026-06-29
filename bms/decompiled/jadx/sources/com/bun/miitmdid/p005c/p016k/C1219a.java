package com.bun.miitmdid.p005c.p016k;

import android.content.Context;
import com.bun.lib.C1191a;
import java.lang.reflect.Method;

/* JADX INFO: renamed from: com.bun.miitmdid.c.k.a */
/* JADX INFO: loaded from: classes.dex */
public class C1219a {

    /* JADX INFO: renamed from: a */
    private static Object f4550a;

    /* JADX INFO: renamed from: b */
    private static Class<?> f4551b;

    /* JADX INFO: renamed from: c */
    private static Method f4552c;

    /* JADX INFO: renamed from: d */
    private static Method f4553d;

    /* JADX INFO: renamed from: e */
    private static Method f4554e;

    static {
        try {
            Class<?> cls = Class.forName("com.android.id.impl.IdProviderImpl");
            f4551b = cls;
            f4550a = cls.newInstance();
        } catch (Exception e) {
            C1191a.m4780a("IdentifierManager", "reflect exception!", e);
        }
        try {
            Class<?> cls2 = f4551b;
            if (cls2 != null) {
                f4552c = cls2.getMethod("getOAID", Context.class);
            }
        } catch (Exception e2) {
            C1191a.m4780a("IdentifierManager", "reflect exception!", e2);
        }
        try {
            Class<?> cls3 = f4551b;
            if (cls3 != null) {
                f4553d = cls3.getMethod("getVAID", Context.class);
            }
        } catch (Exception e3) {
            C1191a.m4780a("IdentifierManager", "reflect exception!", e3);
        }
        try {
            Class<?> cls4 = f4551b;
            if (cls4 != null) {
                f4554e = cls4.getMethod("getAAID", Context.class);
            }
        } catch (Exception e4) {
            C1191a.m4780a("IdentifierManager", "reflect exception!", e4);
        }
    }

    /* JADX INFO: renamed from: a */
    public static native String m4879a(Context context);

    /* JADX INFO: renamed from: a */
    private static native String m4880a(Context context, Method method);

    /* JADX INFO: renamed from: a */
    public static native boolean m4881a();

    /* JADX INFO: renamed from: b */
    public static native String m4882b(Context context);

    /* JADX INFO: renamed from: c */
    public static native String m4883c(Context context);
}
