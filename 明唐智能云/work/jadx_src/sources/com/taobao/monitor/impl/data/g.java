package com.taobao.monitor.impl.data;

import android.view.View;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedList;
import java.util.List;
import java.util.Queue;

/* JADX INFO: compiled from: LineTreeCalculator.java */
/* JADX INFO: loaded from: classes2.dex */
public class g {
    private static final boolean g = Boolean.TRUE.booleanValue();
    private static final boolean h = Boolean.FALSE.booleanValue();
    private final int padding;

    public g(int i) {
        this.padding = i;
    }

    public float a(View view, List<k> list, View view2) {
        float fA = 0.0f;
        if (list != null && list.size() != 0) {
            int[] iArrM226a = l.m226a(view, view2);
            int iMax = Math.max(0, iArrM226a[1]);
            int iMin = Math.min(l.h, iArrM226a[1] + view.getHeight());
            int iMax2 = Math.max(0, iArrM226a[0]);
            int iMin2 = Math.min(l.g, iArrM226a[0] + view.getWidth());
            int i = iMin2 - iMax2;
            if (i <= 0) {
                i = 0;
            }
            int i2 = iMin - iMax;
            int i3 = i * (i2 > 0 ? i2 : 0);
            if (i3 == 0) {
                return 0.0f;
            }
            List<a> listA = a(iMax, iMin, iMax2, iMin2, list);
            if (listA.size() == 0) {
                return 0.0f;
            }
            Collections.sort(listA, new b());
            fA = (a(iMax, iMin, listA) * 1.0f) / i3;
            for (a aVar : listA) {
                if (aVar != null) {
                    aVar.recycle();
                }
            }
        }
        return fA;
    }

    private int a(int i, int i2, List<a> list) {
        int i3 = 0;
        c cVar = new c(0, i, i2);
        int i4 = 0;
        for (a aVar : list) {
            if (aVar.x > i4) {
                if (cVar.e > 1) {
                    i3 += (aVar.x - i4) * (cVar.e - 1);
                }
                i4 = aVar.x;
            }
            a(cVar, aVar, aVar.direction == 0 ? g : h);
        }
        return i3;
    }

    private List<a> a(int i, int i2, int i3, int i4, List<k> list) {
        ArrayList arrayList = new ArrayList();
        for (k kVar : list) {
            int iMax = Math.max(i, kVar.top - this.padding);
            int iMin = Math.min(i2, kVar.bottom + this.padding);
            if (iMax <= iMin) {
                a aVarA = a.a(kVar.left - this.padding >= i3 ? kVar.left - this.padding : i3, iMax, iMin);
                aVarA.direction = 0;
                int i5 = kVar.right + this.padding;
                if (i5 > i4) {
                    i5 = i4;
                }
                a aVarA2 = a.a(i5, iMax, iMin);
                aVarA2.direction = 1;
                arrayList.add(aVarA);
                arrayList.add(aVarA2);
            }
        }
        return arrayList;
    }

    private void a(c cVar, a aVar, boolean z) {
        int i = cVar.start;
        int i2 = cVar.end;
        if (aVar.start <= i && aVar.end >= i2) {
            if (z) {
                cVar.count++;
            } else {
                cVar.count--;
            }
            if (cVar.a != null) {
                a(cVar.a, aVar, z);
            }
            if (cVar.b != null) {
                a(cVar.b, aVar, z);
            }
            if (cVar.count > 0) {
                cVar.e = (i2 - i) + 1;
                return;
            }
            cVar.e = 0;
            if (cVar.a != null) {
                cVar.e += cVar.a.e;
            }
            if (cVar.b != null) {
                cVar.e += cVar.b.e;
                return;
            }
            return;
        }
        int i3 = (i + i2) / 2;
        if (i3 >= aVar.start) {
            if (cVar.a == null) {
                cVar.a = new c(cVar.count, cVar.start, i3);
            }
            a(cVar.a, aVar, z);
        }
        if (i3 < aVar.end) {
            if (cVar.b == null) {
                cVar.b = new c(cVar.count, i3 + 1, cVar.end);
            }
            a(cVar.b, aVar, z);
        }
        cVar.count = a(cVar);
        if (cVar.count > 0) {
            cVar.e = (i2 - i) + 1;
            return;
        }
        cVar.e = 0;
        if (cVar.a != null) {
            cVar.e += cVar.a.e;
        }
        if (cVar.b != null) {
            cVar.e += cVar.b.e;
        }
    }

    private int a(c cVar) {
        c cVar2 = cVar.a;
        c cVar3 = cVar.b;
        return Math.min(cVar2 == null ? cVar.count : cVar2.count, cVar3 == null ? cVar.count : cVar3.count);
    }

    /* JADX INFO: compiled from: LineTreeCalculator.java */
    private static class a {
        private static Queue<a> a = new LinkedList();
        int direction;
        int end;
        int start;
        int x;

        private a() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static a a(int i, int i2, int i3) {
            a aVarPoll = a.poll();
            if (aVarPoll == null) {
                aVarPoll = new a();
            }
            aVarPoll.x = i;
            aVarPoll.start = i2;
            aVarPoll.end = i3;
            return aVarPoll;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void recycle() {
            if (a.size() < 100) {
                a.add(this);
            }
        }
    }

    /* JADX INFO: compiled from: LineTreeCalculator.java */
    private static class b implements Comparator<a> {
        private b() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(a aVar, a aVar2) {
            if (aVar.x < aVar2.x) {
                return -1;
            }
            if (aVar.x == aVar2.x) {
                if (aVar.direction == aVar2.direction) {
                    return 0;
                }
                if (aVar.direction == 0) {
                    return -1;
                }
            }
            return 1;
        }
    }

    /* JADX INFO: compiled from: LineTreeCalculator.java */
    private static class c {
        c a = null;
        c b = null;
        int count;
        int e;
        int end;
        int start;

        c(int i, int i2, int i3) {
            if (i > 0) {
                this.e = (i3 - i2) + 1;
            }
            this.count = i;
            this.start = i2;
            this.end = i3;
        }
    }
}
