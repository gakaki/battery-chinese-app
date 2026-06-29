package com.ali.telescope.base.report;

/* JADX INFO: loaded from: classes.dex */
public interface IReportErrorBean extends IReportBean {
    String getBody();

    String getErrorType();

    String getKey();

    Throwable getThrowable();
}
