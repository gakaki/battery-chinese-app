package com.xiaomi.push.service;

import com.xiaomi.push.al;

/* JADX INFO: loaded from: classes2.dex */
final class am extends al.a {
    final /* synthetic */ int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ ax f1358a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f1359a;

    am(String str, ax axVar, int i) {
        this.f1359a = str;
        this.f1358a = axVar;
        this.a = i;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return this.f1359a;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.f1358a.a(this.a);
    }
}
