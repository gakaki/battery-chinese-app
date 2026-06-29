package com.amap.api.col.p0003l;

import android.content.Context;

/* JADX INFO: compiled from: OfflineLocEntity.java */
/* JADX INFO: loaded from: classes.dex */
public final class ij {
    private Context a;
    private fu b;
    private String c;

    public ij(Context context, fu fuVar, String str) {
        this.a = context.getApplicationContext();
        this.b = fuVar;
        this.c = str;
    }

    final byte[] a() {
        return fv.a(a(this.a, this.b, this.c));
    }

    private static String a(Context context, fu fuVar, String str) {
        StringBuilder sb = new StringBuilder();
        try {
            sb.append("\"sdkversion\":\"");
            sb.append(fuVar.c());
            sb.append("\",\"product\":\"");
            sb.append(fuVar.a());
            sb.append("\",\"nt\":\"");
            sb.append(fm.c(context));
            sb.append("\",\"details\":");
            sb.append(str);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return sb.toString();
    }
}
