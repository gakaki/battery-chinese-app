package c.t.m.g;

import android.os.AsyncTask;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.telephony.CellInfo;
import android.telephony.CellLocation;
import android.telephony.PhoneStateListener;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import androidx.camera.camera2.internal.compat.CameraAccessExceptionCompat;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public final class r6 {
    public static final boolean o = f8.d();
    public volatile boolean a;
    public final v5 b;
    public HandlerThread h;
    public b i;
    public c j;
    public SignalStrength k;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public e7 f174c = null;
    public ServiceState d = null;
    public e7 e = null;
    public e7 f = null;
    public e7 g = null;
    public i7 l = new i7();
    public j7 m = new j7();
    public boolean n = true;

    /* JADX INFO: compiled from: TML */
    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            r6.this.j = r6.this.new c();
        }
    }

    /* JADX INFO: compiled from: TML */
    public final class b extends Handler {
        public volatile boolean a;

        /* JADX INFO: compiled from: TML */
        public class a extends TelephonyManager.CellInfoCallback {
            public a() {
            }

            @Override // android.telephony.TelephonyManager.CellInfoCallback
            public void onCellInfo(List<CellInfo> list) {
                if (r6.o) {
                    f8.c("CellPrivcay", "requestCellInfoUpdate, onCellinfo callback");
                }
                n4.b(r6.this.i, 10005, 0, 0, list);
            }
        }

        public /* synthetic */ b(r6 r6Var, Looper looper, a aVar) {
            this(looper);
        }

        public final void a(Message message) {
            if (!r6.this.a || this.a) {
                return;
            }
            switch (message.what) {
                case CameraAccessExceptionCompat.CAMERA_CHARACTERISTICS_CREATION_ERROR /* 10002 */:
                    n4.a(r6.this.i, CameraAccessExceptionCompat.CAMERA_CHARACTERISTICS_CREATION_ERROR);
                    if (f8.d()) {
                        f8.c("TxNewCellProvider", "MSG_ID_CELL_TIMER，cell access 30s timed");
                    }
                    b();
                    if (r6.this.f == null && r6.this.e == null) {
                        f8.a("TxNewCellProvider", "MSG_ID_CELL_TIMER，retry to access cell info");
                        n4.a(r6.this.i, 10003, 2000L);
                    }
                    n4.a(r6.this.i, CameraAccessExceptionCompat.CAMERA_CHARACTERISTICS_CREATION_ERROR, 35000L);
                    break;
                case 10003:
                    if (f8.d()) {
                        f8.c("TxNewCellProvider", "MSG_ID_CELL_RETRY，cell access retry");
                    }
                    b();
                    break;
                case 10004:
                    n4.a(r6.this.i, 10004);
                    try {
                        if (Build.VERSION.SDK_INT >= 29) {
                            if (r6.o) {
                                f8.c("TxNewCellProvider", "handleMessage(MSG_ID_CELL_TIMER_REQUEST),ThreadName = " + Thread.currentThread().getName());
                            }
                            if (r6.o) {
                                f8.c("CellPrivcay", "requestCellInfoUpdate");
                            }
                            r6.this.b.h().requestCellInfoUpdate(AsyncTask.THREAD_POOL_EXECUTOR, new a());
                        }
                    } catch (Throwable th) {
                        if (f8.d()) {
                            f8.a("TxNewCellProvider", "MSG_ID_CELL_TIMER_REQUEST", th);
                        }
                    }
                    n4.a(r6.this.i, 10004, 30000L);
                    break;
                case 10005:
                    List<CellInfo> list = (List) message.obj;
                    if (r6.o) {
                        f8.c("CellPrivcay", "recive msg,request cell update");
                    }
                    if (f8.d()) {
                        StringBuilder sb = new StringBuilder("handleMessage(MSG_ID_CELL_TIMER_REQUEST),ThreadName = ");
                        sb.append(Thread.currentThread().getName());
                        sb.append(",onCellInfo: ");
                        sb.append(list == null ? "null" : "size:" + list.size());
                        f8.c("TxNewCellProvider", sb.toString());
                    }
                    if (list != null && list.size() != 0) {
                        r6.this.l.f124c = true;
                        r6.this.l.f = list;
                        if (r6.o) {
                            f8.c("CellPrivcay", "recive msg,request cell update, get cellinfos");
                        }
                        e7 e7VarA = e7.a(r6.this.b, r6.this.l);
                        if (!e7VarA.j()) {
                            if (r6.o) {
                                f8.c("CellPrivcay", "recive msg,request cell update, get cellinfos, invalid");
                            }
                            f8.a("TxNewCellProvider", "handleMessage(MSG_ID_CELL_TIMER_REQUEST) invalid cell. " + e7VarA);
                        } else {
                            f8.a("TxNewCellProvider", "handleMessage(MSG_ID_CELL_TIMER_REQUEST) " + e7VarA);
                            if (r6.o) {
                                f8.c("CellPrivcay", "recive msg,request cell update, get cellinfos, valid");
                            }
                            r6.this.e = e7VarA;
                            r6.this.a(3);
                        }
                    } else if (r6.o) {
                        f8.c("CellPrivcay", "recive msg,request cell update, cellinfos is invalid");
                    }
                    break;
            }
        }

        public final void b() {
            boolean z;
            f8.a("TxNewCellProvider", "tryUpdateCellInfoAndCellLoc, timer notify");
            e7 e7Var = r6.this.f174c;
            if (e7Var != null && e7Var.a(15000L)) {
                f8.a("TxNewCellProvider", "tryUpdateCellInfoAndCellLoc, mTencentCellinfo is not null && is fresh");
                return;
            }
            if (r6.this.b.h() == null) {
                f8.a("TxNewCellProvider", "tryUpdateCellInfoAndCellLoc, mcellinfo is null or isFresh");
                return;
            }
            r6.this.l.f124c = false;
            if (r6.o) {
                f8.c("CellPrivcay", "tryUpdateCellInfoAndCellLoc, getCellInfos");
            }
            e7 e7VarA = e7.a(r6.this.b, r6.this.l);
            if (r6.o) {
                f8.c("CellPrivcay", "tryUpdateCellInfoAndCellLoc, cellinfo hash: " + e7VarA.hashCode());
            }
            boolean z2 = true;
            if (!e7VarA.j() || e7VarA.b(r6.this.e)) {
                z = false;
            } else {
                if (r6.o) {
                    f8.c("CellPrivcay", "tryUpdateCellInfoAndCellLoc, cellinfo valid and not same to last");
                }
                r6.this.e = e7VarA;
                if (r6.o) {
                    f8.c("TxNewCellProvider", "tryUpdateCellInfoAndCellLoc, update mLastCellInfo, isUpdated: true");
                }
                z = true;
            }
            r6.this.m.f124c = false;
            r6.this.m.g = r6.this.k;
            if (r6.o) {
                f8.c("CellPrivcay", "tryUpdateCellInfoAndCellLoc, getCellLocation");
            }
            e7 e7VarA2 = e7.a(r6.this.b, r6.this.m, r6.this.n);
            r6.this.g = e7VarA2;
            if (r6.o) {
                f8.c("CellPrivcay", "tryUpdateCellInfoAndCellLoc, cellinfo hash: " + e7VarA2.hashCode());
            }
            if (e7VarA2 == null || !e7VarA2.j() || e7VarA2.b(r6.this.f)) {
                z2 = z;
            } else {
                r6.this.f = e7VarA2;
                if (r6.o) {
                    f8.c("CellPrivcay", "tryUpdateCellInfoAndCellLoc, cellLocation valid and not same to last");
                }
                if (r6.o) {
                    f8.c("TxNewCellProvider", "tryUpdateCellInfoAndCellLoc, update mLastCellLocInfo, isUpdated: true");
                }
            }
            if (r6.o) {
                f8.c("TxNewCellProvider", "tryUpdateCellInfoAndCellLoc, isUpdated: " + z2);
            }
            if (r6.o) {
                f8.c("CellPrivcay", "tryUpdateCellInfoAndCellLoc, isUpdated: " + z2);
            }
            if (z2) {
                r6.this.a(2);
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                a(message);
            } catch (Exception e) {
                if (f8.d()) {
                    f8.a("TxNewCellProvider", "handle message error.", e);
                }
            }
        }

        public b(Looper looper) {
            super(looper);
            this.a = false;
            this.a = false;
        }

        public void a() {
            this.a = true;
        }
    }

    public r6(v5 v5Var) {
        this.b = v5Var;
        m8.b = 0L;
    }

    public void b() {
        if (this.a) {
            this.a = false;
            m8.b = 0L;
            c cVar = this.j;
            if (cVar != null) {
                cVar.a();
            }
            b bVar = this.i;
            if (bVar != null) {
                bVar.a();
                n4.b(bVar);
            }
            this.i = null;
            HandlerThread handlerThread = this.h;
            if (handlerThread != null) {
                handlerThread.quit();
            }
            this.h = null;
            this.f174c = null;
            this.d = null;
            this.j = null;
            this.k = null;
            if (f8.d()) {
                f8.c("TxNewCellProvider", "shutdown: state=[shutdown]");
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public final class c extends PhoneStateListener {
        public c() {
            a(1297);
        }

        public final void a(int i) {
            try {
                r6.this.b.h().listen(this, i);
                if (f8.e()) {
                    f8.d("cell", "lCS");
                }
            } catch (Throwable th) {
                if (f8.d()) {
                    f8.a("TxNewCellProvider", "listenCellState: failed! flags=" + i, th);
                }
            }
        }

        @Override // android.telephony.PhoneStateListener
        public void onCellInfoChanged(List<CellInfo> list) {
            if (list == null || list.size() == 0) {
                if (r6.o) {
                    f8.c("CellPrivcay", "lisen onCellInfoChanged cellinfos is invalid");
                }
                f8.a("TxNewCellProvider", "onCellInfoChanged: null");
                return;
            }
            r6.this.l.f124c = true;
            r6.this.l.f = list;
            if (r6.o) {
                f8.c("CellPrivcay", "lisen onCellInfoChanged");
            }
            e7 e7VarA = e7.a(r6.this.b, r6.this.l);
            if (e7VarA == null) {
                f8.a("TxNewCellProvider", "onCellInfoChanged cell info is null");
                return;
            }
            if (!e7VarA.j()) {
                f8.a("TxNewCellProvider", "onCellInfoChanged invalid cell. " + e7VarA);
                return;
            }
            f8.a("TxNewCellProvider", "onCellInfoChanged " + e7VarA);
            if (r6.o) {
                f8.c("CellPrivcay", "lisen onCellInfoChanged is valid");
            }
            r6.this.e = e7VarA;
            r6.this.a(0);
        }

        @Override // android.telephony.PhoneStateListener
        public void onCellLocationChanged(CellLocation cellLocation) {
            if (cellLocation == null) {
                f8.a("TxNewCellProvider", "onCellLocationChanged: null");
                return;
            }
            r6.this.m.f124c = true;
            r6.this.m.g = r6.this.k;
            e7 e7VarA = e7.a(r6.this.b, r6.this.m, r6.this.n);
            r6.this.g = e7VarA;
            if (e7VarA == null || !e7VarA.j()) {
                f8.a("TxNewCellProvider", "onCellLocationChanged invalid cell");
                return;
            }
            f8.a("TxNewCellProvider", "onCellLocationChanged " + e7VarA);
            r6.this.f = e7VarA;
            r6.this.a(1);
        }

        @Override // android.telephony.PhoneStateListener
        public void onServiceStateChanged(ServiceState serviceState) {
            super.onServiceStateChanged(serviceState);
            if (serviceState == null) {
                return;
            }
            try {
                ServiceState serviceState2 = r6.this.d;
                if (serviceState2 == null || serviceState2.getState() != serviceState.getState()) {
                    r6.this.d = serviceState;
                    r6.this.a();
                }
            } catch (Throwable th) {
                if (f8.d()) {
                    f8.a("TxNewCellProvider", "onServiceStateChanged error.", th);
                }
            }
        }

        @Override // android.telephony.PhoneStateListener
        public void onSignalStrengthsChanged(SignalStrength signalStrength) {
            super.onSignalStrengthsChanged(signalStrength);
            r6.this.k = signalStrength;
        }

        public void a() {
            a(0);
        }
    }

    public void a(Handler handler, boolean z) {
        if (this.a) {
            return;
        }
        m8.b = 0L;
        HandlerThread handlerThread = new HandlerThread("new_cell_provider");
        this.h = handlerThread;
        a aVar = null;
        try {
            handlerThread.start();
            this.i = new b(this, this.h.getLooper(), aVar);
        } catch (Throwable unused) {
            if (handler != null) {
                this.i = new b(this, handler.getLooper(), aVar);
            }
        }
        this.l.c();
        this.m.c();
        this.a = true;
        if (!z) {
            if (Build.VERSION.SDK_INT >= 29) {
                n4.b(this.i, 10004);
                n4.a(this.i, CameraAccessExceptionCompat.CAMERA_CHARACTERISTICS_CREATION_ERROR, 300L);
            } else {
                n4.b(this.i, CameraAccessExceptionCompat.CAMERA_CHARACTERISTICS_CREATION_ERROR);
            }
        }
        this.i.postDelayed(new a(), 1000L);
        if (f8.d()) {
            f8.c("TxNewCellProvider", "start up");
        }
    }

    public void a(boolean z) {
        if (this.n) {
            this.n = z;
            if (f8.d()) {
                f8.c("TxSystemCell", "setControlCellChange: false");
            }
        }
    }

    public e7 a(v5 v5Var) {
        boolean z = o;
        if (z) {
            f8.c("CellPrivcay", "getLastCell, getcellinfos");
        }
        i7 i7Var = this.l;
        i7Var.f124c = false;
        e7 e7VarA = e7.a(this.b, i7Var);
        if (e7VarA.j()) {
            return e7VarA;
        }
        j7 j7Var = this.m;
        j7Var.f124c = false;
        j7Var.g = this.k;
        if (z) {
            f8.c("CellPrivcay", "getLastCell, getCellLocation");
        }
        return e7.a(this.b, this.m, this.n);
    }

    public final void a(e7 e7Var) {
        if (this.a && e7Var != null && this.b != null) {
            synchronized (this) {
                this.f174c = e7Var;
                if (f8.d()) {
                    f8.c("TxNewCellProvider", "notifyListeners:" + e7Var);
                }
                i2.a().a(e7Var);
            }
            return;
        }
        if (f8.d()) {
            f8.c("TxNewCellProvider", "notifyListeners, cellInfo is not valid");
        }
    }

    public final synchronized void a(int i) {
        e7 e7VarA;
        boolean z = o;
        if (z) {
            f8.c("TxNewCellProvider", "TxCellInfoChange, source: " + i + ", 0-cellInfo, 1-cellLocation, 2-timerGet, 3-requestCellUpdate");
        }
        e7 e7Var = this.e;
        a(e7Var, this.g);
        e7 e7Var2 = this.f;
        if (e7Var == null && e7Var2 != null) {
            e7VarA = e7.a(e7Var2);
            if (z) {
                f8.c("TxNewCellProvider", "TxCellInfoChange moreFreshInfo is from lastCellLocInfo");
            }
        } else if (e7Var != null && e7Var2 == null) {
            e7VarA = e7.a(e7Var);
            if (z) {
                f8.c("TxNewCellProvider", "TxCellInfoChange moreFreshInfo is from lastCellInfo");
            }
        } else if (e7Var == null || e7Var2 == null) {
            if (e7Var == null && e7Var2 == null) {
                return;
            } else {
                e7VarA = null;
            }
        } else if (e7Var.g() > e7Var2.g()) {
            e7VarA = e7.a(e7Var);
            e7VarA.e().add(e7Var2);
            if (z) {
                f8.c("TxNewCellProvider", "TxCellInfoChange moreFreshInfo is from lastCellInfo， lastCellLocInfo as neighbor");
            }
        } else {
            e7 e7VarA2 = e7.a(e7Var2);
            e7VarA2.e().add(e7Var);
            Iterator<e7> it = e7Var.e().iterator();
            while (it.hasNext()) {
                e7VarA2.e().add(it.next());
            }
            if (o) {
                f8.c("TxNewCellProvider", "TxCellInfoChange moreFreshInfo is from lastCellLocInfo， lastCellInfo as neighbor");
            }
            e7VarA = e7VarA2;
        }
        e7 e7Var3 = this.f174c;
        if (e7Var3 == null) {
            f8.a("TxNewCellProvider", "TxCellInfoChange First callback! source:" + i + "info:" + e7VarA.toString());
            a(e7VarA);
            return;
        }
        if (e7Var3.u.containsAll(e7VarA.u)) {
            f8.a("TxNewCellProvider", "TxCellInfoChange cell size " + e7Var3.t.size() + " same :" + e7Var3.toString());
            return;
        }
        if (f8.d()) {
            f8.b("CELL", "TxCellInfoChange src=" + i + ",info=" + e7VarA.k());
        }
        a(e7VarA);
    }

    public final void a(e7 e7Var, e7 e7Var2) {
        if (e7Var == null) {
            return;
        }
        if (e7Var2 == null || (e7Var2 != null && e7Var.d() - e7Var2.d() > 60000)) {
            j7 j7Var = this.m;
            j7Var.f124c = false;
            j7Var.g = this.k;
            e7Var2 = e7.a(this.b, j7Var, this.n);
            if (e7Var2.j() && !e7Var2.b(this.f)) {
                this.f = e7Var2;
            }
            if (f8.d()) {
                f8.c("TxNewCellProvider", "get cellLoc for match");
            }
        }
        try {
            if (e7Var.b == e7Var2.b && e7Var.f105c == e7Var2.f105c && e7Var.d == e7Var2.d) {
                e7Var.n = 10;
                if (e7Var2.f > 0 && e7Var.f != e7Var2.f) {
                    e7Var.n = 0;
                }
            }
            for (e7 e7Var3 : e7Var.e()) {
                if (e7Var3.b == e7Var2.b && e7Var3.f105c == e7Var2.f105c && e7Var3.d == e7Var2.d) {
                    e7Var3.n = 10;
                    if (e7Var2.f > 0 && e7Var3.f != e7Var2.f) {
                        e7Var3.n = 0;
                    }
                }
            }
        } catch (Throwable unused) {
            if (f8.d()) {
                f8.b("TxNewCellProvider", "matchInfoAndLoc error");
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x001c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void a() {
        /*
            r7 = this;
            boolean r0 = r7.a
            if (r0 != 0) goto L5
            return
        L5:
            android.telephony.ServiceState r0 = r7.d
            r1 = 4
            r2 = 1
            if (r0 != 0) goto Lc
            goto L1c
        Lc:
            int r3 = r0.getState()
            if (r3 != 0) goto L14
            r0 = 3
            goto L1d
        L14:
            int r0 = r0.getState()
            if (r0 != r2) goto L1c
            r0 = 4
            goto L1d
        L1c:
            r0 = -1
        L1d:
            c.t.m.g.v5 r3 = r7.b
            android.telephony.TelephonyManager r3 = r3.h()
            c.t.m.g.v5 r4 = r7.b
            android.content.Context r4 = r4.a
            boolean r4 = c.t.m.g.a8.a(r4)
            r5 = 0
            if (r3 == 0) goto L36
            int r3 = c.t.m.g.g5.a(r3)
            r6 = 5
            if (r3 != r6) goto L36
            goto L37
        L36:
            r2 = 0
        L37:
            if (r4 != 0) goto L3d
            if (r2 != 0) goto L3c
            goto L3d
        L3c:
            r1 = r0
        L3d:
            c.t.m.g.i2 r0 = c.t.m.g.i2.a()
            c.t.m.g.l2 r2 = new c.t.m.g.l2
            r3 = 12003(0x2ee3, float:1.682E-41)
            r2.<init>(r3, r1)
            r0.a(r2)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.r6.a():void");
    }
}
