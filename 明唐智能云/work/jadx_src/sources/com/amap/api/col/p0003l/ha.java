package com.amap.api.col.p0003l;

import android.content.Context;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: CrashManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class ha {
    private fu a;

    /* JADX INFO: compiled from: CrashManager.java */
    static class a {
        public static Map<String, ha> a = new HashMap();
    }

    private ha(fu fuVar) {
        this.a = fuVar;
    }

    public static ha a(fu fuVar) {
        if (a.a.get(fuVar.a()) == null) {
            a.a.put(fuVar.a(), new ha(fuVar));
        }
        return a.a.get(fuVar.a());
    }

    public final void a(Context context, boolean z, boolean z2) {
        hd.a(context, this.a, "sckey", String.valueOf(z));
        if (z) {
            hd.a(context, this.a, "scisf", String.valueOf(z2));
        }
    }

    public final boolean a(Context context) {
        try {
            return Boolean.parseBoolean(hd.a(context, this.a, "sckey"));
        } catch (Throwable unused) {
            return false;
        }
    }

    public final boolean b(Context context) {
        try {
            return Boolean.parseBoolean(hd.a(context, this.a, "scisf"));
        } catch (Throwable unused) {
            return true;
        }
    }
}
