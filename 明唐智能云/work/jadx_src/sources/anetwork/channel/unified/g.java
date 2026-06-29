package anetwork.channel.unified;

import anet.channel.Session;
import anet.channel.SessionCenter;
import anet.channel.statist.RequestStatistic;
import anet.channel.util.HttpUrl;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class g implements Runnable {
    final /* synthetic */ SessionCenter a;
    final /* synthetic */ HttpUrl b;
    final /* synthetic */ RequestStatistic c;
    final /* synthetic */ HttpUrl d;
    final /* synthetic */ boolean e;
    final /* synthetic */ e f;

    g(e eVar, SessionCenter sessionCenter, HttpUrl httpUrl, RequestStatistic requestStatistic, HttpUrl httpUrl2, boolean z) {
        this.f = eVar;
        this.a = sessionCenter;
        this.b = httpUrl;
        this.c = requestStatistic;
        this.d = httpUrl2;
        this.e = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        Session session = this.a.get(this.b, anet.channel.entity.c.a, 3000L);
        this.c.connWaitTime = System.currentTimeMillis() - jCurrentTimeMillis;
        this.c.spdyRequestSend = session != null;
        Session sessionA = this.f.a(session, this.a, this.d, this.e);
        e eVar = this.f;
        eVar.a(sessionA, eVar.a.a.a());
    }
}
