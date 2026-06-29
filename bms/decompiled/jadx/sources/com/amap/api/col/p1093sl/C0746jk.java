package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.provider.Settings;
import android.text.TextUtils;
import java.lang.ref.WeakReference;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jk */
/* JADX INFO: compiled from: AdiuStorageModel.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0746jk {

    /* JADX INFO: renamed from: a */
    public static final String f1822a = C0729iu.m2670c("SU2hhcmVkUHJlZmVyZW5jZUFkaXU");

    /* JADX INFO: renamed from: f */
    private static C0746jk f1823f;

    /* JADX INFO: renamed from: b */
    private List<String> f1824b;

    /* JADX INFO: renamed from: c */
    private String f1825c;

    /* JADX INFO: renamed from: d */
    private final Context f1826d;

    /* JADX INFO: renamed from: e */
    private final Handler f1827e;

    /* JADX INFO: renamed from: a */
    public final void m2817a(String str) {
        this.f1825c = str;
    }

    /* JADX INFO: renamed from: a */
    public static C0746jk m2813a(Context context) {
        if (f1823f == null) {
            synchronized (C0746jk.class) {
                if (f1823f == null) {
                    f1823f = new C0746jk(context);
                }
            }
        }
        return f1823f;
    }

    private C0746jk(Context context) {
        this.f1826d = context.getApplicationContext();
        if (Looper.myLooper() == null) {
            this.f1827e = new a(Looper.getMainLooper(), this);
        } else {
            this.f1827e = new a(this);
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m2818b(String str) {
        List<String> list = this.f1824b;
        if (list != null) {
            list.clear();
            this.f1824b.add(str);
        }
        m2815a(str, 273);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v12, types: [com.amap.api.col.3sl.jk$1] */
    /* JADX INFO: renamed from: a */
    public synchronized void m2815a(final String str, final int i) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            new Thread() { // from class: com.amap.api.col.3sl.jk.1
                @Override // java.lang.Thread, java.lang.Runnable
                public final void run() {
                    String strM2845b = C0752jq.m2845b(str);
                    if (TextUtils.isEmpty(strM2845b)) {
                        return;
                    }
                    if ((i & 1) > 0) {
                        try {
                            if (Build.VERSION.SDK_INT < 23 || Settings.System.canWrite(C0746jk.this.f1826d)) {
                                Settings.System.putString(C0746jk.this.f1826d.getContentResolver(), C0746jk.this.f1825c, strM2845b);
                            }
                        } catch (Exception unused) {
                        }
                    }
                    if ((i & 16) > 0) {
                        C0748jm.m2826a(C0746jk.this.f1826d, C0746jk.this.f1825c, strM2845b);
                    }
                    if ((i & 256) > 0) {
                        SharedPreferences.Editor editorEdit = C0746jk.this.f1826d.getSharedPreferences(C0746jk.f1822a, 0).edit();
                        editorEdit.putString(C0746jk.this.f1825c, strM2845b);
                        editorEdit.apply();
                    }
                }
            }.start();
            return;
        }
        String strM2845b = C0752jq.m2845b(str);
        if (!TextUtils.isEmpty(strM2845b)) {
            if ((i & 1) > 0) {
                try {
                    if (Build.VERSION.SDK_INT >= 23) {
                        Settings.System.putString(this.f1826d.getContentResolver(), this.f1825c, strM2845b);
                    } else {
                        Settings.System.putString(this.f1826d.getContentResolver(), this.f1825c, strM2845b);
                    }
                } catch (Exception unused) {
                }
            }
            if ((i & 16) > 0) {
                C0748jm.m2826a(this.f1826d, this.f1825c, strM2845b);
            }
            if ((i & 256) > 0) {
                SharedPreferences.Editor editorEdit = this.f1826d.getSharedPreferences(f1822a, 0).edit();
                editorEdit.putString(this.f1825c, strM2845b);
                editorEdit.apply();
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.jk$a */
    /* JADX INFO: compiled from: AdiuStorageModel.java */
    private static final class a extends Handler {

        /* JADX INFO: renamed from: a */
        private final WeakReference<C0746jk> f1831a;

        a(C0746jk c0746jk) {
            this.f1831a = new WeakReference<>(c0746jk);
        }

        a(Looper looper, C0746jk c0746jk) {
            super(looper);
            this.f1831a = new WeakReference<>(c0746jk);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            C0746jk c0746jk = this.f1831a.get();
            if (c0746jk == null || message == null || message.obj == null) {
                return;
            }
            c0746jk.m2815a((String) message.obj, message.what);
        }
    }
}
