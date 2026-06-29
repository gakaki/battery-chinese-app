package anet.channel.session;

import anet.channel.IAuth;
import anet.channel.util.ALog;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class i implements IAuth.AuthCallback {
    final /* synthetic */ TnetSpdySession a;

    i(TnetSpdySession tnetSpdySession) {
        this.a = tnetSpdySession;
    }

    @Override // anet.channel.IAuth.AuthCallback
    public void onAuthSuccess() {
        this.a.notifyStatus(4, null);
        this.a.z = System.currentTimeMillis();
        if (this.a.D != null) {
            this.a.D.start(this.a);
        }
        this.a.q.ret = 1;
        ALog.d("awcn.TnetSpdySession", "spdyOnStreamResponse", this.a.p, "authTime", Long.valueOf(this.a.q.authTime));
        if (this.a.A > 0) {
            this.a.q.authTime = System.currentTimeMillis() - this.a.A;
        }
    }

    @Override // anet.channel.IAuth.AuthCallback
    public void onAuthFail(int i, String str) {
        this.a.notifyStatus(5, null);
        if (this.a.q != null) {
            this.a.q.closeReason = "Accs_Auth_Fail:" + i;
            this.a.q.errorCode = (long) i;
        }
        this.a.close();
    }
}
