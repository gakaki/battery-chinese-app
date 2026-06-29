package com.amap.api.col.p1093sl;

import com.amap.api.services.core.AMapException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mn */
/* JADX INFO: compiled from: WifiCollector.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0830mn {

    /* JADX INFO: renamed from: b */
    private C0861nr f2547b;

    /* JADX INFO: renamed from: a */
    private List<C0862ns> f2546a = new ArrayList();

    /* JADX INFO: renamed from: c */
    private ArrayList<C0862ns> f2548c = new ArrayList<>();

    /* JADX INFO: renamed from: a */
    final List<C0862ns> m3373a(C0861nr c0861nr, List<C0862ns> list, boolean z, long j, long j2) {
        if (!m3372b(c0861nr, list, z, j, j2)) {
            return null;
        }
        m3371b(this.f2548c, list);
        this.f2546a.clear();
        this.f2546a.addAll(list);
        this.f2547b = c0861nr;
        return this.f2548c;
    }

    /* JADX INFO: renamed from: b */
    private boolean m3372b(C0861nr c0861nr, List<C0862ns> list, boolean z, long j, long j2) {
        if (!z || !m3368a(c0861nr, j, j2) || list == null || list.size() <= 0) {
            return false;
        }
        if (this.f2547b == null) {
            return true;
        }
        boolean zM3367a = m3367a(c0861nr);
        return !zM3367a ? true ^ m3369a(list, this.f2546a) : zM3367a;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m3368a(C0861nr c0861nr, long j, long j2) {
        return j > 0 && j2 - j < ((long) ((c0861nr.f2607g > 10.0f ? 1 : (c0861nr.f2607g == 10.0f ? 0 : -1)) >= 0 ? AMapException.CODE_AMAP_SERVICE_TABLEID_NOT_EXIST : 3500));
    }

    /* JADX INFO: renamed from: a */
    private boolean m3367a(C0861nr c0861nr) {
        float f = 10.0f;
        if (c0861nr.f2607g > 10.0f) {
            f = 200.0f;
        } else if (c0861nr.f2607g > 2.0f) {
            f = 50.0f;
        }
        return c0861nr.m3538a(this.f2547b) > ((double) f);
    }

    /* JADX INFO: renamed from: a */
    private static boolean m3369a(List<C0862ns> list, List<C0862ns> list2) {
        if (list != null && list2 != null) {
            int size = list.size();
            int size2 = list2.size();
            int i = size + size2;
            if (size <= size2) {
                list2 = list;
                list = list2;
            }
            HashMap map = new HashMap(list.size());
            Iterator<C0862ns> it = list.iterator();
            while (it.hasNext()) {
                map.put(Long.valueOf(it.next().f2613a), 1);
            }
            Iterator<C0862ns> it2 = list2.iterator();
            int i2 = 0;
            while (it2.hasNext()) {
                if (((Integer) map.get(Long.valueOf(it2.next().f2613a))) != null) {
                    i2++;
                }
            }
            double d = i2;
            Double.isNaN(d);
            double d2 = d * 2.0d;
            double d3 = i;
            Double.isNaN(d3);
            if (d2 >= d3 * 0.5d) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    private void m3371b(List<C0862ns> list, List<C0862ns> list2) {
        list.clear();
        if (list2 != null) {
            List<C0862ns> listM3370b = m3370b(m3366a(list2));
            int size = listM3370b.size();
            if (size > 40) {
                size = 40;
            }
            for (int i = 0; i < size; i++) {
                list.add(listM3370b.get(i));
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static List<C0862ns> m3366a(List<C0862ns> list) {
        ArrayList arrayList = new ArrayList();
        HashMap map = new HashMap();
        for (int i = 0; i < list.size(); i++) {
            C0862ns c0862ns = list.get(i);
            map.put(Integer.valueOf(c0862ns.f2615c), c0862ns);
        }
        arrayList.addAll(map.values());
        return arrayList;
    }

    /* JADX INFO: renamed from: b */
    private List<C0862ns> m3370b(List<C0862ns> list) {
        Collections.sort(list, new Comparator<C0862ns>() { // from class: com.amap.api.col.3sl.mn.1
            @Override // java.util.Comparator
            public final /* synthetic */ int compare(C0862ns c0862ns, C0862ns c0862ns2) {
                return m3374a(c0862ns, c0862ns2);
            }

            /* JADX INFO: renamed from: a */
            private static int m3374a(C0862ns c0862ns, C0862ns c0862ns2) {
                return c0862ns2.f2615c - c0862ns.f2615c;
            }
        });
        return list;
    }
}
