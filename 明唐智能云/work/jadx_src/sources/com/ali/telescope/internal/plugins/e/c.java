package com.ali.telescope.internal.plugins.e;

import com.ali.telescope.base.report.IReportRawByteBean;
import com.ali.telescope.internal.report.ProtocolConstants;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: PageLoadBean.java */
/* JADX INFO: loaded from: classes.dex */
public class c implements IReportRawByteBean {
    public byte[] body;
    public long time;

    public c(long j, List<g> list) {
        this.time = j;
        int size = list.size();
        if (size > 0) {
            try {
                Iterator<g> it = list.iterator();
                int length = 0;
                while (it.hasNext()) {
                    length = length + 4 + it.next().e.getBytes().length + 4 + 4 + 8;
                }
                byte[] bArr = new byte[16 + length];
                this.body = bArr;
                int iA = com.ali.telescope.util.b.a(bArr, com.ali.telescope.util.b.a(this.time), 0) + 0;
                int iA2 = iA + com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(length), iA);
                int iA3 = iA2 + com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(size), iA2);
                for (g gVar : list) {
                    iA3 += com.ali.telescope.util.b.a(this.body, com.ali.telescope.util.b.a(com.ali.telescope.util.b.a(gVar.e.getBytes().length), gVar.e.getBytes(), com.ali.telescope.util.b.a(gVar.R), com.ali.telescope.util.b.a(gVar.S), com.ali.telescope.util.b.a(gVar.w)), iA3);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_ACTIVITY_OPEN_PREF;
    }

    @Override // com.ali.telescope.base.report.IReportRawByteBean
    public byte[] getBody() {
        return this.body;
    }
}
