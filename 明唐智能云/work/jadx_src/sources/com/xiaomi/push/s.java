package com.xiaomi.push;

import android.content.SharedPreferences;

/* JADX INFO: loaded from: classes2.dex */
class s implements Runnable {
    final /* synthetic */ r a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f1290a;
    final /* synthetic */ String b;
    final /* synthetic */ String c;

    s(r rVar, String str, String str2, String str3) {
        this.a = rVar;
        this.f1290a = str;
        this.b = str2;
        this.c = str3;
    }

    @Override // java.lang.Runnable
    public void run() {
        SharedPreferences.Editor editorEdit = this.a.f1287a.getSharedPreferences(this.f1290a, 4).edit();
        editorEdit.putString(this.b, this.c);
        editorEdit.commit();
    }
}
