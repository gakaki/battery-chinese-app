package com.amap.api.col.s;

import android.content.Context;

/* JADX INFO: compiled from: OfflineLocEntity.java */
/* JADX INFO: loaded from: classes.dex */
public final class ed {
    private Context a;
    private ch b;
    private String c;

    final byte[] a() {
        return ci.a(a(this.a, this.b, this.c));
    }

    private static String a(Context context, ch chVar, String str) {
        StringBuilder sb = new StringBuilder();
        try {
            sb.append("\"sdkversion\":\"");
            sb.append(chVar.d());
            sb.append("\",\"product\":\"");
            sb.append(chVar.b());
            sb.append("\",\"nt\":\"");
            sb.append(ca.c(context));
            sb.append("\",\"details\":");
            sb.append(str);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return sb.toString();
    }
}
