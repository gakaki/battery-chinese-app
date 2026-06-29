package anetwork.channel.unified;

import anet.channel.RequestCb;
import anet.channel.bytes.ByteArray;
import anet.channel.statist.RequestStatistic;
import anet.channel.util.ALog;
import anet.channel.util.HttpHelper;
import anetwork.channel.aidl.DefaultFinishEvent;
import anetwork.channel.cookie.CookieManager;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class c implements RequestCb {
    final /* synthetic */ b a;

    c(b bVar) {
        this.a = bVar;
    }

    @Override // anet.channel.RequestCb
    public void onResponseCode(int i, Map<String, List<String>> map) {
        if (this.a.c.d.get()) {
            return;
        }
        this.a.c.a();
        CookieManager.setCookie(this.a.c.a.g(), map);
        this.a.d = HttpHelper.parseContentLength(map);
        if (this.a.c.b != null) {
            this.a.c.b.onResponseCode(i, map);
        }
    }

    @Override // anet.channel.RequestCb
    public void onDataReceive(ByteArray byteArray, boolean z) {
        if (this.a.c.d.get()) {
            return;
        }
        b.b(this.a);
        if (this.a.c.b != null) {
            this.a.c.b.onDataReceiveSize(this.a.e, this.a.d, byteArray);
        }
    }

    @Override // anet.channel.RequestCb
    public void onFinish(int i, String str, RequestStatistic requestStatistic) {
        if (this.a.c.d.getAndSet(true)) {
            return;
        }
        if (ALog.isPrintLog(2)) {
            ALog.i("anet.DegradeTask", "[onFinish]", this.a.c.c, "code", Integer.valueOf(i), "msg", str);
        }
        this.a.c.a();
        requestStatistic.isDone.set(true);
        if (this.a.c.b != null) {
            this.a.c.b.onFinish(new DefaultFinishEvent(i, str, this.a.f));
        }
    }
}
