package com.heytap.openid.sdk;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;

/* JADX INFO: renamed from: com.heytap.openid.sdk.b */
/* JADX INFO: loaded from: classes2.dex */
public class ServiceConnectionC1473b implements ServiceConnection {

    /* JADX INFO: renamed from: a */
    public final /* synthetic */ C1474c f4615a;

    public ServiceConnectionC1473b(C1474c c1474c) {
        this.f4615a = c1474c;
    }

    @Override // android.content.ServiceConnection
    public native void onServiceConnected(ComponentName componentName, IBinder iBinder);

    @Override // android.content.ServiceConnection
    public native void onServiceDisconnected(ComponentName componentName);
}
