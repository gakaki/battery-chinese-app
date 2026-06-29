package com.alibaba.sdk.android.httpdns.b;

import android.content.Context;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static f a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static com.alibaba.sdk.android.httpdns.c.a f198a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static boolean f199a = false;
    private static boolean n = true;

    public static List<e> a() {
        ArrayList arrayList = new ArrayList();
        if (!f199a) {
            return arrayList;
        }
        arrayList.addAll(a.a());
        return arrayList;
    }

    public static void a(Context context) {
        a(context, (com.alibaba.sdk.android.httpdns.c.a) null);
    }

    public static void a(Context context, com.alibaba.sdk.android.httpdns.c.a aVar) {
        a = new a(context);
        f198a = aVar;
        if (aVar == null) {
            f198a = com.alibaba.sdk.android.httpdns.c.a.a();
        }
    }

    public static void a(e eVar) {
        if (eVar == null) {
            return;
        }
        a.a(eVar);
    }

    public static void a(boolean z, boolean z2) {
        f199a = z;
        n = z2;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static boolean m98a() {
        return f199a;
    }

    public static void b(Context context) {
        if (context != null) {
            f198a.m103c(context);
        }
    }

    public static void b(e eVar) {
        if (eVar == null) {
            return;
        }
        a.b(eVar);
    }

    public static boolean g() {
        return n;
    }

    public static String i() {
        return f198a.i();
    }
}
