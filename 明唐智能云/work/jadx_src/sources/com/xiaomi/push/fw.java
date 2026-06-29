package com.xiaomi.push;

import android.os.SystemClock;
import android.util.Pair;
import com.efs.sdk.base.core.util.NetworkUtil;
import com.xiaomi.push.service.XMPushService;
import com.xiaomi.push.service.bg;
import java.io.Reader;
import java.io.Writer;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes2.dex */
public abstract class fw {
    private static final AtomicInteger a = new AtomicInteger(0);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public static boolean f864a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected fx f867a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected XMPushService f869a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected int f865a = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected long f866a = -1;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    protected volatile long f874b = 0;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    protected volatile long f877c = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private LinkedList<Pair<Integer, Long>> f872a = new LinkedList<>();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final Collection<fz> f871a = new CopyOnWriteArrayList();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected final Map<gb, a> f873a = new ConcurrentHashMap();

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    protected final Map<gb, a> f876b = new ConcurrentHashMap();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected gi f868a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected String f870a = "";

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    protected String f875b = "";
    private int c = 2;
    protected final int b = a.getAndIncrement();
    private long e = 0;
    protected long d = 0;

    public static class a {
        private gb a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private gj f878a;

        public a(gb gbVar, gj gjVar) {
            this.a = gbVar;
            this.f878a = gjVar;
        }

        public void a(fl flVar) {
            this.a.a(flVar);
        }

        public void a(gn gnVar) {
            gj gjVar = this.f878a;
            if (gjVar == null || gjVar.mo555a(gnVar)) {
                this.a.a(gnVar);
            }
        }
    }

    static {
        f864a = false;
        try {
            f864a = Boolean.getBoolean("smack.debugEnabled");
        } catch (Exception unused) {
        }
        gc.m568a();
    }

    protected fw(XMPushService xMPushService, fx fxVar) {
        this.f867a = fxVar;
        this.f869a = xMPushService;
        m562b();
    }

    private String a(int i) {
        return i == 1 ? "connected" : i == 0 ? "connecting" : i == 2 ? NetworkUtil.NETWORK_CLASS_DISCONNECTED : "unknown";
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private void m556a(int i) {
        synchronized (this.f872a) {
            if (i == 1) {
                this.f872a.clear();
            } else {
                this.f872a.add(new Pair<>(Integer.valueOf(i), Long.valueOf(System.currentTimeMillis())));
                if (this.f872a.size() > 6) {
                    this.f872a.remove(0);
                }
            }
        }
    }

    public int a() {
        return this.f865a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public long m557a() {
        return this.f877c;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public fx m558a() {
        return this.f867a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String mo559a() {
        return this.f867a.c();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    protected Map<gb, a> m560a() {
        return this.f873a;
    }

    public void a(int i, int i2, Exception exc) {
        int i3 = this.c;
        if (i != i3) {
            com.xiaomi.channel.commonutils.logger.b.m235a(String.format("update the connection status. %1$s -> %2$s : %3$s ", a(i3), a(i), com.xiaomi.push.service.bk.a(i2)));
        }
        if (bj.b(this.f869a)) {
            m556a(i);
        }
        if (i == 1) {
            this.f869a.a(10);
            if (this.c != 0) {
                com.xiaomi.channel.commonutils.logger.b.m235a("try set connected while not connecting.");
            }
            this.c = i;
            Iterator<fz> it = this.f871a.iterator();
            while (it.hasNext()) {
                it.next().b(this);
            }
            return;
        }
        if (i == 0) {
            if (this.c != 2) {
                com.xiaomi.channel.commonutils.logger.b.m235a("try set connecting while not disconnected.");
            }
            this.c = i;
            Iterator<fz> it2 = this.f871a.iterator();
            while (it2.hasNext()) {
                it2.next().a(this);
            }
            return;
        }
        if (i == 2) {
            this.f869a.a(10);
            int i4 = this.c;
            if (i4 == 0) {
                Iterator<fz> it3 = this.f871a.iterator();
                while (it3.hasNext()) {
                    it3.next().a(this, exc == null ? new CancellationException("disconnect while connecting") : exc);
                }
            } else if (i4 == 1) {
                Iterator<fz> it4 = this.f871a.iterator();
                while (it4.hasNext()) {
                    it4.next().a(this, i2, exc);
                }
            }
            this.c = i;
        }
    }

    public void a(fz fzVar) {
        if (fzVar == null || this.f871a.contains(fzVar)) {
            return;
        }
        this.f871a.add(fzVar);
    }

    public void a(gb gbVar, gj gjVar) {
        if (gbVar == null) {
            throw new NullPointerException("Packet listener is null.");
        }
        this.f873a.put(gbVar, new a(gbVar, gjVar));
    }

    public abstract void a(gn gnVar);

    public abstract void a(bg.b bVar);

    public synchronized void a(String str) {
        if (this.c == 0) {
            com.xiaomi.channel.commonutils.logger.b.m235a("setChallenge hash = " + bo.a(str).substring(0, 8));
            this.f870a = str;
            a(1, 0, null);
        } else {
            com.xiaomi.channel.commonutils.logger.b.m235a("ignore setChallenge because connection was disconnected");
        }
    }

    public abstract void a(String str, String str2);

    public abstract void a(fl[] flVarArr);

    /* JADX INFO: renamed from: a */
    public boolean mo551a() {
        return false;
    }

    public synchronized boolean a(long j) {
        return this.e >= j;
    }

    public int b() {
        return this.c;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public String m561b() {
        return this.f867a.b();
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    protected void m562b() {
        String property;
        if (this.f867a.m566a() && this.f868a == null) {
            Class<?> cls = null;
            try {
                property = System.getProperty("smack.debuggerClass");
            } catch (Throwable unused) {
                property = null;
            }
            if (property != null) {
                try {
                    cls = Class.forName(property);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            if (cls == null) {
                this.f868a = new fu(this);
                return;
            }
            try {
                this.f868a = (gi) cls.getConstructor(fw.class, Writer.class, Reader.class).newInstance(this);
            } catch (Exception e2) {
                throw new IllegalArgumentException("Can't initialize the configured debugger!", e2);
            }
        }
    }

    public abstract void b(int i, Exception exc);

    public abstract void b(fl flVar);

    public void b(fz fzVar) {
        this.f871a.remove(fzVar);
    }

    public void b(gb gbVar, gj gjVar) {
        if (gbVar == null) {
            throw new NullPointerException("Packet listener is null.");
        }
        this.f876b.put(gbVar, new a(gbVar, gjVar));
    }

    public abstract void b(boolean z);

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m563b() {
        return this.c == 0;
    }

    public synchronized void c() {
        this.e = SystemClock.elapsedRealtime();
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m564c() {
        return this.c == 1;
    }

    public void d() {
        synchronized (this.f872a) {
            this.f872a.clear();
        }
    }
}
