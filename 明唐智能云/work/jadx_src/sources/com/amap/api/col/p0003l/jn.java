package com.amap.api.col.p0003l;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: WifiCollector.java */
/* JADX INFO: loaded from: classes.dex */
public final class jn {
    private kr b;
    private List<ks> a = new ArrayList();
    private ArrayList<ks> c = new ArrayList<>();

    final List<ks> a(kr krVar, List<ks> list, boolean z, long j, long j2) {
        if (!b(krVar, list, z, j, j2)) {
            return null;
        }
        b(this.c, list);
        this.a.clear();
        this.a.addAll(list);
        this.b = krVar;
        return this.c;
    }

    private boolean b(kr krVar, List<ks> list, boolean z, long j, long j2) {
        if (!z || !a(krVar, j, j2) || list == null || list.size() <= 0) {
            return false;
        }
        if (this.b == null) {
            return true;
        }
        boolean zA = a(krVar);
        return !zA ? !a(list, this.a) : zA;
    }

    private static boolean a(kr krVar, long j, long j2) {
        return j > 0 && j2 - j < ((long) ((krVar.g > 10.0f ? 1 : (krVar.g == 10.0f ? 0 : -1)) >= 0 ? 2000 : 3500));
    }

    private boolean a(kr krVar) {
        float f = 10.0f;
        if (krVar.g > 10.0f) {
            f = 200.0f;
        } else if (krVar.g > 2.0f) {
            f = 50.0f;
        }
        return krVar.a(this.b) > ((double) f);
    }

    private static boolean a(List<ks> list, List<ks> list2) {
        if (list != null && list2 != null) {
            int size = list.size();
            int size2 = list2.size();
            int i = size + size2;
            if (size <= size2) {
                list2 = list;
                list = list2;
            }
            HashMap map = new HashMap(list.size());
            Iterator<ks> it = list.iterator();
            while (it.hasNext()) {
                map.put(Long.valueOf(it.next().a), 1);
            }
            Iterator<ks> it2 = list2.iterator();
            int i2 = 0;
            while (it2.hasNext()) {
                if (((Integer) map.get(Long.valueOf(it2.next().a))) != null) {
                    i2++;
                }
            }
            if (((double) i2) * 2.0d >= ((double) i) * 0.5d) {
                return true;
            }
        }
        return false;
    }

    private void b(List<ks> list, List<ks> list2) {
        list.clear();
        if (list2 != null) {
            List<ks> listB = b(a(list2));
            int size = listB.size();
            if (size > 40) {
                size = 40;
            }
            for (int i = 0; i < size; i++) {
                list.add(listB.get(i));
            }
        }
    }

    private static List<ks> a(List<ks> list) {
        ArrayList arrayList = new ArrayList();
        HashMap map = new HashMap();
        for (int i = 0; i < list.size(); i++) {
            ks ksVar = list.get(i);
            map.put(Integer.valueOf(ksVar.c), ksVar);
        }
        arrayList.addAll(map.values());
        return arrayList;
    }

    private List<ks> b(List<ks> list) {
        Collections.sort(list, new Comparator<ks>() { // from class: com.amap.api.col.3l.jn.1
            @Override // java.util.Comparator
            public final /* synthetic */ int compare(ks ksVar, ks ksVar2) {
                return a(ksVar, ksVar2);
            }

            private static int a(ks ksVar, ks ksVar2) {
                return ksVar2.c - ksVar.c;
            }
        });
        return list;
    }
}
