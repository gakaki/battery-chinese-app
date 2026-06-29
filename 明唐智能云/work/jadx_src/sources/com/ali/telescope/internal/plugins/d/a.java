package com.ali.telescope.internal.plugins.d;

import com.ali.telescope.base.report.IReportRawByteBean;
import com.ali.telescope.internal.report.ProtocolConstants;

/* JADX INFO: compiled from: MemoryBean.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements IReportRawByteBean {
    public byte[] body = new byte[20];
    public long time;

    public a(long j, c cVar) {
        this.time = j;
        int iA = com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(cVar.a), 0) + 0;
        int iA2 = iA + com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(cVar.o), iA);
        int iA3 = iA2 + com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(cVar.nativePss), iA2);
        com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(cVar.dalvikPss), iA3);
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_MEMORY;
    }

    @Override // com.ali.telescope.base.report.IReportRawByteBean
    public byte[] getBody() {
        return this.body;
    }
}
