package com.alipay.sdk.m.j0;

import com.taobao.weex.performance.WXInstanceApm;

/* JADX INFO: loaded from: classes.dex */
public class c extends a {
    public static final int l = 1;
    public static final int m = 2;
    public static final int n = 3;
    public static final String o = "APPKEY_ERROR";
    public static final String p = "SUCCESS";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f295c;
    public String d;
    public String e;
    public String f;
    public String g;
    public String h;
    public String i;
    public String j;
    public String k = "";

    public String a() {
        String str = this.f;
        return str == null ? WXInstanceApm.VALUE_ERROR_CODE_DEFAULT : str;
    }

    public boolean b() {
        return "1".equals(this.e);
    }

    public int c() {
        return this.a ? com.alipay.sdk.m.c0.a.a(this.f295c) ? 2 : 1 : o.equals(this.b) ? 3 : 2;
    }
}
