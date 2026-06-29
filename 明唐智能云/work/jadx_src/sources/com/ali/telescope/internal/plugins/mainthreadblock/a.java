package com.ali.telescope.internal.plugins.mainthreadblock;

import com.ali.telescope.base.report.IReportErrorBean;
import com.ali.telescope.internal.report.ErrorConstants;
import com.ali.telescope.internal.report.ProtocolConstants;

/* JADX INFO: compiled from: MainThreadBlockReportBean2.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements IReportErrorBean {
    private String h;
    private String key;
    private Throwable throwable = null;
    private long time;

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public String getErrorType() {
        return ErrorConstants.HA_MAIN_THREAD_BLOCK;
    }

    public a(long j, String str, String str2) {
        this.time = j;
        this.h = str;
        this.key = str2;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_MAINTHREAD_BLOCK;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public String getBody() {
        return this.h;
    }

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public String getKey() {
        return this.key;
    }

    @Override // com.ali.telescope.base.report.IReportErrorBean
    public Throwable getThrowable() {
        return this.throwable;
    }

    public void a(Throwable th) {
        this.throwable = th;
    }
}
