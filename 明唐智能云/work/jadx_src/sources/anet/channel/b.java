package anet.channel;

import anet.channel.entity.EventCb;
import anet.channel.util.ALog;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class b implements Runnable {
    final /* synthetic */ int a;
    final /* synthetic */ anet.channel.entity.b b;
    final /* synthetic */ Session c;

    b(Session session, int i, anet.channel.entity.b bVar) {
        this.c = session;
        this.a = i;
        this.b = bVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            if (this.c.b != null) {
                for (EventCb eventCb : this.c.b.keySet()) {
                    if (eventCb != null && (this.c.b.get(eventCb).intValue() & this.a) != 0) {
                        try {
                            eventCb.onEvent(this.c, this.a, this.b);
                        } catch (Exception e) {
                            ALog.e("awcn.Session", e.toString(), this.c.p, new Object[0]);
                        }
                    }
                }
            }
        } catch (Exception e2) {
            ALog.e("awcn.Session", "handleCallbacks", this.c.p, e2, new Object[0]);
        }
    }
}
