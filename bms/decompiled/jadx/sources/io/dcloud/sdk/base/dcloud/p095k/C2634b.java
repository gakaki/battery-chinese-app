package io.dcloud.sdk.base.dcloud.p095k;

import android.content.Context;
import io.dcloud.p058h.p059a.p064e.C2478f;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.k.b */
/* JADX INFO: loaded from: classes.dex */
public class C2634b {

    /* JADX INFO: renamed from: a */
    private static C2634b f7033a;

    /* JADX INFO: renamed from: b */
    private static List<RunnableC2633a> f7034b = new ArrayList();

    private C2634b() {
    }

    /* JADX INFO: renamed from: a */
    public List<RunnableC2633a> m7345a() {
        return f7034b;
    }

    /* JADX INFO: renamed from: b */
    public void m7347b(RunnableC2633a runnableC2633a) {
        f7034b.remove(runnableC2633a);
    }

    /* JADX INFO: renamed from: a */
    public static C2634b m7344a(Context context) {
        if (f7033a == null) {
            synchronized (C2634b.class) {
                if (f7033a == null) {
                    f7033a = new C2634b();
                }
            }
        }
        return f7033a;
    }

    /* JADX INFO: renamed from: a */
    public void m7346a(RunnableC2633a runnableC2633a) {
        f7034b.add(runnableC2633a);
        C2478f.m6557a().m6558a(runnableC2633a);
    }
}
