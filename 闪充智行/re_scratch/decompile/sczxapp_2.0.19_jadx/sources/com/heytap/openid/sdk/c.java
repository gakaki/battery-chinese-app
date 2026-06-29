package com.heytap.openid.sdk;

import android.content.Context;
import android.content.ServiceConnection;

/* JADX INFO: loaded from: classes2.dex */
public class c {
    public com.heytap.openid.a a = null;
    public String b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f534c = null;
    public final Object d = new Object();
    public ServiceConnection e = new b(this);

    private static class a {
        public static final c a = new c(null);
    }

    public /* synthetic */ c(b bVar) {
    }

    public native synchronized String a(Context context, String str);

    public native boolean a(Context context);

    public final native String b(Context context, String str);
}
