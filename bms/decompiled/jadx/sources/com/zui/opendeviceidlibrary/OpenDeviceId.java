package com.zui.opendeviceidlibrary;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import com.zui.deviceidservice.IDeviceidInterface;

/* JADX INFO: loaded from: classes2.dex */
public class OpenDeviceId {

    /* JADX INFO: renamed from: c */
    private static String f4669c = "OpenDeviceId library";

    /* JADX INFO: renamed from: d */
    private static boolean f4670d;

    /* JADX INFO: renamed from: a */
    private IDeviceidInterface f4671a;

    /* JADX INFO: renamed from: b */
    private CallBack f4672b;

    /* JADX INFO: renamed from: com.zui.opendeviceidlibrary.OpenDeviceId$1 */
    class ServiceConnectionC17781 implements ServiceConnection {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ OpenDeviceId f4673a;

        @Override // android.content.ServiceConnection
        public native synchronized void onServiceConnected(ComponentName componentName, IBinder iBinder);

        @Override // android.content.ServiceConnection
        public native void onServiceDisconnected(ComponentName componentName);
    }

    public interface CallBack {
        /* JADX INFO: renamed from: a */
        void m5060a(OpenDeviceId openDeviceId);
    }

    /* JADX INFO: renamed from: a */
    static native /* synthetic */ IDeviceidInterface m5056a(OpenDeviceId openDeviceId, IDeviceidInterface iDeviceidInterface);

    /* JADX INFO: renamed from: a */
    static native /* synthetic */ CallBack m5057a(OpenDeviceId openDeviceId);

    /* JADX INFO: renamed from: a */
    static native /* synthetic */ void m5058a(OpenDeviceId openDeviceId, String str);

    /* JADX INFO: renamed from: a */
    private native void m5059a(String str);
}
