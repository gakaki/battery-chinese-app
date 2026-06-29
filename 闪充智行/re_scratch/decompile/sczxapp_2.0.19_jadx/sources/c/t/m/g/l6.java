package c.t.m.g;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.telephony.CellLocation;
import android.telephony.PhoneStateListener;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.gsm.GsmCellLocation;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public final class l6 extends PhoneStateListener {
    public volatile boolean a;
    public final v5 b;
    public long g;
    public HandlerThread h;
    public b i;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public byte[] f141c = new byte[0];
    public CellLocation d = null;
    public SignalStrength e = null;
    public ServiceState f = null;
    public j7 j = new j7();

    /* JADX INFO: compiled from: TML */
    public final class b extends Handler {
        public volatile boolean a;

        public void a() {
            this.a = true;
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            if (l6.this.a) {
                synchronized (l6.this.f141c) {
                    if (l6.this.i != null && !this.a) {
                        sendEmptyMessageDelayed(0, 35000L);
                    }
                }
                l6.this.c(a8.b(l6.this.b));
            }
        }

        public b(Looper looper) {
            super(looper);
            this.a = false;
            this.a = false;
        }
    }

    /* JADX INFO: compiled from: TML */
    public static class c implements Runnable {
        public e7 a;

        public c(v5 v5Var) {
        }

        public void a(e7 e7Var) {
            this.a = e7Var;
        }

        @Override // java.lang.Runnable
        public void run() {
            e7 e7Var = this.a;
            if (e7Var != null) {
                i2.a().a(e7Var);
            }
        }
    }

    public l6(v5 v5Var) {
        this.b = v5Var;
    }

    public final void d() {
        j7 j7Var = this.j;
        j7Var.f124c = true;
        j7Var.f = this.d;
        j7Var.g = this.e;
        e7 e7VarA = e7.a(this.b, j7Var, false);
        synchronized (this.f141c) {
            if (this.i != null && e7VarA != null) {
                c cVar = new c(this.b);
                cVar.a(e7VarA);
                this.i.post(cVar);
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x001e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void e() {
        /*
            r7 = this;
            boolean r0 = r7.a
            if (r0 != 0) goto L5
            return
        L5:
            android.telephony.ServiceState r0 = r7.f
            r1 = 4
            r2 = 1
            if (r0 != 0) goto Lc
            goto L1e
        Lc:
            int r0 = r0.getState()
            if (r0 != 0) goto L14
            r0 = 3
            goto L1f
        L14:
            android.telephony.ServiceState r0 = r7.f
            int r0 = r0.getState()
            if (r0 != r2) goto L1e
            r0 = 4
            goto L1f
        L1e:
            r0 = -1
        L1f:
            c.t.m.g.v5 r3 = r7.b
            android.telephony.TelephonyManager r3 = r3.h()
            c.t.m.g.v5 r4 = r7.b
            android.content.Context r4 = r4.a
            boolean r4 = c.t.m.g.a8.a(r4)
            r5 = 0
            if (r3 == 0) goto L38
            int r3 = c.t.m.g.g5.a(r3)
            r6 = 5
            if (r3 != r6) goto L38
            goto L39
        L38:
            r2 = 0
        L39:
            if (r4 != 0) goto L3f
            if (r2 != 0) goto L3e
            goto L3f
        L3e:
            r1 = r0
        L3f:
            c.t.m.g.i2 r0 = c.t.m.g.i2.a()
            c.t.m.g.l2 r2 = new c.t.m.g.l2
            r3 = 12003(0x2ee3, float:1.682E-41)
            r2.<init>(r3, r1)
            r0.a(r2)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.l6.e():void");
    }

    public void f() {
        if (this.a) {
            this.a = false;
            a(0);
            synchronized (this.f141c) {
                b bVar = this.i;
                if (bVar != null) {
                    bVar.a();
                    this.i.removeCallbacksAndMessages(null);
                    this.i = null;
                }
                HandlerThread handlerThread = this.h;
                if (handlerThread != null) {
                    handlerThread.quit();
                    this.h = null;
                }
                a();
                this.g = 0L;
            }
            if (f8.d()) {
                f8.c("TxCellProvider", "shutdown: state=[shutdown]");
            }
        }
    }

    @Override // android.telephony.PhoneStateListener
    public void onCellLocationChanged(CellLocation cellLocation) {
        super.onCellLocationChanged(cellLocation);
        if (a(cellLocation)) {
            this.d = cellLocation;
            c();
        } else if (f8.d()) {
            f8.b("TxCellProvider", "onCellLocationChanged: illegal cell or same cell " + cellLocation);
        }
    }

    @Override // android.telephony.PhoneStateListener
    public void onServiceStateChanged(ServiceState serviceState) {
        super.onServiceStateChanged(serviceState);
        if (serviceState == null) {
            return;
        }
        ServiceState serviceState2 = this.f;
        if (serviceState2 == null || serviceState2.getState() != serviceState.getState()) {
            this.f = serviceState;
            e();
        }
    }

    @Override // android.telephony.PhoneStateListener
    public void onSignalStrengthsChanged(SignalStrength signalStrength) {
        super.onSignalStrengthsChanged(signalStrength);
        if (signalStrength == null) {
            return;
        }
        try {
            SignalStrength signalStrength2 = this.e;
            int iO = this.b.a().o();
            if (signalStrength2 == null || a8.a(iO, signalStrength2, signalStrength)) {
                this.e = signalStrength;
                c();
            }
        } catch (Exception e) {
            if (f8.d()) {
                f8.b("TxCellProvider", e.toString());
            }
        }
    }

    public final void b() {
        synchronized (this.f141c) {
            HandlerThread handlerThread = new HandlerThread("CellProvider");
            this.h = handlerThread;
            handlerThread.start();
            b bVar = new b(this.h.getLooper());
            this.i = bVar;
            bVar.sendEmptyMessageDelayed(0, com.alipay.sdk.m.y.b.a);
        }
    }

    public final void c(CellLocation cellLocation) {
        onCellLocationChanged(cellLocation);
    }

    public void a(Handler handler) {
        if (this.a) {
            return;
        }
        this.a = true;
        b();
        j7 j7Var = this.j;
        j7Var.f124c = false;
        j7Var.g = this.e;
        e7 e7VarA = e7.a(this.b, j7Var, false);
        if (e7VarA != null) {
            i2.a().a(e7VarA);
        }
        a(273);
        if (f8.d()) {
            f8.c("TxCellProvider", "startup: state=[start]");
        }
    }

    public final void c() {
        if (this.a && this.d != null) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (jCurrentTimeMillis - this.g > 2000) {
                this.g = jCurrentTimeMillis;
                d();
            }
        }
    }

    public final boolean b(CellLocation cellLocation) {
        j7 j7Var = this.j;
        j7Var.f124c = true;
        j7Var.f = this.d;
        j7Var.g = this.e;
        e7 e7VarA = e7.a(this.b, j7Var, false);
        if (e7VarA == null) {
            return true;
        }
        return a8.a(e7VarA);
    }

    public final void a(int i) {
        try {
            this.b.h().listen(this, i);
        } catch (Exception e) {
            if (f8.d()) {
                f8.a("TxCellProvider", "listenCellState: failed! flags=" + i, e);
            }
        }
    }

    public final void a() {
        this.d = null;
        this.e = null;
        this.f = null;
    }

    public final boolean a(CellLocation cellLocation) {
        if (cellLocation == null) {
            return false;
        }
        try {
            GsmCellLocation gsmCellLocation = (GsmCellLocation) cellLocation;
            if (gsmCellLocation.getCid() == 0) {
                if (gsmCellLocation.getLac() == 0) {
                    return false;
                }
            }
        } catch (ClassCastException unused) {
        }
        return a8.a(cellLocation) >= 0 && !a8.a(this.d, cellLocation) && b(cellLocation);
    }
}
