package com.amap.api.col.p1093sl;

import android.content.Context;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lj */
/* JADX INFO: compiled from: OfflineLocEntity.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0799lj {

    /* JADX INFO: renamed from: a */
    private Context f2211a;

    /* JADX INFO: renamed from: b */
    private C0728it f2212b;

    /* JADX INFO: renamed from: c */
    private String f2213c;

    public C0799lj(Context context, C0728it c0728it, String str) {
        this.f2211a = context.getApplicationContext();
        this.f2212b = c0728it;
        this.f2213c = str;
    }

    /* JADX INFO: renamed from: a */
    final byte[] m3191a() {
        return C0729iu.m2664a(m3190a(this.f2211a, this.f2212b, this.f2213c));
    }

    /* JADX INFO: renamed from: a */
    private static String m3190a(Context context, C0728it c0728it, String str) {
        StringBuilder sb = new StringBuilder();
        try {
            sb.append("\"sdkversion\":\"");
            sb.append(c0728it.m2636c());
            sb.append("\",\"product\":\"");
            sb.append(c0728it.m2633a());
            sb.append("\",\"nt\":\"");
            sb.append(C0720il.m2517c(context));
            sb.append("\",\"details\":");
            sb.append(str);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return sb.toString();
    }
}
