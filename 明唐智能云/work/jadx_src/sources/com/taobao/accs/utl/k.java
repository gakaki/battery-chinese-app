package com.taobao.accs.utl;

import anet.channel.util.ALog;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
public class k implements ALog.ILog {
    private ALog.ILog a;
    private a b;

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX INFO: compiled from: Taobao */
    public interface a {
        void a(String str);
    }

    @Override // anet.channel.util.ALog.ILog
    public boolean isPrintLog(int i) {
        return true;
    }

    @Override // anet.channel.util.ALog.ILog
    public boolean isValid() {
        return true;
    }

    @Override // anet.channel.util.ALog.ILog
    public void setLogLevel(int i) {
    }

    public k(ALog.ILog iLog, a aVar) {
        this.a = iLog;
        this.b = aVar;
    }

    @Override // anet.channel.util.ALog.ILog
    public void d(String str, String str2) {
        this.a.d(str, str2);
        this.b.a(str2);
    }

    @Override // anet.channel.util.ALog.ILog
    public void i(String str, String str2) {
        this.a.i(str, str2);
        this.b.a(str2);
    }

    @Override // anet.channel.util.ALog.ILog
    public void w(String str, String str2) {
        this.a.w(str, str2);
        this.b.a(str2);
    }

    @Override // anet.channel.util.ALog.ILog
    public void w(String str, String str2, Throwable th) {
        this.a.w(str, str2, th);
        this.b.a(str2 + " " + th.getMessage());
    }

    @Override // anet.channel.util.ALog.ILog
    public void e(String str, String str2) {
        this.a.e(str, str2);
        this.b.a(str2);
    }

    @Override // anet.channel.util.ALog.ILog
    public void e(String str, String str2, Throwable th) {
        this.a.e(str, str2, th);
        this.b.a(str2 + " " + th.getMessage());
    }
}
