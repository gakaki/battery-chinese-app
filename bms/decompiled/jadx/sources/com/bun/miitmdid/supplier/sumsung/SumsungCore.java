package com.bun.miitmdid.supplier.sumsung;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import com.bun.lib.C1191a;
import com.bun.miitmdid.p005c.p009e.InterfaceC1207a;
import com.samsung.android.deviceidservice.IDeviceIdService;

/* JADX INFO: loaded from: classes.dex */
public class SumsungCore {
    private static boolean DBG = false;
    private static String SAMSUNGTAG = "Samsung_DeviceIdService";
    private static String TAG = "SumsungCore library";
    private InterfaceC1207a mCallerCallBack;
    private ServiceConnection mConnection;
    private Context mContext;
    private IDeviceIdService mDeviceidInterface;

    /* JADX INFO: renamed from: com.bun.miitmdid.supplier.sumsung.SumsungCore$a */
    class ServiceConnectionC1227a implements ServiceConnection {
        ServiceConnectionC1227a() {
        }

        @Override // android.content.ServiceConnection
        public native synchronized void onServiceConnected(ComponentName componentName, IBinder iBinder);

        @Override // android.content.ServiceConnection
        public native void onServiceDisconnected(ComponentName componentName);
    }

    public SumsungCore(Context context, InterfaceC1207a interfaceC1207a) {
        this.mContext = null;
        this.mCallerCallBack = null;
        if (context == null) {
            throw new NullPointerException("Context can not be null.");
        }
        this.mContext = context;
        this.mCallerCallBack = interfaceC1207a;
        this.mConnection = new ServiceConnectionC1227a();
        Intent intent = new Intent();
        intent.setClassName("com.samsung.android.deviceidservice", "com.samsung.android.deviceidservice.DeviceIdService");
        if (this.mContext.bindService(intent, this.mConnection, 1)) {
            C1191a.m4784b(TAG, "bindService Successful!");
            return;
        }
        this.mContext.unbindService(this.mConnection);
        C1191a.m4784b(TAG, "bindService Failed!");
        InterfaceC1207a interfaceC1207a2 = this.mCallerCallBack;
        if (interfaceC1207a2 != null) {
            interfaceC1207a2.mo4843b();
        }
    }

    static native /* synthetic */ IDeviceIdService access$002(SumsungCore sumsungCore, IDeviceIdService iDeviceIdService);

    static native /* synthetic */ InterfaceC1207a access$100(SumsungCore sumsungCore);

    static native /* synthetic */ String access$200();

    public native String getAAID();

    public native String getOAID();

    public native String getUDID();

    public native String getVAID();

    public native boolean isSupported();

    public native void shutdown();
}
