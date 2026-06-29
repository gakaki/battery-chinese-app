package com.taobao.accs.net;

import com.taobao.accs.AccsErrorCode;
import com.taobao.accs.AccsState;
import com.taobao.accs.data.Message;
import com.taobao.accs.utl.AppMonitorAdapter;
import com.taobao.accs.utl.BaseMonitor;
import java.util.Iterator;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class p implements Runnable {
    final /* synthetic */ int a;
    final /* synthetic */ String b;
    final /* synthetic */ int c;
    final /* synthetic */ boolean d;
    final /* synthetic */ j e;

    p(j jVar, int i, String str, int i2, boolean z) {
        this.e = jVar;
        this.a = i;
        this.b = str;
        this.c = i2;
        this.d = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        Message.a next;
        Message messageB;
        AccsState.getInstance().b(this.e.m, AccsState.RECENT_ERRORS, "oe " + this.a + " " + this.b);
        int i = this.c;
        if (i > 0) {
            Message.a aVar = new Message.a(i, "");
            Iterator<Message.a> it = this.e.e.f().iterator();
            while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it.next();
                    if (next.equals(aVar)) {
                        break;
                    }
                }
            }
            if (next != null && (messageB = this.e.e.b(next.b())) != null) {
                if (this.d) {
                    if (!this.e.a(messageB, 2000)) {
                        this.e.e.a(messageB, AccsErrorCode.convertNetworkSdkError(this.a, this.b).detail(AccsErrorCode.getAllDetails(null)).build());
                    }
                    if (messageB.e() != null) {
                        AppMonitorAdapter.commitCount("accs", BaseMonitor.COUNT_POINT_RESEND, "total_tnet", 0.0d);
                    }
                } else {
                    this.e.e.a(messageB, AccsErrorCode.convertNetworkSdkError(this.a, this.b).detail(AccsErrorCode.getAllDetails(null)).build());
                }
            }
        }
        int i2 = this.c;
        if (i2 >= 0 || !this.d) {
            return;
        }
        this.e.b(i2);
    }
}
