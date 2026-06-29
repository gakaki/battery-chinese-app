package anet.channel.detect;

import anet.channel.statist.RequestStatistic;
import anet.channel.util.ALog;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class n {
    private static d a = new d();
    private static ExceptionDetector b = new ExceptionDetector();
    private static k c = new k();
    private static AtomicBoolean d = new AtomicBoolean(false);

    public static void a() {
        try {
            if (d.compareAndSet(false, true)) {
                ALog.i("awcn.NetworkDetector", "registerListener", null, new Object[0]);
                a.b();
                b.a();
                c.a();
            }
        } catch (Exception e) {
            ALog.e("awcn.NetworkDetector", "[registerListener]error", null, e, new Object[0]);
        }
    }

    public static void a(RequestStatistic requestStatistic) {
        if (d.get()) {
            b.a(requestStatistic);
        }
    }
}
