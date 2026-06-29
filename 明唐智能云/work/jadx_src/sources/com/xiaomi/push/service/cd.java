package com.xiaomi.push.service;

import android.app.Notification;
import android.content.Context;
import com.xiaomi.push.al;

/* JADX INFO: loaded from: classes2.dex */
final class cd extends al.a {
    final /* synthetic */ int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ Notification f1427a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ Context f1428a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f1429a;
    final /* synthetic */ String b;

    cd(int i, String str, Context context, String str2, Notification notification) {
        this.a = i;
        this.f1429a = str;
        this.f1428a = context;
        this.b = str2;
        this.f1427a = notification;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return cc.b(this.a, this.f1429a);
    }

    @Override // java.lang.Runnable
    public void run() {
        cc.c(this.f1428a, this.b, this.a, this.f1429a, this.f1427a);
    }
}
