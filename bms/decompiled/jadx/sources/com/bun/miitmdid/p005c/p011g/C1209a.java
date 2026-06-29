package com.bun.miitmdid.p005c.p011g;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import com.bun.miitmdid.p005c.p009e.InterfaceC1207a;
import com.zui.deviceidservice.IDeviceidInterface;

/* JADX INFO: renamed from: com.bun.miitmdid.c.g.a */
/* JADX INFO: loaded from: classes.dex */
public class C1209a {

    /* JADX INFO: renamed from: e */
    private static String f4512e = "OpenDeviceId library";

    /* JADX INFO: renamed from: f */
    private static boolean f4513f;

    /* JADX INFO: renamed from: a */
    private Context f4514a;

    /* JADX INFO: renamed from: b */
    private IDeviceidInterface f4515b;

    /* JADX INFO: renamed from: c */
    private ServiceConnection f4516c;

    /* JADX INFO: renamed from: d */
    private InterfaceC1207a f4517d;

    /* JADX INFO: renamed from: com.bun.miitmdid.c.g.a$a */
    class a implements ServiceConnection {
        a() {
        }

        @Override // android.content.ServiceConnection
        public native synchronized void onServiceConnected(ComponentName componentName, IBinder iBinder);

        @Override // android.content.ServiceConnection
        public native void onServiceDisconnected(ComponentName componentName);
    }

    public C1209a(Context context, InterfaceC1207a interfaceC1207a) {
        this.f4514a = null;
        if (context == null) {
            throw new NullPointerException("Context can not be null.");
        }
        this.f4514a = context;
        this.f4517d = interfaceC1207a;
        this.f4516c = new a();
        Intent intent = new Intent();
        intent.setClassName("com.zui.deviceidservice", "com.zui.deviceidservice.DeviceidService");
        if (this.f4514a.bindService(intent, this.f4516c, 1)) {
            m4848b("bindService Successful!");
            return;
        }
        m4848b("bindService Failed!");
        InterfaceC1207a interfaceC1207a2 = this.f4517d;
        if (interfaceC1207a2 != null) {
            interfaceC1207a2.mo4843b();
        }
    }

    /* JADX INFO: renamed from: a */
    static native /* synthetic */ InterfaceC1207a m4844a(C1209a c1209a);

    /* JADX INFO: renamed from: a */
    static native /* synthetic */ IDeviceidInterface m4845a(C1209a c1209a, IDeviceidInterface iDeviceidInterface);

    /* JADX INFO: renamed from: a */
    static native /* synthetic */ void m4846a(C1209a c1209a, String str);

    /* JADX INFO: renamed from: a */
    private native void m4847a(String str);

    /* JADX INFO: renamed from: b */
    private native void m4848b(String str);

    /* JADX INFO: renamed from: a */
    public native String m4849a();

    /* JADX INFO: renamed from: b */
    public native String m4850b();

    /* JADX INFO: renamed from: c */
    public native String m4851c();

    /* JADX INFO: renamed from: d */
    public native String m4852d();

    /* JADX INFO: renamed from: e */
    public native boolean m4853e();

    /* JADX INFO: renamed from: f */
    public native void m4854f();
}
