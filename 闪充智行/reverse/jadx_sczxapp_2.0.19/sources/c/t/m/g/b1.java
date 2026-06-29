package c.t.m.g;

import android.content.Context;
import android.text.TextUtils;
import c.t.m.g.d1;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class b1 implements d1.b {
    public static volatile String d = "";
    public static volatile boolean e = false;
    public Context a = x3.a();
    public d1 b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a1 f78c;

    /* JADX INFO: compiled from: TML */
    public class a implements Runnable {

        /* JADX INFO: renamed from: c.t.m.g.b1$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: TML */
        public class C0008a implements a1 {
            public C0008a(a aVar) {
            }

            @Override // c.t.m.g.a1
            public void a(String str) {
                if (b5.a(str)) {
                    return;
                }
                if (!b1.d.equals(str)) {
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    u4.d("LOG", "update oaid," + b1.d + "," + str + "," + jCurrentTimeMillis);
                    f5.b(f5.a(), "loc_id_oaid", str);
                    f5.b(f5.a(), "loc_id_oaid_time", Long.valueOf(jCurrentTimeMillis));
                    String unused = b1.d = str;
                }
                u4.a("OaidTool", "getOaid, " + b1.d + ", " + str);
            }
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                new b1(new C0008a(this));
            } catch (Throwable th) {
                u4.a("OaidTool", "getOaid error.", th);
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b extends r4 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Runnable f79c;

        public b(Runnable runnable) {
            this.f79c = runnable;
        }

        @Override // c.t.m.g.r4
        public void c() {
            ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
            Future<?> futureSubmit = executorServiceNewSingleThreadExecutor.submit(this.f79c);
            u4.a("OaidTool", "run submit.");
            try {
                executorServiceNewSingleThreadExecutor.shutdown();
                if (executorServiceNewSingleThreadExecutor.awaitTermination(15L, TimeUnit.SECONDS)) {
                    u4.a("OaidTool", "run finished.");
                } else {
                    u4.d("LOG", "get oaid terminated.");
                    if (!futureSubmit.isDone()) {
                        futureSubmit.cancel(true);
                    }
                }
            } catch (Throwable th) {
                u4.a("OaidTool", "", th);
            }
            u4.a("OaidTool", "run submit finish.");
        }
    }

    public b1(a1 a1Var) {
        this.f78c = a1Var;
        u4.a("OaidTool", "OaidTool in.");
        d1 d1Var = new d1(this);
        this.b = d1Var;
        d1Var.a(this.a);
    }

    public static synchronized String b() {
        if (TextUtils.isEmpty(d)) {
            d = f5.a(f5.a(), "loc_id_oaid", "");
        }
        boolean z = x3.a() == null || !"com.tencent.map".equals(g5.o());
        if (!e && z) {
            e = true;
            b bVar = new b(new a());
            long jCurrentTimeMillis = System.currentTimeMillis();
            long jLongValue = ((Long) f5.a(f5.a(), "loc_id_oaid_time", (Object) 0L)).longValue();
            if (!g5.s() && Math.abs(jCurrentTimeMillis - jLongValue) >= 432000000) {
                h5.a(bVar);
            }
        }
        return g5.a(d);
    }

    @Override // c.t.m.g.d1.b
    public void a(String str, boolean z) {
        u4.a("OaidTool", "OnIdsAvalid====> " + str);
        a1 a1Var = this.f78c;
        if (a1Var != null) {
            if (!z) {
                str = null;
            }
            a1Var.a(str);
            return;
        }
        u4.b("OaidTool", "OnIdsAvalid====> listener null");
    }
}
