package c.t.m.g;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import java.util.LinkedList;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class x6 {
    public a a;
    public HandlerThread b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f207c;

    /* JADX INFO: compiled from: TML */
    public class a extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        public void a(Message message) {
            int i = message.what;
            if (i == 1001) {
                if (x6.this.a != null) {
                    x6.this.a.sendEmptyMessage(1003);
                }
            } else {
                if (i != 1003) {
                    return;
                }
                x6.this.a(101);
                x6.this.a(102);
                if (x6.this.a == null || !x6.this.f207c) {
                    return;
                }
                x6.this.a.sendEmptyMessageDelayed(1003, 30000L);
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            try {
                a(message);
            } catch (Throwable th) {
                if (f8.d()) {
                    f8.a("TxThreadPoolManger", "", th);
                }
            }
        }
    }

    public x6() {
        new LinkedList();
    }

    public void a(Looper looper) {
        if (this.f207c) {
            return;
        }
        this.f207c = true;
        if (f8.d()) {
            f8.c("TxThreadPoolManger", "TxThreadPoolManger startup");
        }
        if (this.a == null) {
            if (looper != null) {
                this.a = new a(looper);
            } else {
                HandlerThread handlerThread = new HandlerThread("thread-thPoolMange");
                this.b = handlerThread;
                handlerThread.start();
                Looper looper2 = this.b.getLooper();
                if (f8.d()) {
                    f8.c("TxThreadPoolManger", "thpHandler create on thread-thPoolMange thread");
                }
                this.a = new a(looper2);
            }
        }
        this.a.sendEmptyMessage(1001);
    }

    public void a() {
        if (this.f207c) {
            this.f207c = false;
            a aVar = this.a;
            if (aVar != null) {
                aVar.removeCallbacksAndMessages(null);
                this.a = null;
            }
            if (this.b != null) {
                this.b = null;
            }
        }
    }

    public void a(int i) {
        if (f8.d()) {
            f8.c("ThreadPoolUtil", i + " ThreadPool Status: AliveThreadCount:" + h5.b() + ", ActiveThreadCount:" + h5.a(i) + ", QueSize:" + h5.g(i) + ", MaxCostTime:" + h5.e(i) + ", AvgCostTime:" + h5.b(i) + ", CompletedTaskCount:" + h5.d(i) + ", TaskCount:" + h5.i(i) + ", MaxQueWaitTime:" + h5.f(i) + ", AvgQueWaitTime:" + h5.c(i));
        }
    }
}
