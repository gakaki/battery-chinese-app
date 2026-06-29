package com.alibaba.sdk.android.logger.b;

import com.alibaba.sdk.android.logger.ILogger;
import com.alibaba.sdk.android.logger.ILoggerWithControl;
import com.alibaba.sdk.android.logger.LogLevel;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class e implements ILogger {
    private static final ILogger a = new d();
    private ILogger b = a;
    private ArrayList<ILogger> c = new ArrayList<>();
    private b d;

    public e(b bVar) {
        this.d = bVar;
    }

    private boolean a(ILogger iLogger, LogLevel logLevel) {
        if (iLogger == null || !(iLogger instanceof ILoggerWithControl)) {
            return this.d.b(logLevel);
        }
        try {
            if (((ILoggerWithControl) iLogger).isEnabled()) {
                return ((ILoggerWithControl) iLogger).isPrint(logLevel);
            }
            return false;
        } catch (Throwable unused) {
            return false;
        }
    }

    public void a(ILogger iLogger) {
        if (iLogger == null) {
            iLogger = a;
        }
        this.b = iLogger;
    }

    public boolean a(LogLevel logLevel) {
        if (a(this.b, logLevel)) {
            return true;
        }
        try {
            Iterator<ILogger> it = this.c.iterator();
            while (it.hasNext()) {
                if (a(it.next(), logLevel)) {
                    return true;
                }
            }
            return false;
        } catch (Throwable unused) {
            return false;
        }
    }

    public void b(ILogger iLogger) {
        if (iLogger != null) {
            this.c.add(iLogger);
        }
    }

    public void c(ILogger iLogger) {
        if (iLogger != null) {
            this.c.remove(iLogger);
        }
    }

    @Override // com.alibaba.sdk.android.logger.ILogger
    public void print(LogLevel logLevel, String str, String str2) {
        if (a(this.b, logLevel)) {
            try {
                this.b.print(logLevel, str, str2);
            } catch (Throwable unused) {
            }
        }
        try {
            for (ILogger iLogger : this.c) {
                if (a(iLogger, logLevel)) {
                    try {
                        iLogger.print(logLevel, str, str2);
                    } catch (Throwable unused2) {
                    }
                }
            }
        } catch (Throwable unused3) {
        }
    }
}
