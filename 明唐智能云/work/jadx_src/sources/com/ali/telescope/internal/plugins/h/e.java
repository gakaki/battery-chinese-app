package com.ali.telescope.internal.plugins.h;

import com.ali.telescope.base.report.IReportRawByteBean;
import com.ali.telescope.internal.report.ProtocolConstants;

/* JADX INFO: compiled from: StartUpEndBean.java */
/* JADX INFO: loaded from: classes.dex */
public class e implements IReportRawByteBean {
    static long N;
    public static long O;
    public static long P;
    public static long Q;
    public static long R;
    public static boolean U;
    public static byte a;
    private long S;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public com.ali.telescope.internal.plugins.c.c f86a;
    public com.ali.telescope.internal.plugins.d.c b;

    public e(long j) {
        this.S = j;
        com.ali.telescope.internal.plugins.d.c cVarA = com.ali.telescope.internal.plugins.d.d.a();
        if (cVarA != null) {
            this.b = cVarA;
        } else {
            com.ali.telescope.internal.plugins.d.c cVar = new com.ali.telescope.internal.plugins.d.c();
            this.b = cVar;
            cVar.a = j;
            this.b.dalvikPss = -1;
            this.b.nativePss = -1;
            this.b.o = -1;
        }
        com.ali.telescope.internal.plugins.c.c cVarB = com.ali.telescope.util.a.a.b();
        if (cVarB != null) {
            this.f86a = cVarB;
            return;
        }
        com.ali.telescope.internal.plugins.c.c cVar2 = new com.ali.telescope.internal.plugins.c.c();
        this.f86a = cVar2;
        cVar2.a = j;
        this.f86a.f24a = (short) -1;
        this.f86a.b = (short) -1;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.S;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_APP_START_UP_END;
    }

    @Override // com.ali.telescope.base.report.IReportRawByteBean
    public byte[] getBody() {
        return com.ali.telescope.util.b.a(com.ali.telescope.util.b.a(Q + R), new byte[]{a}, com.ali.telescope.util.b.a(O), com.ali.telescope.util.b.a(Q), com.ali.telescope.util.b.a(this.b.o), com.ali.telescope.util.b.a(this.b.nativePss), com.ali.telescope.util.b.a(this.b.dalvikPss), com.ali.telescope.util.b.a(this.f86a.f24a), com.ali.telescope.util.b.a(this.f86a.b));
    }
}
