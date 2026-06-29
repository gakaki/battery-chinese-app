package c.t.m.g;

import android.os.Handler;
import android.os.HandlerThread;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class m4 {

    /* JADX INFO: compiled from: TML */
    public class a extends TimerTask {
        public final /* synthetic */ HandlerThread a;
        public final /* synthetic */ Handler b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ boolean f146c;
        public final /* synthetic */ Timer d;

        public a(HandlerThread handlerThread, Handler handler, boolean z, Timer timer) {
            this.a = handlerThread;
            this.b = handler;
            this.f146c = z;
            this.d = timer;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            try {
                m4.b(this.a, this.b, this.f146c);
                Timer timer = this.d;
                if (timer != null) {
                    timer.cancel();
                }
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("HandlerThreadUtil", "timertask error.", th);
                }
            }
        }
    }

    public static void b(HandlerThread handlerThread, Handler handler, boolean z) {
        if (z) {
            try {
                n4.b(handler);
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("HandlerThreadUtil", "quit error.", th);
                    return;
                }
                return;
            }
        }
        if (handlerThread != null) {
            handlerThread.quitSafely();
        }
    }

    public static void a(HandlerThread handlerThread, Handler handler, long j, boolean z) {
        if (handlerThread == null && handler == null) {
            return;
        }
        if (j <= 0) {
            b(handlerThread, handler, z);
        } else {
            Timer timer = new Timer("th_loc_tmp");
            timer.schedule(new a(handlerThread, handler, z, timer), j);
        }
    }
}
