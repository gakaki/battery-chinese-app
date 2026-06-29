package com.vivo.push.b;

import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;

/* JADX INFO: compiled from: PushModeCommand.java */
/* JADX INFO: loaded from: classes2.dex */
public final class w extends com.vivo.push.o {
    private int a;

    @Override // com.vivo.push.o
    public final boolean c() {
        return true;
    }

    @Override // com.vivo.push.o
    public final String toString() {
        return "PushModeCommand";
    }

    public w() {
        super(GLMapStaticValue.MAP_PARAMETERNAME_SATELLITE);
        this.a = 0;
    }

    public final int d() {
        return this.a;
    }

    @Override // com.vivo.push.o
    protected final void c(com.vivo.push.a aVar) {
        aVar.a("com.bbk.push.ikey.MODE_TYPE", this.a);
    }

    @Override // com.vivo.push.o
    protected final void d(com.vivo.push.a aVar) {
        this.a = aVar.b("com.bbk.push.ikey.MODE_TYPE", 0);
    }
}
