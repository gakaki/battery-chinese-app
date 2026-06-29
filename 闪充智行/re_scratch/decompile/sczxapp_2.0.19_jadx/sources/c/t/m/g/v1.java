package c.t.m.g;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.HandlerThread;
import c.t.m.g.w1;
import c.t.m.g.y4;
import io.dcloud.common.util.net.NetCheckReceiver;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class v1 {
    public static volatile v1 e;
    public x1 a = null;
    public final Map<String, a2> b = new Hashtable();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile boolean f192c = false;
    public final BroadcastReceiver d = new a();

    /* JADX INFO: compiled from: TML */
    public class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null || !NetCheckReceiver.netACTION.equals(intent.getAction())) {
                return;
            }
            try {
                y4.a aVarC = y4.c();
                if (aVarC == y4.a.NETWORK_NONE) {
                    return;
                }
                if (e2.a()) {
                    e2.a("DataReflowMgr", "onNetworkConnectChanged:" + aVarC);
                }
                Iterator it = v1.this.b.keySet().iterator();
                while (it.hasNext()) {
                    w1 w1Var = (w1) v1.this.b.get((String) it.next());
                    if (w1Var != null) {
                        w1Var.a(aVarC);
                    }
                }
            } catch (Throwable th) {
                if (e2.a()) {
                    e2.a("DataReflowMgr", "mNetworkMonitorReceiver onReceive error.", th);
                }
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:30:0x008c A[Catch: all -> 0x0093, TRY_LEAVE, TryCatch #0 {, blocks: (B:4:0x0003, B:28:0x0062, B:30:0x008c, B:25:0x0055, B:27:0x005b, B:7:0x0009, B:9:0x0011, B:10:0x001b, B:12:0x0021, B:14:0x002f, B:15:0x0032, B:20:0x0048, B:22:0x0050, B:16:0x0036, B:18:0x0040, B:19:0x0043), top: B:38:0x0003, inners: #1 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized void b(java.lang.String r4) {
        /*
            r3 = this;
            monitor-enter(r3)
            if (r4 == 0) goto L96
            c.t.m.g.x1 r0 = r3.a     // Catch: java.lang.Throwable -> L93
            if (r0 != 0) goto L9
            goto L96
        L9:
            java.lang.String r0 = "All"
            boolean r0 = r0.equals(r4)     // Catch: java.lang.Throwable -> L54
            if (r0 == 0) goto L36
            java.util.Map<java.lang.String, c.t.m.g.a2> r0 = r3.b     // Catch: java.lang.Throwable -> L54
            java.util.Set r0 = r0.entrySet()     // Catch: java.lang.Throwable -> L54
            java.util.Iterator r0 = r0.iterator()     // Catch: java.lang.Throwable -> L54
        L1b:
            boolean r1 = r0.hasNext()     // Catch: java.lang.Throwable -> L54
            if (r1 == 0) goto L48
            java.lang.Object r1 = r0.next()     // Catch: java.lang.Throwable -> L54
            java.util.Map$Entry r1 = (java.util.Map.Entry) r1     // Catch: java.lang.Throwable -> L54
            java.lang.Object r1 = r1.getValue()     // Catch: java.lang.Throwable -> L54
            c.t.m.g.a2 r1 = (c.t.m.g.a2) r1     // Catch: java.lang.Throwable -> L54
            if (r1 == 0) goto L32
            r1.e()     // Catch: java.lang.Throwable -> L54
        L32:
            r0.remove()     // Catch: java.lang.Throwable -> L54
            goto L1b
        L36:
            java.util.Map<java.lang.String, c.t.m.g.a2> r0 = r3.b     // Catch: java.lang.Throwable -> L54
            java.lang.Object r0 = r0.get(r4)     // Catch: java.lang.Throwable -> L54
            c.t.m.g.a2 r0 = (c.t.m.g.a2) r0     // Catch: java.lang.Throwable -> L54
            if (r0 == 0) goto L43
            r0.e()     // Catch: java.lang.Throwable -> L54
        L43:
            java.util.Map<java.lang.String, c.t.m.g.a2> r0 = r3.b     // Catch: java.lang.Throwable -> L54
            r0.remove(r4)     // Catch: java.lang.Throwable -> L54
        L48:
            java.util.Map<java.lang.String, c.t.m.g.a2> r0 = r3.b     // Catch: java.lang.Throwable -> L54
            boolean r0 = r0.isEmpty()     // Catch: java.lang.Throwable -> L54
            if (r0 == 0) goto L62
            r3.c()     // Catch: java.lang.Throwable -> L54
            goto L62
        L54:
            r0 = move-exception
            boolean r1 = c.t.m.g.e2.a()     // Catch: java.lang.Throwable -> L93
            if (r1 == 0) goto L62
            java.lang.String r1 = "DataReflowMgr"
            java.lang.String r2 = "unregisterReflow() error."
            c.t.m.g.e2.a(r1, r2, r0)     // Catch: java.lang.Throwable -> L93
        L62:
            java.lang.StringBuilder r0 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L93
            r0.<init>()     // Catch: java.lang.Throwable -> L93
            java.lang.String r1 = "unregisterReflow:"
            r0.append(r1)     // Catch: java.lang.Throwable -> L93
            r0.append(r4)     // Catch: java.lang.Throwable -> L93
            java.lang.String r4 = ", mapSize="
            r0.append(r4)     // Catch: java.lang.Throwable -> L93
            java.util.Map<java.lang.String, c.t.m.g.a2> r4 = r3.b     // Catch: java.lang.Throwable -> L93
            int r4 = r4.size()     // Catch: java.lang.Throwable -> L93
            r0.append(r4)     // Catch: java.lang.Throwable -> L93
            java.lang.String r4 = r0.toString()     // Catch: java.lang.Throwable -> L93
            java.lang.String r0 = "Reflow"
            c.t.m.g.u4.e(r0, r4)     // Catch: java.lang.Throwable -> L93
            boolean r0 = c.t.m.g.e2.a()     // Catch: java.lang.Throwable -> L93
            if (r0 == 0) goto L91
            java.lang.String r0 = "DataReflowMgr"
            c.t.m.g.e2.a(r0, r4)     // Catch: java.lang.Throwable -> L93
        L91:
            monitor-exit(r3)
            return
        L93:
            r4 = move-exception
            monitor-exit(r3)     // Catch: java.lang.Throwable -> L93
            throw r4
        L96:
            monitor-exit(r3)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.v1.b(java.lang.String):void");
    }

    public final void c() {
        if (this.f192c) {
            this.f192c = false;
            try {
                if (e2.a()) {
                    e2.a("DataReflowMgr", "shutdownInner()");
                }
                HandlerThread handlerThreadA = l4.a("tx_loc_reflow");
                if (handlerThreadA != null) {
                    i5.b(handlerThreadA.getLooper().getThread());
                }
                l4.b("tx_loc_reflow");
                this.a.a().unregisterReceiver(this.d);
            } catch (Throwable th) {
                th.printStackTrace();
                if (e2.a()) {
                    e2.a("DataReflowMgr", "shutdownInner() error.", th);
                }
            }
        }
    }

    public final void d() {
        if (this.f192c) {
            return;
        }
        this.f192c = true;
        try {
            if (e2.a()) {
                e2.a("DataReflowMgr", "startInner()");
            }
            i5.a(l4.c("tx_loc_reflow").getLooper().getThread());
            this.a.a().registerReceiver(this.d, new IntentFilter(NetCheckReceiver.netACTION));
        } catch (Throwable th) {
            if (e2.a()) {
                e2.a("DataReflowMgr", "startInner() error.", th);
            }
        }
    }

    public static v1 a() {
        if (e == null) {
            synchronized (v1.class) {
                if (e == null) {
                    e = new v1();
                }
            }
        }
        return e;
    }

    public synchronized void a(x1 x1Var) {
        this.a = x1Var;
        if (e2.a()) {
            e2.a("DataReflowMgr", "init()");
        }
    }

    public synchronized int a(z1 z1Var) {
        int iB;
        iB = b(z1Var);
        StringBuilder sb = new StringBuilder("registerReflow:");
        sb.append(z1Var == null ? "null" : z1Var.m());
        sb.append(", regCode=");
        sb.append(iB);
        sb.append(", mapSize=");
        sb.append(this.b.size());
        String string = sb.toString();
        u4.e("Reflow", string);
        if (e2.a()) {
            e2.a("DataReflowMgr", string);
        }
        return iB;
    }

    public synchronized void a(String str, String str2) {
        if (str == null || str2 == null) {
            return;
        }
        w1 w1VarA = a(str);
        if (w1VarA != null) {
            w1VarA.a(str2);
        }
    }

    public synchronized void a(String str, w1.a aVar, long j) {
        if (e2.a()) {
            e2.a("DataReflowMgr", "forceUpload:" + str + ", " + aVar + ", " + j);
        }
        if ("All".equals(str)) {
            Iterator<String> it = this.b.keySet().iterator();
            while (it.hasNext()) {
                a2 a2Var = this.b.get(it.next());
                if (a2Var != null) {
                    a2Var.a(aVar, j);
                }
            }
        } else {
            w1 w1VarA = a(str);
            if (w1VarA != null) {
                w1VarA.a(aVar, j);
            }
        }
    }

    public synchronized w1 a(String str) {
        return this.b.get(str);
    }

    public synchronized x1 b() {
        return this.a;
    }

    public final int b(z1 z1Var) {
        if (this.a == null) {
            return 1;
        }
        String strM = z1Var == null ? "" : z1Var.m();
        if (b5.a(strM) || "All".equals(strM) || !strM.matches("^[A-Z][a-zA-Z0-9]*$")) {
            return 2;
        }
        if (!z1Var.x()) {
            return 3;
        }
        if (this.b.containsKey(z1Var.m())) {
            return 4;
        }
        try {
            if (this.b.isEmpty()) {
                d();
            }
            z1Var.a = null;
            a2 a2Var = new a2(z1Var);
            HandlerThread handlerThreadA = l4.a("tx_loc_reflow");
            if (handlerThreadA == null) {
                handlerThreadA = l4.c("tx_loc_reflow");
            }
            a2Var.b(handlerThreadA.getLooper());
            a2Var.a(y4.c());
            this.b.put(z1Var.m(), a2Var);
            return 0;
        } catch (Throwable th) {
            if (!e2.a()) {
                return 5;
            }
            e2.a("DataReflowMgr", "register " + z1Var.m() + " error.", th);
            return 5;
        }
    }
}
