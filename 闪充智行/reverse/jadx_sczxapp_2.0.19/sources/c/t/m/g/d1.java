package c.t.m.g;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class d1 {
    public b a;

    /* JADX INFO: compiled from: TML */
    public class a implements Runnable {
        public final /* synthetic */ String a;
        public final /* synthetic */ Context b;

        public a(String str, Context context) {
            this.a = str;
            this.b = context;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if ("ASUS".equals(this.a)) {
                    new c1(this.b).a(d1.this.a);
                    return;
                }
                if ("HUAWEI".equals(this.a)) {
                    new e1(this.b).a(d1.this.a);
                    return;
                }
                if ("OPPO".equals(this.a)) {
                    new j1(this.b).a(d1.this.a);
                    return;
                }
                if ("ONEPLUS".equals(this.a)) {
                    new i1(this.b).a(d1.this.a);
                    return;
                }
                if ("ZTE".equals(this.a)) {
                    new m1(this.b).a(d1.this.a);
                    return;
                }
                if ("FERRMEOS".equals(this.a) || d1.this.b()) {
                    new m1(this.b).a(d1.this.a);
                    return;
                }
                if (!"SSUI".equals(this.a) && !d1.this.c()) {
                    return;
                }
                new m1(this.b).a(d1.this.a);
            } catch (Exception e) {
                u4.b("DevicesIDsHelper", "getIDFromNewThead error: " + e);
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public interface b {
        void a(String str, boolean z);
    }

    public d1(b bVar) {
        this.a = bVar;
    }

    public boolean b() {
        String strA = a("ro.build.freeme.label");
        return !TextUtils.isEmpty(strA) && strA.equalsIgnoreCase("FREEMEOS");
    }

    public boolean c() {
        String strA = a("ro.ssui.product");
        return (TextUtils.isEmpty(strA) || strA.equalsIgnoreCase("unknown")) ? false : true;
    }

    public final void d() {
        b bVar = this.a;
        if (bVar != null) {
            bVar.a(null, false);
        }
    }

    public final String a() {
        return Build.MANUFACTURER.toUpperCase();
    }

    /* JADX WARN: Removed duplicated region for block: B:54:0x0117  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0119  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x011e  */
    /* JADX WARN: Removed duplicated region for block: B:60:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(android.content.Context r3) {
        /*
            Method dump skipped, instruction units count: 290
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.d1.a(android.content.Context):void");
    }

    public final String a(String str) {
        if (str == null) {
            return null;
        }
        try {
            Class<?> cls = Class.forName("android.os.SystemProperties");
            return (String) cls.getMethod("get", String.class, String.class).invoke(cls, str, "unknown");
        } catch (Exception unused) {
            return null;
        }
    }

    public final void a(Context context, String str) {
        new Thread(new a(str, context)).start();
    }
}
