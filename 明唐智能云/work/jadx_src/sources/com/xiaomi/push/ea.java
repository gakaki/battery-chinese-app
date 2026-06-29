package com.xiaomi.push;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
final class ea implements Runnable {
    final /* synthetic */ int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ Context f760a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f761a;
    final /* synthetic */ String b;

    ea(Context context, String str, int i, String str2) {
        this.f760a = context;
        this.f761a = str;
        this.a = i;
        this.b = str2;
    }

    @Override // java.lang.Runnable
    public void run() {
        dz.c(this.f760a, this.f761a, this.a, this.b);
    }
}
