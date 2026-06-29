package anetwork.channel.cookie;

import android.text.TextUtils;
import anet.channel.appmonitor.AppMonitor;
import anet.channel.statist.CookieMonitorStat;
import anet.channel.util.ALog;
import anet.channel.util.HttpUrl;
import com.huawei.hms.framework.common.ContainerUtils;
import java.net.HttpCookie;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
final class c implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ String b;

    c(String str, String str2) {
        this.a = str;
        this.b = str2;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (CookieManager.d == null) {
            return;
        }
        try {
            if (TextUtils.isEmpty(CookieManager.d.a) || !HttpCookie.domainMatches(CookieManager.d.d, HttpUrl.parse(this.a).host()) || TextUtils.isEmpty(this.b)) {
                return;
            }
            if (this.b.contains(CookieManager.d.a + ContainerUtils.KEY_VALUE_DELIMITER)) {
                return;
            }
            CookieMonitorStat cookieMonitorStat = new CookieMonitorStat(this.a);
            cookieMonitorStat.cookieName = CookieManager.d.a;
            cookieMonitorStat.cookieText = CookieManager.d.b;
            cookieMonitorStat.setCookie = CookieManager.d.c;
            cookieMonitorStat.missType = 1;
            AppMonitor.getInstance().commitStat(cookieMonitorStat);
        } catch (Exception e) {
            ALog.e(CookieManager.TAG, "cookieMonitorReport error.", null, e, new Object[0]);
        }
    }
}
