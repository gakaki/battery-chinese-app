package com.ali.telescope.internal.plugins.b;

import com.ali.telescope.base.report.IReportBean;
import com.ali.telescope.internal.report.ProtocolConstants;

/* JADX INFO: compiled from: AppEventBean.java */
/* JADX INFO: loaded from: classes.dex */
public class b implements IReportBean {
    public long time;
    public short type;

    public b(int i, long j) {
        if (i == 1) {
            this.type = ProtocolConstants.EVENT_APP_BACKGROUND;
        } else if (i == 2) {
            this.type = ProtocolConstants.EVENT_APP_FOREGROUND;
        }
        this.time = j;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return this.type;
    }
}
