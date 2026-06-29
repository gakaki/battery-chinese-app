package com.bun.lib;

import android.content.Context;
import android.content.pm.PackageInfo;

/* JADX INFO: loaded from: classes.dex */
public class sysParamters {

    /* JADX INFO: renamed from: d */
    private static volatile sysParamters f4454d;

    /* JADX INFO: renamed from: a */
    private String f4455a;

    /* JADX INFO: renamed from: b */
    private String f4456b;

    /* JADX INFO: renamed from: c */
    private String f4457c;
    private String sdk_version = "10012";
    private String sdk_vname = "1.0.12";

    private sysParamters() {
    }

    /* JADX INFO: renamed from: a */
    private static native PackageInfo m4791a(Context context, String str);

    /* JADX INFO: renamed from: a */
    public static native String m4792a(Context context);

    /* JADX INFO: renamed from: a */
    public static native String m4793a(String str, String str2);

    /* JADX INFO: renamed from: e */
    public static native String m4794e();

    /* JADX INFO: renamed from: f */
    public static native sysParamters m4795f();

    /* JADX INFO: renamed from: g */
    public static native String m4796g();

    /* JADX INFO: renamed from: h */
    private static native String m4797h();

    /* JADX INFO: renamed from: a */
    public native String m4798a();

    /* JADX INFO: renamed from: b */
    public native String m4799b();

    /* JADX INFO: renamed from: c */
    public native String m4800c();

    /* JADX INFO: renamed from: d */
    public native String m4801d();
}
