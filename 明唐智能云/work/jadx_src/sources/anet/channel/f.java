package anet.channel;

import anet.channel.SessionRequest;
import anet.channel.entity.EventCb;
import anet.channel.util.ALog;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class f implements EventCb {
    final /* synthetic */ SessionRequest.IConnCb a;
    final /* synthetic */ long b;
    final /* synthetic */ SessionRequest c;

    f(SessionRequest sessionRequest, SessionRequest.IConnCb iConnCb, long j) {
        this.c = sessionRequest;
        this.a = iConnCb;
        this.b = j;
    }

    @Override // anet.channel.entity.EventCb
    public void onEvent(Session session, int i, anet.channel.entity.b bVar) {
        if (session == null) {
            return;
        }
        int i2 = bVar == null ? 0 : bVar.b;
        String str = bVar == null ? "" : bVar.c;
        if (i == 2) {
            ALog.d("awcn.SessionRequest", null, session != null ? session.p : null, "Session", session, "EventType", Integer.valueOf(i), "Event", bVar);
            this.c.a(session, i2, str);
            if (this.c.b.c(this.c, session)) {
                this.a.onDisConnect(session, this.b, i);
                return;
            } else {
                this.a.onFailed(session, this.b, i, i2);
                return;
            }
        }
        if (i == 256) {
            ALog.d("awcn.SessionRequest", null, session != null ? session.p : null, "Session", session, "EventType", Integer.valueOf(i), "Event", bVar);
            this.a.onFailed(session, this.b, i, i2);
        } else {
            if (i != 512) {
                return;
            }
            ALog.d("awcn.SessionRequest", null, session != null ? session.p : null, "Session", session, "EventType", Integer.valueOf(i), "Event", bVar);
            this.c.a(session, 0, (String) null);
            this.a.onSuccess(session, this.b);
        }
    }
}
