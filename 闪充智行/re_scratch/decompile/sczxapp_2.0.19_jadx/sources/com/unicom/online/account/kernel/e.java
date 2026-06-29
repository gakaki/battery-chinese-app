package com.unicom.online.account.kernel;

import com.taobao.weex.el.parse.Operators;

/* JADX INFO: loaded from: classes2.dex */
public final class e {
    public static d i;
    public int a;
    public int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f562c;
    public String d;
    public String e;
    public int f;
    public f g;
    public String h;

    public static d a() {
        if (i == null) {
            i = new d();
        }
        return i;
    }

    public final String toString() {
        return "{result=" + this.a + ", type=" + this.b + ", ret_code='" + this.f562c + "', apikey='" + this.d + "', seq='" + this.e + "', setTime=" + this.f + ", err_info=" + this.g + ", sdk_v='" + this.h + "', access_process=" + i + Operators.BLOCK_END;
    }
}
