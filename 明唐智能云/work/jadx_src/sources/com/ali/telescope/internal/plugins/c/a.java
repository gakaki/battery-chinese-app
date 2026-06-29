package com.ali.telescope.internal.plugins.c;

import com.ali.telescope.base.report.IReportRawByteBean;
import com.ali.telescope.internal.report.ProtocolConstants;

/* JADX INFO: compiled from: CpuBean.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements IReportRawByteBean {
    public byte[] body = new byte[12];
    public long time;

    public a(long j, c cVar) {
        this.time = j;
        int iA = com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(cVar.a), 0) + 0;
        int iA2 = iA + com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(cVar.f24a), iA);
        com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(cVar.b), iA2);
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_CPU;
    }

    @Override // com.ali.telescope.base.report.IReportRawByteBean
    public byte[] getBody() {
        return this.body;
    }
}
