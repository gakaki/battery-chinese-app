package com.alibaba.sdk.android.logger.b;

import com.alibaba.sdk.android.logger.LogLevel;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static final LogLevel a = LogLevel.WARN;
    private boolean b = true;
    private LogLevel c = a;

    public void a(LogLevel logLevel) {
        this.c = logLevel;
    }

    public void a(boolean z) {
        this.b = z;
    }

    public boolean b(LogLevel logLevel) {
        return this.b && logLevel.ordinal() >= this.c.ordinal();
    }
}
