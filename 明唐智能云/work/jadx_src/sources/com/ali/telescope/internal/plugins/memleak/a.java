package com.ali.telescope.internal.plugins.memleak;

import com.ali.telescope.base.report.IReportErrorBean;
import com.ali.telescope.internal.report.ErrorConstants;
import com.ali.telescope.internal.report.ProtocolConstants;

/* JADX INFO: compiled from: MemoryLeakBean.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements IReportErrorBean {
    public String h;
    public String key;
    public long time;

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public String getErrorType() {
        return ErrorConstants.HA_MEM_LEAK;
    }

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public Throwable getThrowable() {
        return null;
    }

    public a(long j, String str, String str2) {
        this.key = "";
        this.time = j;
        this.key = str;
        this.h = "leak_class:" + str + " leak_trace:" + str2;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_MEMORY_LEAK;
    }

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public String getBody() {
        return this.h;
    }

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public String getKey() {
        return this.key;
    }
}
