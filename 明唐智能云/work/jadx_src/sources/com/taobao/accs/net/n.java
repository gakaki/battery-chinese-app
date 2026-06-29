package com.taobao.accs.net;

import com.taobao.accs.AccsErrorCode;
import com.taobao.accs.data.Message;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class n implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ long b;
    final /* synthetic */ boolean c;
    final /* synthetic */ j d;

    n(j jVar, String str, long j, boolean z) {
        this.d = jVar;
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
            this.d.t.e(this.a + "-> receive data time out!");
        }
    }
}
