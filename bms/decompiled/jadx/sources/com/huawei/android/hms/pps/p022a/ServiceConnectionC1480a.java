package com.huawei.android.hms.pps.p022a;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import java.util.concurrent.LinkedBlockingQueue;

/* JADX INFO: renamed from: com.huawei.android.hms.pps.a.a */
/* JADX INFO: loaded from: classes2.dex */
public final class ServiceConnectionC1480a implements ServiceConnection {

    /* JADX INFO: renamed from: a */
    public boolean f4622a = false;

    /* JADX INFO: renamed from: b */
    public final LinkedBlockingQueue<IBinder> f4623b = new LinkedBlockingQueue<>(1);

    @Override // android.content.ServiceConnection
    public final native void onServiceConnected(ComponentName componentName, IBinder iBinder);

    @Override // android.content.ServiceConnection
    public final native void onServiceDisconnected(ComponentName componentName);
}
