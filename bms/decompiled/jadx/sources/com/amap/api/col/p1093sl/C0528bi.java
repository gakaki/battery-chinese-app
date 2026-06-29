package com.amap.api.col.p1093sl;

import android.content.Context;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bi */
/* JADX INFO: compiled from: TaskManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0528bi {

    /* JADX INFO: renamed from: a */
    private static C0528bi f421a;

    /* JADX INFO: renamed from: b */
    private C0820md f422b;

    /* JADX INFO: renamed from: c */
    private LinkedHashMap<String, AbstractRunnableC0821me> f423c = new LinkedHashMap<>();

    /* JADX INFO: renamed from: d */
    private boolean f424d = true;

    /* JADX INFO: renamed from: e */
    private static void m1114e() {
        f421a = null;
    }

    /* JADX INFO: renamed from: a */
    public static C0528bi m1111a() {
        return m1112c();
    }

    /* JADX INFO: renamed from: c */
    private static synchronized C0528bi m1112c() {
        try {
            C0528bi c0528bi = f421a;
            if (c0528bi == null) {
                f421a = new C0528bi();
            } else if (c0528bi.f422b == null) {
                c0528bi.f422b = C0820md.m3334b();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return f421a;
    }

    private C0528bi() {
        try {
            if (this.f422b == null) {
                this.f422b = C0820md.m3335c();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: d */
    private void m1113d() {
        synchronized (this.f423c) {
            if (this.f423c.size() <= 0) {
                return;
            }
            for (Map.Entry<String, AbstractRunnableC0821me> entry : this.f423c.entrySet()) {
                entry.getKey();
                ((C0524be) entry.getValue()).m1102a();
            }
            this.f423c.clear();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1115a(InterfaceC0527bh interfaceC0527bh) {
        synchronized (this.f423c) {
            C0524be c0524be = (C0524be) this.f423c.get(interfaceC0527bh.mo981b());
            if (c0524be == null) {
                return;
            }
            c0524be.m1102a();
            this.f423c.remove(interfaceC0527bh.mo981b());
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1116a(InterfaceC0527bh interfaceC0527bh, Context context) throws C0715ig {
        if (!this.f423c.containsKey(interfaceC0527bh.mo981b())) {
            C0524be c0524be = new C0524be((InterfaceC0544by) interfaceC0527bh, context.getApplicationContext(), (byte) 0);
            synchronized (this.f423c) {
                this.f423c.put(interfaceC0527bh.mo981b(), c0524be);
            }
        }
        this.f422b.m3341a(this.f423c.get(interfaceC0527bh.mo981b()));
    }

    /* JADX INFO: renamed from: b */
    public final void m1117b() {
        m1113d();
        this.f422b.m3344e();
        this.f422b = null;
        m1114e();
    }

    /* JADX INFO: renamed from: b */
    public final void m1118b(InterfaceC0527bh interfaceC0527bh) {
        C0524be c0524be = (C0524be) this.f423c.get(interfaceC0527bh.mo981b());
        if (c0524be != null) {
            synchronized (this.f423c) {
                c0524be.m1103b();
                this.f423c.remove(interfaceC0527bh.mo981b());
            }
        }
    }
}
