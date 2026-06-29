package com.alipay.sdk.app;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.IBinder;
import com.alipay.sdk.app.debug.AlipayDebugOptions;
import com.alipay.sdk.m.w.b;
import com.alipay.sdk.m.y.f;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class AlipayApi {
    public static final String a = "com.eg.android.AlipayGphone";
    public static final String b = "com.eg.android.AlipayGphone.CashierSDKRegister";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f265c = "appId";
    public static ServiceConnection d = null;
    public static boolean e = false;
    public static WeakReference<Context> f;
    public static AlipayDebugOptions g;

    public class a implements ServiceConnection {
        @Override // android.content.ServiceConnection
        public void onBindingDied(ComponentName componentName) {
            AlipayApi.e = false;
            AlipayApi.d = null;
            f.d(com.alipay.sdk.m.n.a.B, "AlipayApi registerApp onBindingDied");
        }

        @Override // android.content.ServiceConnection
        public void onNullBinding(ComponentName componentName) {
            AlipayApi.e = true;
            f.d(com.alipay.sdk.m.n.a.B, "AlipayApi registerApp onNullBinding");
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            f.d(com.alipay.sdk.m.n.a.B, "AlipayApi registerApp onServiceConnected");
            AlipayApi.e = true;
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            AlipayApi.e = false;
            AlipayApi.d = null;
            f.d(com.alipay.sdk.m.n.a.B, "AlipayApi registerApp onServiceDisconnected");
        }
    }

    public static void registerApp(Context context, String str) {
        if (context == null) {
            return;
        }
        b.c().a(context);
        boolean zC = com.alipay.sdk.m.o.b.i().c(null);
        StringBuilder sb = new StringBuilder("AlipayApi registerApp appId: ");
        sb.append(str);
        sb.append(" isSupportRegisterApp:");
        sb.append(!zC);
        sb.append(" registerAppServiceConnectSuccess:");
        sb.append(e);
        f.d(com.alipay.sdk.m.n.a.B, sb.toString());
        if (zC) {
            return;
        }
        boolean zD = com.alipay.sdk.m.o.b.i().d(null);
        f.d(com.alipay.sdk.m.n.a.B, "AlipayApi registerApp isFetchConfigWhenRegisterApp: " + zD);
        if (zD) {
            PayTask.fetchSdkConfig(context);
        }
        if (e) {
            return;
        }
        Intent intent = new Intent();
        intent.setPackage("com.eg.android.AlipayGphone");
        intent.setAction(b);
        Bundle bundle = new Bundle();
        bundle.putString(f265c, str);
        intent.putExtras(bundle);
        a aVar = new a();
        d = aVar;
        f.d(com.alipay.sdk.m.n.a.B, "AlipayApi registerApp bindServiceResult:" + context.bindService(intent, aVar, 1));
        f = new WeakReference<>(context);
    }

    public static void setAlipayDebugOptions(AlipayDebugOptions alipayDebugOptions) {
        g = alipayDebugOptions;
    }
}
