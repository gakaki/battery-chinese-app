package com.taobao.accs.net;

import com.taobao.accs.AccsErrorCode;
import com.taobao.accs.data.Message;
import com.taobao.accs.utl.ALog;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class c implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ long b;
    final /* synthetic */ boolean c;
    final /* synthetic */ b d;

    c(b bVar, String str, long j, boolean z) {
        this.d = bVar;
        this.a = str;
        this.b = j;
        this.c = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        Message messageA = this.d.e.a(this.a);
        if (messageA != null) {
            this.d.e.a(messageA, AccsErrorCode.REQ_TIME_OUT.copy().msg("发送超过" + this.b + "未收到回执").detail(AccsErrorCode.getAllDetails(null)).build());
            this.d.a(this.a, this.c, "receive data time out");
            ALog.e(this.d.d(), this.a + "-> receive data time out!", new Object[0]);
        }
    }
}
