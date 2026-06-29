package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.maps.model.LatLng;
import com.taobao.weex.p023el.parse.Operators;
import java.lang.ref.WeakReference;
import java.util.Hashtable;
import java.util.Iterator;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dm */
/* JADX INFO: compiled from: InfoCollectUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class C0586dm {

    /* JADX INFO: renamed from: a */
    private static boolean f678a = false;

    /* JADX INFO: renamed from: d */
    private static volatile C0586dm f679d;

    /* JADX INFO: renamed from: b */
    private Hashtable<String, String> f680b = new Hashtable<>();

    /* JADX INFO: renamed from: c */
    private WeakReference<Context> f681c = null;

    /* JADX INFO: renamed from: a */
    public static void m1435a(boolean z) {
        f678a = z;
    }

    /* JADX INFO: renamed from: c */
    public static boolean m1437c() {
        return f678a;
    }

    private C0586dm() {
    }

    /* JADX INFO: renamed from: a */
    public static C0586dm m1433a() {
        if (f679d == null) {
            synchronized (C0586dm.class) {
                if (f679d == null) {
                    f679d = new C0586dm();
                }
            }
        }
        return f679d;
    }

    /* JADX INFO: renamed from: b */
    public static void m1436b() {
        if (f679d != null) {
            if (f679d.f680b != null && f679d.f680b.size() > 0) {
                synchronized (f679d.f680b) {
                    f679d.m1438d();
                    if (f679d.f681c != null) {
                        f679d.f681c.clear();
                    }
                }
            }
            f679d = null;
        }
        m1435a(false);
    }

    /* JADX INFO: renamed from: a */
    public final void m1440a(Context context) {
        if (context != null) {
            this.f681c = new WeakReference<>(context);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1441a(LatLng latLng, String str, String str2) {
        if (!f678a) {
            this.f680b.clear();
            return;
        }
        if (latLng == null || TextUtils.isEmpty(str)) {
            return;
        }
        StringBuffer stringBuffer = new StringBuffer("{\"lon\":");
        stringBuffer.append(latLng.longitude).append(",\"lat\":");
        stringBuffer.append(latLng.latitude).append(",\"title\":\"");
        stringBuffer.append(str).append("\",\"snippet\":\"");
        if (TextUtils.isEmpty(str2)) {
            str2 = "";
        }
        stringBuffer.append(str2).append("\"}");
        m1434a(stringBuffer.toString());
    }

    /* JADX INFO: renamed from: a */
    private void m1434a(String str) {
        Hashtable<String, String> hashtable;
        if (str == null || (hashtable = this.f680b) == null) {
            return;
        }
        synchronized (hashtable) {
            String strM2591b = C0724ip.m2591b(str);
            Hashtable<String, String> hashtable2 = this.f680b;
            if (hashtable2 != null && !hashtable2.contains(strM2591b)) {
                this.f680b.put(strM2591b, str);
            }
            if (m1439e()) {
                m1438d();
            }
        }
    }

    /* JADX INFO: renamed from: d */
    private void m1438d() {
        WeakReference<Context> weakReference;
        if (!f678a) {
            this.f680b.clear();
            return;
        }
        if (this.f680b != null) {
            StringBuffer stringBuffer = new StringBuffer();
            int size = this.f680b.size();
            if (size > 0) {
                stringBuffer.append(Operators.ARRAY_START_STR);
                Iterator<String> it = this.f680b.values().iterator();
                int i = 0;
                while (it.hasNext()) {
                    i++;
                    stringBuffer.append(it.next());
                    if (i < size) {
                        stringBuffer.append(",");
                    }
                }
                stringBuffer.append(Operators.ARRAY_END_STR);
                String string = stringBuffer.toString();
                if (!TextUtils.isEmpty(string) && (weakReference = this.f681c) != null && weakReference.get() != null) {
                    C0798li.m3189a(string, this.f681c.get());
                }
            }
            this.f680b.clear();
        }
    }

    /* JADX INFO: renamed from: e */
    private boolean m1439e() {
        Hashtable<String, String> hashtable = this.f680b;
        return hashtable != null && hashtable.size() > 20;
    }
}
