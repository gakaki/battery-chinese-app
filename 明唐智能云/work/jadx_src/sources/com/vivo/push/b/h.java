package com.vivo.push.b;

import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;

/* JADX INFO: compiled from: MsgArriveCommand.java */
/* JADX INFO: loaded from: classes2.dex */
public final class h extends com.vivo.push.o {
    private String a;

    public h() {
        super(GLMapStaticValue.AM_PARAMETERNAME_MAPMODESTATE);
    }

    public h(String str) {
        this();
        this.a = str;
    }

    @Override // com.vivo.push.o
    protected final void c(com.vivo.push.a aVar) {
        aVar.a("MsgArriveCommand.MSG_TAG", this.a);
    }

    @Override // com.vivo.push.o
    protected final void d(com.vivo.push.a aVar) {
        this.a = aVar.a("MsgArriveCommand.MSG_TAG");
    }
}
