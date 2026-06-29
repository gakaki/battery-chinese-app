package com.amap.api.col.p1093sl;

import android.content.Context;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jz */
/* JADX INFO: compiled from: CrashManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0761jz {

    /* JADX INFO: renamed from: a */
    private C0728it f1926a;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.jz$a */
    /* JADX INFO: compiled from: CrashManager.java */
    static class a {

        /* JADX INFO: renamed from: a */
        public static Map<String, C0761jz> f1927a = new HashMap();
    }

    private C0761jz(C0728it c0728it) {
        this.f1926a = c0728it;
    }

    /* JADX INFO: renamed from: a */
    public static C0761jz m2916a(C0728it c0728it) {
        if (a.f1927a.get(c0728it.m2633a()) == null) {
            a.f1927a.put(c0728it.m2633a(), new C0761jz(c0728it));
        }
        return a.f1927a.get(c0728it.m2633a());
    }

    /* JADX INFO: renamed from: a */
    public final void m2917a(Context context, boolean z, boolean z2) {
        C0765kc.m2950a(context, this.f1926a, "sckey", String.valueOf(z));
        if (z) {
            C0765kc.m2950a(context, this.f1926a, "scisf", String.valueOf(z2));
        }
    }

    /* JADX INFO: renamed from: a */
    public final boolean m2918a(Context context) {
        try {
            return Boolean.parseBoolean(C0765kc.m2949a(context, this.f1926a, "sckey"));
        } catch (Throwable unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: b */
    public final boolean m2919b(Context context) {
        try {
            return Boolean.parseBoolean(C0765kc.m2949a(context, this.f1926a, "scisf"));
        } catch (Throwable unused) {
            return true;
        }
    }
}
