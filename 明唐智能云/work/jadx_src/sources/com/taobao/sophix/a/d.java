package com.taobao.sophix.a;

import com.taobao.accs.common.Constants;
import com.taobao.sophix.SophixManager;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class d {
    private String a = SophixManager.VERSION;
    private boolean b;
    private boolean c;
    private boolean d;
    private boolean e;

    public d() {
    }

    public d(boolean z, boolean z2, boolean z3, boolean z4) {
        this.b = z;
        this.c = z2;
        this.d = z3;
        this.e = z4;
    }

    public String toString() {
        return "version:" + this.a + "\u0000hot:" + this.e + "\u0000dex:" + this.b + "\u0000" + Constants.SEND_TYPE_RES + ":" + this.c + "\u0000so:" + this.d;
    }
}
