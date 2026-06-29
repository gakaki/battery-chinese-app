package com.ali.telescope.internal.plugins.e;

import android.content.Context;
import com.ali.telescope.base.report.IReportRawByteBean;
import com.ali.telescope.internal.report.ProtocolConstants;

/* JADX INFO: compiled from: PageOpenBean.java */
/* JADX INFO: loaded from: classes.dex */
public class h implements IReportRawByteBean {
    public com.ali.telescope.internal.plugins.c.c a;
    public com.ali.telescope.internal.plugins.d.c b;
    public String f;
    public String i;
    private long startTime;

    public h(Context context, long j, String str, String str2) {
        this.startTime = j;
        this.i = str == null ? "" : str;
        this.f = str2 == null ? "" : str2;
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
            this.a = cVarB;
            return;
        }
        com.ali.telescope.internal.plugins.c.c cVar2 = new com.ali.telescope.internal.plugins.c.c();
        this.a = cVar2;
        cVar2.a = j;
        this.a.f24a = (short) -1;
        this.a.b = (short) -1;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.startTime;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_ACTIVITY_PAGE_OPEN;
    }

    @Override // com.ali.telescope.base.report.IReportRawByteBean
    public byte[] getBody() {
        return com.ali.telescope.util.b.a(com.ali.telescope.util.b.a(this.i.getBytes().length), this.i.getBytes(), com.ali.telescope.util.b.a(this.f.getBytes().length), this.f.getBytes(), com.ali.telescope.util.b.a(this.b.o), com.ali.telescope.util.b.a(this.b.nativePss), com.ali.telescope.util.b.a(this.b.dalvikPss), com.ali.telescope.util.b.a(this.a.f24a), com.ali.telescope.util.b.a(this.a.b));
    }
}
