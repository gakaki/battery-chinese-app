package com.bun.miitmdid.supplier.msa;

import android.content.ComponentName;
import android.content.Context;
import android.content.ServiceConnection;
import android.os.IBinder;
import com.bun.lib.InterfaceC1193c;
import com.bun.miitmdid.p005c.p009e.InterfaceC1207a;

/* JADX INFO: loaded from: classes.dex */
public class MsaClient {
    private static String TAG = "MSA Client library";
    private static String TARGET_PACKAGE = "com.mdid.msa";
    private InterfaceC1207a _BindService;
    private ServiceConnection mConnection;
    private Context mContext;
    private InterfaceC1193c mDeviceidInterface;

    /* JADX INFO: renamed from: com.bun.miitmdid.supplier.msa.MsaClient$a */
    class ServiceConnectionC1224a implements ServiceConnection {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ InterfaceC1207a f4558a;

        ServiceConnectionC1224a(InterfaceC1207a interfaceC1207a) {
            this.f4558a = interfaceC1207a;
        }

        @Override // android.content.ServiceConnection
        public native synchronized void onServiceConnected(ComponentName componentName, IBinder iBinder);

        @Override // android.content.ServiceConnection
        public native void onServiceDisconnected(ComponentName componentName);
    }

    public MsaClient(Context context, InterfaceC1207a interfaceC1207a) {
        if (context == null) {
            throw new NullPointerException("Context can not be null.");
        }
        this.mContext = context;
        this._BindService = interfaceC1207a;
        this.mConnection = new ServiceConnectionC1224a(interfaceC1207a);
    }

    public static native boolean CheckService(Context context);

    public static native void StartMsaKlService(Context context, String str);

    static native /* synthetic */ InterfaceC1193c access$000(MsaClient msaClient);

    static native /* synthetic */ InterfaceC1193c access$002(MsaClient msaClient, InterfaceC1193c interfaceC1193c);

    static native /* synthetic */ String access$100();

    public native void BindService(String str);

    public native String getAAID();

    public native String getOAID();

    public native String getUDID();

    public native String getVAID();

    public native boolean isSupported();

    public native void shutdown();
}
