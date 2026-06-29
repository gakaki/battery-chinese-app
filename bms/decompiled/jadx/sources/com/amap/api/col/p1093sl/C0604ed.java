package com.amap.api.col.p1093sl;

import android.util.Log;
import com.taobao.weex.p023el.parse.Operators;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ed */
/* JADX INFO: compiled from: OverlayerStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0604ed implements InterfaceC0602eb {

    /* JADX INFO: renamed from: a */
    private static Map<String, a> f753a = new ConcurrentHashMap();

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ed$a */
    /* JADX INFO: compiled from: OverlayerStrategy.java */
    class a {

        /* JADX INFO: renamed from: a */
        String f754a;

        /* JADX INFO: renamed from: b */
        String f755b;

        /* JADX INFO: renamed from: c */
        int f756c;

        /* JADX INFO: renamed from: d */
        final AtomicInteger f757d = new AtomicInteger(0);

        public a(int i, String str, String str2) {
            this.f754a = str;
            this.f755b = str2;
            this.f756c = i;
        }

        /* JADX INFO: renamed from: a */
        public final int m1624a() {
            return this.f757d.incrementAndGet();
        }
    }

    /* JADX INFO: renamed from: b */
    private static String m1622b(int i, String str, String str2) {
        StringBuilder sb = new StringBuilder();
        sb.append(i);
        if (str == null) {
            str = "";
        }
        sb.append(str);
        if (str2 == null) {
            str2 = "";
        }
        sb.append(str2);
        return sb.toString();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0602eb
    /* JADX INFO: renamed from: a */
    public final void mo1620a(int i, String str, String str2) {
        try {
            String strM1622b = m1622b(i, str, str2);
            a aVar = f753a.get(strM1622b);
            if (aVar == null) {
                aVar = new a(i, str, str2);
                f753a.put(strM1622b, aVar);
            }
            if (aVar.m1624a() > 100) {
                m1621a(aVar.f756c, aVar.f754a, aVar.f755b, aVar.f757d.get());
                f753a.remove(strM1622b);
            }
        } catch (Throwable unused) {
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0602eb
    /* JADX INFO: renamed from: a */
    public final void mo1619a() {
        try {
            Iterator<Map.Entry<String, a>> it = f753a.entrySet().iterator();
            while (it.hasNext()) {
                a value = it.next().getValue();
                if (value != null) {
                    m1621a(value.f756c, value.f754a, value.f755b, value.f757d.get());
                }
            }
            f753a.clear();
            C0740je.m2757a(C0598dy.m1529a()).m2777a();
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1621a(int i, String str, String str2, int i2) {
        if (i == 0) {
            C0740je.m2757a(C0598dy.m1529a()).m2779a(C0739jd.m2745a(str, str2 + " counter " + i2));
        } else {
            C0740je.m2757a(C0598dy.m1529a()).m2779a(C0739jd.m2745a(str, str2 + " counter " + i2));
        }
        if (C0599dz.f716b) {
            m1623c(i, str, str2 + " counter " + i2);
        }
    }

    /* JADX INFO: renamed from: c */
    private static void m1623c(int i, String str, String str2) {
        if (i == 0) {
            Log.i("linklog", str + Operators.SPACE_STR + str2);
            return;
        }
        Log.e("linklog", str + Operators.SPACE_STR + str2);
    }
}
