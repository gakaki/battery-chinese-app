package com.amap.api.col.p0003l;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.provider.Settings;
import android.text.TextUtils;
import com.umeng.commonsdk.stateless.b;
import java.lang.ref.WeakReference;
import java.util.List;

/* JADX INFO: compiled from: AdiuStorageModel.java */
/* JADX INFO: loaded from: classes.dex */
public final class gl {
    public static final String a = fv.c("SU2hhcmVkUHJlZmVyZW5jZUFkaXU");
    private static gl f;
    private List<String> b;
    private String c;
    private final Context d;
    private final Handler e;

    public static gl a(Context context) {
        if (f == null) {
            synchronized (gl.class) {
                if (f == null) {
                    f = new gl(context);
                }
            }
        }
        return f;
    }

    private gl(Context context) {
        this.d = context.getApplicationContext();
        if (Looper.myLooper() == null) {
            this.e = new a(Looper.getMainLooper(), this);
        } else {
            this.e = new a(this);
        }
    }

    public final void a(String str) {
        this.c = str;
    }

    public final void b(String str) {
        List<String> list = this.b;
        if (list != null) {
            list.clear();
            this.b.add(str);
        }
        a(str, b.a);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v13, types: [com.amap.api.col.3l.gl$1] */
    public synchronized void a(final String str, final int i) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            new Thread() { // from class: com.amap.api.col.3l.gl.1
                @Override // java.lang.Thread, java.lang.Runnable
                public final void run() {
                    String strB = gr.b(str);
                    if (TextUtils.isEmpty(strB)) {
                        return;
                    }
                    if ((i & 1) > 0) {
                        try {
                            if (Build.VERSION.SDK_INT < 23 || Settings.System.canWrite(gl.this.d)) {
                                Settings.System.putString(gl.this.d.getContentResolver(), gl.this.c, strB);
                            }
                        } catch (Exception unused) {
                        }
                    }
                    if ((i & 16) > 0) {
                        gn.a(gl.this.d, gl.this.c, strB);
                    }
                    if ((i & 256) > 0) {
                        SharedPreferences.Editor editorEdit = gl.this.d.getSharedPreferences(gl.a, 0).edit();
                        editorEdit.putString(gl.this.c, strB);
                        if (Build.VERSION.SDK_INT >= 9) {
                            editorEdit.apply();
                        } else {
                            editorEdit.commit();
                        }
                    }
                }
            }.start();
            return;
        }
        String strB = gr.b(str);
        if (!TextUtils.isEmpty(strB)) {
            if ((i & 1) > 0) {
                try {
                    if (Build.VERSION.SDK_INT >= 23) {
                        Settings.System.putString(this.d.getContentResolver(), this.c, strB);
                    } else {
                        Settings.System.putString(this.d.getContentResolver(), this.c, strB);
                    }
                } catch (Exception unused) {
                }
            }
            if ((i & 16) > 0) {
                gn.a(this.d, this.c, strB);
            }
            if ((i & 256) > 0) {
                SharedPreferences.Editor editorEdit = this.d.getSharedPreferences(a, 0).edit();
                editorEdit.putString(this.c, strB);
                if (Build.VERSION.SDK_INT >= 9) {
                    editorEdit.apply();
                    return;
                }
                editorEdit.commit();
            }
        }
    }

    /* JADX INFO: compiled from: AdiuStorageModel.java */
    private static final class a extends Handler {
        private final WeakReference<gl> a;

        a(gl glVar) {
            this.a = new WeakReference<>(glVar);
        }

        a(Looper looper, gl glVar) {
            super(looper);
            this.a = new WeakReference<>(glVar);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            gl glVar = this.a.get();
            if (glVar == null || message == null || message.obj == null) {
                return;
            }
            glVar.a((String) message.obj, message.what);
        }
    }
}
