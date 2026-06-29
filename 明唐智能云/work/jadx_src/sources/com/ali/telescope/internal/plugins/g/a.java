package com.ali.telescope.internal.plugins.g;

import com.ali.telescope.base.report.IReportRawByteBean;
import com.ali.telescope.internal.report.ProtocolConstants;

/* JADX INFO: compiled from: SmoothBean.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements IReportRawByteBean {
    public int ab;
    public int ac;
    public int ad;
    public int ae;
    public int af;
    public int ag;
    public String e;
    public String f;
    public long time;

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_FPS;
    }

    @Override // com.ali.telescope.base.report.IReportRawByteBean
    public byte[] getBody() {
        if (this.e == null) {
            this.e = "";
        }
        if (this.f == null) {
            this.f = "";
        }
        return com.ali.telescope.util.b.a(com.ali.telescope.util.b.a((short) this.ab), com.ali.telescope.util.b.a(this.e.length()), this.e.getBytes(), com.ali.telescope.util.b.a(this.f.length()), this.f.getBytes(), com.ali.telescope.util.b.a((short) this.ac), com.ali.telescope.util.b.a((short) this.ad), com.ali.telescope.util.b.a((int) ((short) this.ae)), com.ali.telescope.util.b.a((short) this.af), com.ali.telescope.util.b.a((int) ((short) this.ag)));
    }
}
