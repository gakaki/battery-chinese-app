package com.aliyun.ams.emas.push;

import android.content.Intent;
import android.os.Handler;
import android.os.Message;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class a extends Handler {
    final /* synthetic */ AgooMessageIntentService a;

    a(AgooMessageIntentService agooMessageIntentService) {
        this.a = agooMessageIntentService;
    }

    @Override // android.os.Handler
    public void handleMessage(Message message) {
        Intent intent;
        if (message == null || (intent = (Intent) message.getData().getParcelable("intent")) == null) {
            return;
        }
        this.a.onStartCommand(intent, 0, 0);
    }
}
