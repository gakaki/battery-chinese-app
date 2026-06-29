package com.ali.telescope.internal.plugins.f;

import com.ali.telescope.base.report.IReportErrorBean;
import com.ali.telescope.internal.report.ErrorConstants;
import com.ali.telescope.internal.report.ProtocolConstants;

/* JADX INFO: compiled from: ResourceLeakReportBean.java */
/* JADX INFO: loaded from: classes.dex */
public class b implements IReportErrorBean {
    public Throwable a;
    public long time;

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public String getBody() {
        return null;
    }

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public String getErrorType() {
        return ErrorConstants.HA_RESOURCE_LEAK;
    }

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public String getKey() {
        return null;
    }

    public b(long j, Throwable th) {
        this.time = j;
        this.a = th;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_RESOURCE_LEAK;
    }

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public Throwable getThrowable() {
        return this.a;
    }
}
