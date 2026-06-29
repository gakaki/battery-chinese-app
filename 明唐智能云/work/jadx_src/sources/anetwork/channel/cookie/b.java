package anetwork.channel.cookie;

import anet.channel.util.ALog;
import java.net.HttpCookie;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
final class b implements Runnable {
    final /* synthetic */ String a;

    b(String str) {
        this.a = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (CookieManager.d == null) {
            return;
        }
        try {
            for (HttpCookie httpCookie : HttpCookie.parse(this.a)) {
                if (httpCookie.getName().equals(CookieManager.d.a)) {
                    CookieManager.d.b = httpCookie.toString();
                    CookieManager.d.d = httpCookie.getDomain();
                    CookieManager.d.c = this.a;
                    CookieManager.d.a();
                    return;
                }
            }
        } catch (Exception e) {
            ALog.e(CookieManager.TAG, "cookieMonitorSave error.", null, e, new Object[0]);
        }
    }
}
