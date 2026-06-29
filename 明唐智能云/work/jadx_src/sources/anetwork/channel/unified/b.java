package anetwork.channel.unified;

import android.text.TextUtils;
import anet.channel.request.Cancelable;
import anet.channel.request.Request;
import anet.channel.util.HttpConstant;
import anet.channel.util.StringUtils;
import anetwork.channel.cookie.CookieManager;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class b implements IUnifiedTask {
    private j c;
    private Request f;
    private volatile boolean b = false;
    volatile Cancelable a = null;
    private int d = 0;
    private int e = 0;

    static /* synthetic */ int b(b bVar) {
        int i = bVar.e;
        bVar.e = i + 1;
        return i;
    }

    public b(j jVar) {
        this.c = jVar;
        this.f = jVar.a.a();
    }

    @Override // anet.channel.request.Cancelable
    public void cancel() {
        this.b = true;
        if (this.a != null) {
            this.a.cancel();
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.b) {
            return;
        }
        if (this.c.a.i()) {
            String cookie = CookieManager.getCookie(this.c.a.g());
            if (!TextUtils.isEmpty(cookie)) {
                Request.Builder builderNewBuilder = this.f.newBuilder();
                String str = this.f.getHeaders().get(HttpConstant.COOKIE);
                if (!TextUtils.isEmpty(str)) {
                    cookie = StringUtils.concatString(str, "; ", cookie);
                }
                builderNewBuilder.addHeader(HttpConstant.COOKIE, cookie);
                this.f = builderNewBuilder.build();
            }
        }
        this.f.a.degraded = 2;
        this.f.a.sendBeforeTime = System.currentTimeMillis() - this.f.a.reqStart;
        anet.channel.session.b.a(this.f, new c(this));
    }
}
