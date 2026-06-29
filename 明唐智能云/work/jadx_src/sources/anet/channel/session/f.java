package anet.channel.session;

import anet.channel.RequestCb;
import anet.channel.request.Request;
import anet.channel.statist.RequestStatistic;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class f implements Runnable {
    final /* synthetic */ Request a;
    final /* synthetic */ RequestCb b;
    final /* synthetic */ RequestStatistic c;
    final /* synthetic */ d d;

    f(d dVar, Request request, RequestCb requestCb, RequestStatistic requestStatistic) {
        this.d = dVar;
        this.a = request;
        this.b = requestCb;
        this.c = requestStatistic;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.a.a.sendBeforeTime = System.currentTimeMillis() - this.a.a.reqStart;
        b.a(this.a, new g(this));
    }
}
