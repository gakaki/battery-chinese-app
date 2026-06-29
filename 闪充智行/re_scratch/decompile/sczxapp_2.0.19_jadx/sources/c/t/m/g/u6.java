package c.t.m.g;

import android.os.Handler;
import android.os.Message;
import android.os.SystemClock;
import android.util.Pair;
import com.tencent.map.geolocation.util.SoUtils;
import java.io.IOException;
import java.util.Iterator;
import java.util.Locale;
import java.util.concurrent.LinkedBlockingQueue;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class u6 {
    public final LinkedBlockingQueue<b> a = new LinkedBlockingQueue<>(3);
    public final v5 b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f188c;
    public long d;
    public long e;
    public long f;
    public volatile boolean g;
    public boolean h;
    public volatile Handler i;

    /* JADX INFO: compiled from: TML */
    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            u6.this.a.clear();
            u6.this.b();
        }
    }

    public u6(v5 v5Var) {
        this.b = v5Var;
    }

    public void c() {
        if (this.g) {
            this.g = false;
            this.a.clear();
            this.a.offer(b.i);
            this.i = null;
            if (this.f != 0) {
                String str = String.format(Locale.ENGLISH, "shutdown: duration=%ds, sent=%dB, recv=%dB, reqCount=%d", Long.valueOf((SystemClock.elapsedRealtime() - this.f) / 1000), Long.valueOf(this.d), Long.valueOf(this.e), Long.valueOf(this.f188c));
                if (f8.d()) {
                    f8.c("TxRequestSender", str);
                }
            }
            a();
            if (f8.d()) {
                f8.c("TxRequestSender", "shut down");
            }
        }
    }

    public void a(String str, g7 g7Var, int i) {
        try {
            if (m6.e) {
                if (f8.d()) {
                    f8.c("TxRequestSender", "currnt reqeust is iot");
                }
                byte[] bArrA = n8.a(str.getBytes("GBK"));
                String strA = a(bArrA, i);
                if (f8.d()) {
                    f8.b("TxRequestSender", "postLocationRequest url = " + strA);
                }
                b bVar = new b(1, bArrA, strA, g7Var, true);
                bVar.g = str;
                a(bVar);
                return;
            }
            if (f8.d()) {
                f8.c("TxRequestSender", "currnt reqeust is not iot");
            }
            byte[] bArrA2 = v5.c().g().a(n8.a(str.getBytes("GBK")), v5.c().d(), false);
            String strA2 = m6.a(i);
            if (f8.d()) {
                f8.b("TxRequestSender", "rsa postLocationRequest url = " + strA2);
            }
            b bVar2 = new b(1, bArrA2, strA2, g7Var, false);
            bVar2.g = str;
            a(bVar2);
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("TxRequestSender", "", th);
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:49:0x00c8  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x00e7  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x00f0  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x00f2  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void b() {
        /*
            Method dump skipped, instruction units count: 282
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.u6.b():void");
    }

    /* JADX INFO: compiled from: TML */
    public static class b {
        public static final b i = new b();
        public final int a;
        public final byte[] b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f189c;
        public final boolean d;
        public final Object e;
        public int f;
        public String g;
        public long h;

        public b() {
            this.f = 1;
            this.a = 0;
            this.b = null;
            this.f189c = null;
            this.e = null;
            this.d = false;
        }

        public static /* synthetic */ int f(b bVar) {
            int i2 = bVar.f;
            bVar.f = i2 - 1;
            return i2;
        }

        public b(int i2, byte[] bArr, String str, Object obj, boolean z) {
            this.f = 1;
            this.a = i2;
            this.b = bArr;
            this.f189c = str;
            this.e = obj;
            this.d = z;
        }
    }

    public final boolean a(b bVar) {
        String str;
        boolean zOffer = bVar.b != null ? this.a.offer(bVar) : false;
        if (!zOffer) {
            this.a.clear();
            this.a.offer(bVar);
            if (bVar.a == 2) {
                str = "List";
            } else {
                str = bVar.a == 3 ? "Wifis" : "Location";
            }
            if (f8.d()) {
                f8.b("TxRequestSender", "post" + str + "Request: failed to add request,because the queue has full,so we delete the first");
            }
        }
        return zOffer;
    }

    public void a(Handler handler, boolean z) {
        if (this.g) {
            return;
        }
        this.g = true;
        this.i = handler;
        this.h = z;
        this.b.i().execute(new a());
        this.f = SystemClock.elapsedRealtime();
        if (f8.d()) {
            f8.c("TxRequestSender", "start up");
        }
    }

    public final void b(b bVar) {
        boolean z;
        b.f(bVar);
        Iterator<b> it = this.a.iterator();
        while (true) {
            if (!it.hasNext()) {
                z = false;
                break;
            } else if (it.next().a == bVar.a) {
                z = true;
                break;
            }
        }
        if (bVar.f <= 0 || z) {
            return;
        }
        if (f8.d()) {
            f8.c("TxRequestSender", "retryIfNeed: times=" + bVar.f);
        }
        this.a.offer(bVar);
    }

    public final void a() {
        this.f188c = 0L;
        this.d = 0L;
        this.e = 0L;
        this.f = 0L;
    }

    public final void a(b bVar, String str) throws IOException {
        this.f188c++;
        this.d += (long) bVar.b.length;
        byte[] bArrA = n8.a(str.getBytes("UTF-8"));
        this.e += (long) (bArrA != null ? bArrA.length : 0);
    }

    public final void a(String str, b bVar, Message message) {
        if (f8.d()) {
            f8.b("TxRequestSender", "handleResponse");
        }
        if (1 == bVar.a) {
            message.obj = Pair.create(str, bVar);
            message.what = 4999;
            message.sendToTarget();
        }
    }

    public final String a(byte[] bArr, int i) {
        boolean zF = o7.f();
        try {
            if (f8.d()) {
                f8.c("hh", "obfuscate fun_o");
            }
            if (!zF && bArr != null && SoUtils.fun_o(bArr, 1) >= 0) {
                return m6.a(1, i, 1);
            }
            return m6.a(1, i, 0);
        } catch (UnsatisfiedLinkError unused) {
            return null;
        }
    }
}
