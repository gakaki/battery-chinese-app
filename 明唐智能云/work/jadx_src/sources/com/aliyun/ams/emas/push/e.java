package com.aliyun.ams.emas.push;

import android.app.Notification;
import android.content.Context;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
final class e implements g {
    final /* synthetic */ com.aliyun.ams.emas.push.notification.c a;
    final /* synthetic */ com.aliyun.ams.emas.push.notification.f b;
    final /* synthetic */ Context c;
    final /* synthetic */ IAgooPushCallback d;

    e(com.aliyun.ams.emas.push.notification.c cVar, com.aliyun.ams.emas.push.notification.f fVar, Context context, IAgooPushCallback iAgooPushCallback) {
        this.a = cVar;
        this.b = fVar;
        this.c = context;
        this.d = iAgooPushCallback;
    }

    @Override // com.aliyun.ams.emas.push.g
    public void a(Notification notification) {
        h.imortantLogger.d("push created notification" + this.a.b());
        this.b.a(this.c, notification, this.a);
        h.imortantLogger.d("push onNotificationShow " + this.a.b());
        this.d.onNotificationShow(this.c, this.a.b(), this.a.c(), this.a.e());
    }
}
