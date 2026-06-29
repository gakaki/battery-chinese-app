package c.t.m.g;

import android.os.Looper;
import android.os.Message;
import java.util.Map;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class w6 extends i3 {
    public volatile long f = 0;
    public x6 e = new x6();

    @Override // c.t.m.g.l3
    public String a() {
        return "TxThreadMonitorPro";
    }

    @Override // c.t.m.g.i3
    public void a(Message message) throws Exception {
        if (message.what != 101) {
            return;
        }
        if (b()) {
            a(101, 30000L);
        }
        g();
    }

    @Override // c.t.m.g.l3
    public void c() {
        this.e.a();
        i5.a();
    }

    public final void g() {
        boolean z = false;
        String str = "thread state:";
        for (Thread thread : i5.b()) {
            if (thread != null) {
                str = str + (thread.getName() + "," + thread.getId() + "," + thread.getState()) + com.alipay.sdk.m.y.j.b;
                if (!i5.a(thread)) {
                    z = true;
                }
            } else if (f8.e()) {
                f8.d("LOG", "thread is null");
            }
        }
        if (f8.e()) {
            f8.d("LOG", str);
        }
        if (z) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (jCurrentTimeMillis - this.f > 300000) {
                h();
                this.f = jCurrentTimeMillis;
            }
        }
    }

    public final void h() {
        Map<Thread, StackTraceElement[]> allStackTraces = Thread.getAllStackTraces();
        for (Thread thread : allStackTraces.keySet()) {
            if (!i5.a(thread)) {
                StringBuilder sb = new StringBuilder("thread stack:");
                sb.append(thread.getName());
                sb.append(",");
                sb.append(thread.getState());
                sb.append(",");
                sb.append(thread.getId());
                sb.append(com.alipay.sdk.m.y.j.b);
                for (StackTraceElement stackTraceElement : allStackTraces.get(thread)) {
                    sb.append(stackTraceElement.toString().replaceAll("\\$", "#").replaceAll("\\n", com.alipay.sdk.m.y.j.b));
                    sb.append(com.alipay.sdk.m.y.j.b);
                }
                if (f8.e()) {
                    f8.d("LOG", sb.toString());
                }
            }
        }
    }

    @Override // c.t.m.g.l3
    public int a(Looper looper) {
        this.e.a(looper);
        a(101, 500L);
        this.f = 0L;
        return 0;
    }
}
