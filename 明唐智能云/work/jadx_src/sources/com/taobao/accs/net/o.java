package com.taobao.accs.net;

import anet.channel.session.TnetSpdySession;
import com.taobao.accs.AccsState;
import com.taobao.accs.common.Constants;
import com.taobao.accs.utl.UTMini;
import com.taobao.accs.utl.UtilityImpl;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class o implements Runnable {
    final /* synthetic */ int a;
    final /* synthetic */ int b;
    final /* synthetic */ byte[] c;
    final /* synthetic */ TnetSpdySession d;
    final /* synthetic */ j e;

    o(j jVar, int i, int i2, byte[] bArr, TnetSpdySession tnetSpdySession) {
        this.e = jVar;
        this.a = i;
        this.b = i2;
        this.c = bArr;
        this.d = tnetSpdySession;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.e.t.i("onDataReceive", "type", Integer.valueOf(this.a), Constants.KEY_DATA_ID, Integer.valueOf(this.b));
        AccsState.getInstance().a(this.e.m, AccsState.LAST_MSG_RECEIVE_TIME, Integer.valueOf(this.b));
        if (this.a != 200) {
            this.e.t.e("drop frame len:" + this.c.length + " frameType" + this.a);
            return;
        }
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            this.e.e.a(this.c, this.d.getHost());
            com.taobao.accs.ut.a.d dVarG = this.e.e.g();
            if (dVarG != null) {
                dVarG.c = String.valueOf(jCurrentTimeMillis);
                dVarG.g = this.e.c == 0 ? "service" : "inapp";
                dVarG.a();
            }
        } catch (Throwable th) {
            this.e.t.e("onDataReceive", th);
            UTMini.getInstance().commitEvent(66001, "DATA_RECEIVE", UtilityImpl.a(th));
        }
    }
}
