package anet.channel.detect;

import anet.channel.Session;
import anet.channel.entity.EventCb;
import anet.channel.request.Request;
import anet.channel.session.TnetSpdySession;
import anet.channel.statist.HorseRaceStat;
import anet.channel.strategy.l;
import anet.channel.util.ALog;
import anet.channel.util.HttpUrl;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class h implements EventCb {
    final /* synthetic */ HorseRaceStat a;
    final /* synthetic */ long b;
    final /* synthetic */ String c;
    final /* synthetic */ l.e d;
    final /* synthetic */ TnetSpdySession e;
    final /* synthetic */ d f;

    h(d dVar, HorseRaceStat horseRaceStat, long j, String str, l.e eVar, TnetSpdySession tnetSpdySession) {
        this.f = dVar;
        this.a = horseRaceStat;
        this.b = j;
        this.c = str;
        this.d = eVar;
        this.e = tnetSpdySession;
    }

    @Override // anet.channel.entity.EventCb
    public void onEvent(Session session, int i, anet.channel.entity.b bVar) {
        if (this.a.connTime != 0) {
            return;
        }
        this.a.connTime = System.currentTimeMillis() - this.b;
        if (i == 1) {
            ALog.i("anet.HorseRaceDetector", "tnetSpdySession connect success", this.c, new Object[0]);
            this.a.connRet = 1;
            HttpUrl httpUrl = HttpUrl.parse(session.getHost() + this.d.c);
            if (httpUrl == null) {
                return;
            }
            this.e.request(new Request.Builder().setUrl(httpUrl).setReadTimeout(this.d.b.d).setRedirectEnable(false).setSeq(this.c).build(), new i(this));
            return;
        }
        this.a.connErrorCode = bVar.b;
        synchronized (this.a) {
            this.a.notify();
        }
    }
}
