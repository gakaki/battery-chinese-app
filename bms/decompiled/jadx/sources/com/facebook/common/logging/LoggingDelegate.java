package com.facebook.common.logging;

/* JADX INFO: loaded from: classes.dex */
public interface LoggingDelegate {
    /* JADX INFO: renamed from: d */
    void mo4975d(String tag, String msg);

    /* JADX INFO: renamed from: d */
    void mo4976d(String tag, String msg, Throwable tr);

    /* JADX INFO: renamed from: e */
    void mo4977e(String tag, String msg);

    /* JADX INFO: renamed from: e */
    void mo4978e(String tag, String msg, Throwable tr);

    int getMinimumLoggingLevel();

    /* JADX INFO: renamed from: i */
    void mo4979i(String tag, String msg);

    /* JADX INFO: renamed from: i */
    void mo4980i(String tag, String msg, Throwable tr);

    boolean isLoggable(int level);

    void log(int priority, String tag, String msg);

    void setMinimumLoggingLevel(int level);

    /* JADX INFO: renamed from: v */
    void mo4981v(String tag, String msg);

    /* JADX INFO: renamed from: v */
    void mo4982v(String tag, String msg, Throwable tr);

    /* JADX INFO: renamed from: w */
    void mo4983w(String tag, String msg);

    /* JADX INFO: renamed from: w */
    void mo4984w(String tag, String msg, Throwable tr);

    void wtf(String tag, String msg);

    void wtf(String tag, String msg, Throwable tr);
}
