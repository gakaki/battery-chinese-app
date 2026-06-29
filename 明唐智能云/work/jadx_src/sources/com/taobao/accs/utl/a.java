package com.taobao.accs.utl;

import anet.channel.util.ALog;
import com.alibaba.sdk.android.logger.ILogger;
import com.alibaba.sdk.android.logger.LogLevel;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
final class a implements ILogger {
    final /* synthetic */ ALog.ILog a;

    a(ALog.ILog iLog) {
        this.a = iLog;
    }

    @Override // com.alibaba.sdk.android.logger.ILogger
    public void print(LogLevel logLevel, String str, String str2) {
        try {
            int i = b.a[logLevel.ordinal()];
            if (i == 1) {
                this.a.d(str, str2);
            } else if (i == 2) {
                this.a.i(str, str2);
            } else if (i == 3) {
                this.a.w(str, str2);
            } else if (i == 4) {
                this.a.e(str, str2);
            }
        } catch (Throwable unused) {
        }
    }
}
