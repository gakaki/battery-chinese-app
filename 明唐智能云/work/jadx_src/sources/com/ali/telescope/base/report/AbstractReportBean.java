package com.ali.telescope.base.report;

/* JADX INFO: loaded from: classes.dex */
public class AbstractReportBean implements IReportRawByteBean {
    public byte[] body;
    public long time;
    public short type;

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return this.type;
    }

    @Override // com.ali.telescope.base.report.IReportRawByteBean
    public byte[] getBody() {
        return this.body;
    }
}
