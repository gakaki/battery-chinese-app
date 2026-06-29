package c.t.m.g;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public abstract class i3 extends l3 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile HandlerThread f126c = null;
    public volatile a d = null;

    /* JADX INFO: compiled from: TML */
    public class a extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                i3.this.a(message);
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a(i3.this.a(), "handleInnerMessage[" + message.what + "] error.", th);
                }
            }
        }
    }

    public void a(long j) {
        synchronized (this.b) {
            try {
                if (!this.a) {
                    return;
                }
                if (u4.a()) {
                    u4.a(a(), "shutdown()");
                }
                c();
                b(j);
                this.a = false;
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a(a(), "shutdown error.", th);
                }
            }
        }
    }

    public abstract void a(Message message) throws Exception;

    public int b(Looper looper) {
        synchronized (this.b) {
            if (b()) {
                return -1;
            }
            this.a = true;
            try {
                if (u4.a()) {
                    u4.a(a(), "startup()");
                }
                if (looper == null) {
                    this.f126c = new HandlerThread("th_" + a());
                    this.f126c.start();
                    this.d = new a(this.f126c.getLooper());
                } else {
                    this.d = new a(looper);
                }
                return a(this.d.getLooper());
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a(a(), "startup error.", th);
                }
                return -1;
            }
        }
    }

    public Handler d() {
        a aVar;
        synchronized (this.b) {
            aVar = this.d;
        }
        return aVar;
    }

    public void e() {
        a(0L);
    }

    public int f() {
        return b((Looper) null);
    }

    public boolean a(int i, long j) {
        boolean zA;
        synchronized (this.b) {
            zA = n4.a(this.d, i, j);
        }
        return zA;
    }

    public boolean a(Message message, long j) {
        boolean zA;
        synchronized (this.b) {
            zA = n4.a(this.d, message, j);
        }
        return zA;
    }

    public final void b(long j) {
        try {
            m4.a(this.f126c, this.d, j, false);
            this.f126c = null;
            this.d = null;
        } catch (Throwable th) {
            if (u4.a()) {
                u4.a(a(), "shutdown thread error.", th);
            }
        }
    }
}
