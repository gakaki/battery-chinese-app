package com.meizu.flyme.openidsdk;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.database.Cursor;

/* JADX INFO: renamed from: com.meizu.flyme.openidsdk.b */
/* JADX INFO: loaded from: classes2.dex */
public class C1484b {

    /* JADX INFO: renamed from: g */
    public static volatile C1484b f4632g;

    /* JADX INFO: renamed from: h */
    public static boolean f4633h;

    /* JADX INFO: renamed from: e */
    public Boolean f4638e;

    /* JADX INFO: renamed from: f */
    public BroadcastReceiver f4639f;

    /* JADX INFO: renamed from: a */
    public OpenId f4634a = new OpenId("udid");

    /* JADX INFO: renamed from: b */
    public OpenId f4635b = new OpenId("oaid");

    /* JADX INFO: renamed from: d */
    public OpenId f4637d = new OpenId("vaid");

    /* JADX INFO: renamed from: c */
    public OpenId f4636c = new OpenId("aaid");

    /* JADX INFO: renamed from: a */
    public static native ValueData m5018a(Cursor cursor);

    /* JADX INFO: renamed from: a */
    public static final native C1484b m5019a();

    /* JADX INFO: renamed from: b */
    public static native void m5020b(String str);

    /* JADX INFO: renamed from: a */
    public native OpenId m5021a(String str);

    /* JADX INFO: renamed from: a */
    public final native String m5022a(Context context, OpenId openId);

    /* JADX INFO: renamed from: a */
    public final native synchronized void m5023a(Context context);

    /* JADX INFO: renamed from: a */
    public final native boolean m5024a(Context context, boolean z);
}
