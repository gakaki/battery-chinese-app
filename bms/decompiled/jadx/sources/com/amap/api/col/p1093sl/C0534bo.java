package com.amap.api.col.p1093sl;

import android.content.Context;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bo */
/* JADX INFO: compiled from: OfflineDBOperation.java */
/* JADX INFO: loaded from: classes.dex */
public class C0534bo {

    /* JADX INFO: renamed from: a */
    private static volatile C0534bo f448a;

    /* JADX INFO: renamed from: b */
    private static C0769kg f449b;

    /* JADX INFO: renamed from: c */
    private Context f450c;

    /* JADX INFO: renamed from: a */
    public static C0534bo m1143a(Context context) {
        if (f448a == null) {
            synchronized (C0534bo.class) {
                if (f448a == null) {
                    f448a = new C0534bo(context);
                }
            }
        }
        return f448a;
    }

    private C0534bo(Context context) {
        this.f450c = context;
        f449b = m1147b(context);
    }

    /* JADX INFO: renamed from: b */
    private static C0769kg m1147b(Context context) {
        try {
            return new C0769kg(context, C0533bn.m1138a());
        } catch (Throwable th) {
            C0759jx.m2895c(th, "OfflineDB", "getDB");
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private boolean m1148b() {
        if (f449b == null) {
            f449b = m1147b(this.f450c);
        }
        return f449b != null;
    }

    /* JADX INFO: renamed from: a */
    public final ArrayList<C0529bj> m1150a() {
        ArrayList<C0529bj> arrayList = new ArrayList<>();
        if (!m1148b()) {
            return arrayList;
        }
        Iterator it = f449b.m2972b("", C0529bj.class).iterator();
        while (it.hasNext()) {
            arrayList.add((C0529bj) it.next());
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    public final synchronized C0529bj m1149a(String str) {
        if (!m1148b()) {
            return null;
        }
        List listM2972b = f449b.m2972b(C0529bj.m1128e(str), C0529bj.class);
        if (listM2972b.size() <= 0) {
            return null;
        }
        return (C0529bj) listM2972b.get(0);
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m1151a(C0529bj c0529bj) {
        if (m1148b()) {
            f449b.m2969a(c0529bj, C0529bj.m1129f(c0529bj.m1137h()));
            m1146a(c0529bj.m1134e(), c0529bj.m1121a());
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1146a(String str, String str2) {
        if (str2 == null || str2.length() <= 0) {
            return;
        }
        String strM1126a = C0531bl.m1126a(str);
        if (f449b.m2972b(strM1126a, C0531bl.class).size() > 0) {
            f449b.m2970a(strM1126a, C0531bl.class);
        }
        String[] strArrSplit = str2.split(";");
        ArrayList arrayList = new ArrayList();
        for (String str3 : strArrSplit) {
            arrayList.add(new C0531bl(str, str3));
        }
        f449b.m2971a((List) arrayList);
    }

    /* JADX INFO: renamed from: b */
    public final synchronized List<String> m1153b(String str) {
        ArrayList arrayList = new ArrayList();
        if (!m1148b()) {
            return arrayList;
        }
        arrayList.addAll(m1144a((List<C0531bl>) f449b.m2972b(C0531bl.m1126a(str), C0531bl.class)));
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    private static List<String> m1144a(List<C0531bl> list) {
        ArrayList arrayList = new ArrayList();
        if (list.size() > 0) {
            Iterator<C0531bl> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().m1127a());
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: c */
    public final synchronized void m1155c(String str) {
        if (m1148b()) {
            f449b.m2970a(C0532bm.m1128e(str), C0532bm.class);
            f449b.m2970a(C0531bl.m1126a(str), C0531bl.class);
            f449b.m2970a(C0530bk.m1125a(str), C0530bk.class);
        }
    }

    /* JADX INFO: renamed from: b */
    public final synchronized void m1154b(C0529bj c0529bj) {
        if (m1148b()) {
            f449b.m2970a(C0532bm.m1129f(c0529bj.m1137h()), C0532bm.class);
            f449b.m2970a(C0531bl.m1126a(c0529bj.m1134e()), C0531bl.class);
            f449b.m2970a(C0530bk.m1125a(c0529bj.m1134e()), C0530bk.class);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1152a(String str, int i, long j, long j2, long j3) {
        if (m1148b()) {
            m1145a(str, i, j, new long[]{j2, 0, 0, 0, 0}, new long[]{j3, 0, 0, 0, 0});
        }
    }

    /* JADX INFO: renamed from: a */
    private synchronized void m1145a(String str, int i, long j, long[] jArr, long[] jArr2) {
        if (m1148b()) {
            f449b.m2969a(new C0530bk(str, j, i, jArr[0], jArr2[0]), C0530bk.m1125a(str));
        }
    }

    /* JADX INFO: renamed from: d */
    public final synchronized String m1156d(String str) {
        if (!m1148b()) {
            return null;
        }
        List listM2972b = f449b.m2972b(C0532bm.m1129f(str), C0532bm.class);
        return listM2972b.size() > 0 ? ((C0532bm) listM2972b.get(0)).m1132d() : null;
    }
}
