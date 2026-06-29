package com.aliyun.ams.emas.push;

import android.app.Notification;
import android.content.Context;
import android.os.Handler;
import java.util.Map;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
final class c implements Runnable {
    final /* synthetic */ IAgooPushConfig a;
    final /* synthetic */ Context b;
    final /* synthetic */ Map c;
    final /* synthetic */ Handler d;
    final /* synthetic */ g e;

    c(IAgooPushConfig iAgooPushConfig, Context context, Map map, Handler handler, g gVar) {
        this.a = iAgooPushConfig;
        this.b = context;
        this.c = map;
        this.d = handler;
        this.e = gVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        Notification notificationCustomNotificationUI = this.a.customNotificationUI(this.b, this.c);
        Handler handler = this.d;
        if (handler != null) {
            handler.post(new d(this, notificationCustomNotificationUI));
        } else {
            this.e.a(notificationCustomNotificationUI);
        }
    }
}
