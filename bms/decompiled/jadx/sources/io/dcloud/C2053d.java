package io.dcloud;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;

/* JADX INFO: renamed from: io.dcloud.d */
/* JADX INFO: loaded from: classes2.dex */
class C2053d extends BroadcastReceiver {

    /* JADX INFO: renamed from: a */
    io.dcloud.feature.internal.reflect.BroadcastReceiver f5270a;

    /* JADX INFO: renamed from: b */
    IntentFilter f5271b;

    C2053d(io.dcloud.feature.internal.reflect.BroadcastReceiver broadcastReceiver, IntentFilter intentFilter) {
        this.f5270a = broadcastReceiver;
        this.f5271b = intentFilter;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        IntentFilter intentFilter;
        if (this.f5270a == null || (intentFilter = this.f5271b) == null || !intentFilter.hasAction(intent.getAction())) {
            return;
        }
        this.f5270a.onReceive(context, intent);
    }
}
