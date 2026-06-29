package com.g.gysdk.a;

import com.g.gysdk.GyErrorCode;
import com.g.gysdk.a.ae;
import com.g.gysdk.a.ag;
import com.g.gysdk.a.aq;
import com.g.gysdk.a.d;
import com.taobao.weex.el.parse.Operators;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public abstract class o {
    protected final ax a;
    private final String e;
    private volatile w g;
    private long h;
    private boolean i;
    private String j;
    protected volatile String b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected volatile String f443c = "";
    private final AtomicInteger f = new AtomicInteger(0);
    protected boolean d = false;

    interface a {
        void a(v vVar);
    }

    interface b {
        void a(w wVar);
    }

    interface c {
        void a(x xVar);
    }

    interface d {
        void a(y yVar);
    }

    protected o(ax axVar) {
        this.a = axVar;
        this.e = "ELogin_" + axVar.f + "_INIT";
    }

    public String a() {
        String str;
        StringBuilder sb = new StringBuilder();
        sb.append(this.f.get());
        sb.append(Operators.SUB);
        sb.append(this.i);
        sb.append(Operators.SUB);
        sb.append(this.h);
        if (this.j != null) {
            str = Operators.SUB + this.j;
        } else {
            str = "";
        }
        sb.append(str);
        return sb.toString();
    }

    abstract void a(int i, a aVar);

    abstract void a(int i, b bVar);

    final void a(ae.a aVar) {
        StringBuilder sb;
        String string;
        if (this.f.compareAndSet(0, 1)) {
            this.i = aVar.a;
            this.a.i = aVar.b;
            long jCurrentTimeMillis = System.currentTimeMillis();
            String str = this.a.f;
            ap.a("ELogin_" + str + "_" + this.a.i + " init with: " + aVar);
            this.b = (String) aVar.first;
            this.f443c = (String) aVar.second;
            try {
                b();
                this.f.set(2);
                this.h = System.currentTimeMillis() - jCurrentTimeMillis;
                ap.a("ELogin_" + str + " init success");
                if (t.b && com.g.gysdk.a.d.j) {
                    int iA = this.a.a();
                    if (iA > 0) {
                        w wVarA = w.a(iA, this.a.i);
                        if (wVarA == null) {
                            sb = new StringBuilder("ELogin_");
                            sb.append(str);
                            sb.append(" do not have preLogin db cache");
                        } else {
                            boolean zK = wVarA.k();
                            if (zK) {
                                this.g = wVarA;
                            }
                            string = "ELogin_" + str + " get preLogin cache from db, number=" + wVarA.i() + ", isValid=" + zK;
                            ap.a(string);
                        }
                    } else {
                        sb = new StringBuilder("ELogin_");
                        sb.append(str);
                        sb.append(" do not support prelogin db cache");
                    }
                    string = sb.toString();
                    ap.a(string);
                }
            } finally {
                try {
                } finally {
                }
            }
        }
    }

    public void a(w wVar) {
        String str;
        this.g = wVar;
        int iA = this.a.a();
        if (!t.b || iA <= 0) {
            return;
        }
        w.a(iA, wVar);
        if (wVar == null) {
            str = "ELogin_" + this.a.f + " clear preLogin cache";
        } else {
            str = "ELogin_" + this.a.f + " save preLogin cache to db, number=" + wVar.i();
        }
        ap.a(str);
    }

    abstract void a(String str, int i, c cVar);

    void a(final String str, final String str2, final String str3, int i, final d dVar) {
        if (str2 == null || str3 == null) {
            dVar.a(new y(this.a, "校验-未取token", 0L, null));
        } else {
            final long jCurrentTimeMillis = System.currentTimeMillis();
            aq.a(aq.b.Work, new Runnable() { // from class: com.g.gysdk.a.o.1
                @Override // java.lang.Runnable
                public void run() {
                    ag.b bVarA = ag.a(str3, str, o.this.a, str2);
                    y yVar = new y(o.this.a, bVarA != null ? bVarA.g() : "校验-网络请求错误", jCurrentTimeMillis, str2);
                    yVar.a((bVarA == null || bVarA.e() != 20000) ? GyErrorCode.SERVER_RETURN_ERROR : GyErrorCode.SUCCESS);
                    dVar.a(yVar);
                }
            });
        }
    }

    void a(boolean z) {
        this.d = z;
    }

    abstract void b();

    public final int c() {
        return this.f.get();
    }

    public String d() {
        return this.e;
    }

    public w e() {
        return this.g;
    }

    boolean f() {
        if (com.g.gysdk.a.d.a(d.a.DEBUG_UI)) {
            return true;
        }
        w wVarE = e();
        if (wVarE != null && wVarE.k()) {
            return true;
        }
        ap.a("isPreLoginValid no cache or expired or system Time error");
        return false;
    }
}
