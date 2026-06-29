package com.heytap.openid.sdk;

import android.content.Context;
import android.content.ServiceConnection;
import com.heytap.openid.InterfaceC1471a;

/* JADX INFO: renamed from: com.heytap.openid.sdk.c */
/* JADX INFO: loaded from: classes2.dex */
public class C1474c {

    /* JADX INFO: renamed from: a */
    public InterfaceC1471a f4616a = null;

    /* JADX INFO: renamed from: b */
    public String f4617b = null;

    /* JADX INFO: renamed from: c */
    public String f4618c = null;

    /* JADX INFO: renamed from: d */
    public final Object f4619d = new Object();

    /* JADX INFO: renamed from: e */
    public ServiceConnection f4620e = new ServiceConnectionC1473b(this);

    /* JADX INFO: renamed from: com.heytap.openid.sdk.c$a */
    private static class a {

        /* JADX INFO: renamed from: a */
        public static final C1474c f4621a = new C1474c(null);
    }

    public /* synthetic */ C1474c(ServiceConnectionC1473b serviceConnectionC1473b) {
    }

    /* JADX INFO: renamed from: a */
    public native synchronized String m5003a(Context context, String str);

    /* JADX INFO: renamed from: a */
    public native boolean m5004a(Context context);

    /* JADX INFO: renamed from: b */
    public final native String m5005b(Context context, String str);
}
