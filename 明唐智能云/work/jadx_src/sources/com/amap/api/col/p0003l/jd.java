package com.amap.api.col.p0003l;

import com.amap.api.col.p0003l.jc;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: ThreadPool.java */
/* JADX INFO: loaded from: classes.dex */
public final class jd extends jf {
    private static jd c = new jd(new jc.a().a("amap-global-threadPool").b());

    public static jd a() {
        return c;
    }

    public static jd a(jc jcVar) {
        return new jd(jcVar);
    }

    private jd(jc jcVar) {
        try {
            this.a = new ThreadPoolExecutor(jcVar.a(), jcVar.b(), jcVar.d(), TimeUnit.SECONDS, jcVar.c(), jcVar);
            this.a.allowCoreThreadTimeOut(true);
        } catch (Throwable th) {
            gy.b(th, "TPool", "ThreadPool");
            th.printStackTrace();
        }
    }

    @Deprecated
    public static synchronized jd b() {
        if (c == null) {
            c = new jd(new jc.a().b());
        }
        return c;
    }

    @Deprecated
    public static jd c() {
        return new jd(new jc.a().b());
    }
}
