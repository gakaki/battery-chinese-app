package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;

/* JADX INFO: renamed from: com.amap.api.col.3sl.in */
/* JADX INFO: compiled from: HttpsDecisionUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0722in {

    /* JADX INFO: renamed from: a */
    private volatile b f1630a = new b(0);

    /* JADX INFO: renamed from: b */
    private C0773kk f1631b = new C0773kk("HttpsDecisionUtil");

    /* JADX INFO: renamed from: com.amap.api.col.3sl.in$a */
    /* JADX INFO: compiled from: HttpsDecisionUtil.java */
    private static class a {

        /* JADX INFO: renamed from: a */
        static C0722in f1632a = new C0722in();
    }

    /* JADX INFO: renamed from: c */
    private static boolean m2578c() {
        return Build.VERSION.SDK_INT == 19;
    }

    /* JADX INFO: renamed from: a */
    public static C0722in m2574a() {
        return a.f1632a;
    }

    /* JADX INFO: renamed from: a */
    public final void m2579a(Context context) {
        if (this.f1630a == null) {
            this.f1630a = new b((byte) 0);
        }
        this.f1630a.m2585a(C0773kk.m2988a(context, "open_common", "a3", true));
        this.f1630a.m2584a(context);
        C0745jj.m2809a(context).m2810a();
    }

    /* JADX INFO: renamed from: a */
    public final void m2581a(boolean z) {
        if (this.f1630a == null) {
            this.f1630a = new b((byte) 0);
        }
        this.f1630a.m2587b(z);
    }

    /* JADX INFO: renamed from: a */
    final void m2580a(Context context, boolean z) {
        if (this.f1630a == null) {
            this.f1630a = new b((byte) 0);
        }
        m2577b(context, z);
        this.f1630a.m2585a(z);
    }

    /* JADX INFO: renamed from: b */
    public final boolean m2582b() {
        if (this.f1630a == null) {
            this.f1630a = new b((byte) 0);
        }
        return this.f1630a.m2586a();
    }

    /* JADX INFO: renamed from: b */
    private static void m2577b(Context context, boolean z) {
        SharedPreferences.Editor editorM2979a = C0773kk.m2979a(context, "open_common");
        C0773kk.m2987a(editorM2979a, "a3", z);
        C0773kk.m2982a(editorM2979a);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.in$b */
    /* JADX INFO: compiled from: HttpsDecisionUtil.java */
    private static class b {

        /* JADX INFO: renamed from: a */
        protected boolean f1633a;

        /* JADX INFO: renamed from: b */
        private int f1634b;

        /* JADX INFO: renamed from: c */
        private final boolean f1635c;

        /* JADX INFO: renamed from: d */
        private boolean f1636d;

        /* JADX INFO: renamed from: a */
        public final void m2585a(boolean z) {
            this.f1633a = z;
        }

        /* JADX INFO: renamed from: a */
        public final boolean m2586a() {
            int i;
            if (!this.f1636d) {
                boolean z = Build.VERSION.SDK_INT >= 28;
                boolean z2 = !this.f1633a || (i = this.f1634b) <= 0 || i >= 28;
                if (!z || !z2) {
                    return false;
                }
            }
            return true;
        }

        /* JADX INFO: renamed from: b */
        public final void m2587b(boolean z) {
            this.f1636d = z;
        }

        private b() {
            this.f1634b = 0;
            this.f1633a = true;
            this.f1635c = true;
            this.f1636d = false;
        }

        /* synthetic */ b(byte b) {
            this();
        }

        /* JADX INFO: renamed from: a */
        public final void m2584a(Context context) {
            if (context != null && this.f1634b <= 0) {
                this.f1634b = context.getApplicationContext().getApplicationInfo().targetSdkVersion;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2575a(String str) {
        if (TextUtils.isEmpty(str) || str.startsWith("https")) {
            return str;
        }
        try {
            Uri.Builder builderBuildUpon = Uri.parse(str).buildUpon();
            builderBuildUpon.scheme("https");
            return builderBuildUpon.build().toString();
        } catch (Throwable unused) {
            return str;
        }
    }

    /* JADX INFO: renamed from: b */
    public final boolean m2583b(boolean z) {
        if (m2578c()) {
            return false;
        }
        return z || m2582b();
    }

    /* JADX INFO: renamed from: b */
    public static void m2576b(Context context) {
        m2577b(context, true);
    }
}
