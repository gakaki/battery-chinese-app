package com.ta.utdid2.device;

import android.content.Context;
import android.text.TextUtils;
import com.ta.a.b.h;
import com.ta.a.c.f;

/* JADX INFO: loaded from: classes2.dex */
public class a {
    private static final a a = new a();
    private static long c = 3000;
    private String d = "";

    private a() {
    }

    public static a a() {
        return a;
    }

    synchronized String getUtdid(Context context) {
        if (!TextUtils.isEmpty(this.d)) {
            return this.d;
        }
        try {
            com.ta.a.c.c.c();
            String strL = l();
            if (TextUtils.isEmpty(strL)) {
                strL = d.a(context).getValue();
            }
            if (TextUtils.isEmpty(strL)) {
                return "ffffffffffffffffffffffff";
            }
            this.d = strL;
            f();
            return this.d;
        } catch (Throwable th) {
            try {
                f.a("AppUtdid", th, new Object[0]);
                return "ffffffffffffffffffffffff";
            } finally {
                com.ta.a.c.c.d();
            }
        }
    }

    private String l() {
        if (com.ta.a.a.a().getContext() == null) {
            return "";
        }
        String strD = com.ta.a.b.e.d();
        if (!d.m205c(strD)) {
            return null;
        }
        f.m202a("AppUtdid", "read utdid from V5AppFile");
        d.setType(7);
        return strD;
    }

    private void f() {
        f.e();
        if (TextUtils.isEmpty(this.d)) {
            return;
        }
        try {
            final Context context = com.ta.a.a.a().getContext();
            boolean zM204c = c.m204c(context);
            f.m202a("", "isMainProcess", Boolean.valueOf(zM204c));
            if (zM204c) {
                new Thread(new Runnable() { // from class: com.ta.utdid2.device.a.1
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            Thread.sleep(a.c);
                        } catch (Exception unused) {
                        }
                        if (!com.ta.a.b.e.m200a(context)) {
                            f.m202a("", "unable upload!");
                        } else {
                            new h(context).run();
                        }
                    }
                }).start();
            }
        } catch (Throwable th) {
            f.m202a("", th);
        }
    }

    public synchronized String m() {
        return this.d;
    }
}
