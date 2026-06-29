package com.xiaomi.push;

import android.content.Context;
import java.io.File;
import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public abstract class y implements Runnable {
    private Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private File f1479a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Runnable f1480a;

    private y(Context context, File file) {
        this.a = context;
        this.f1479a = file;
    }

    /* synthetic */ y(Context context, File file, z zVar) {
        this(context, file);
    }

    public static void a(Context context, File file, Runnable runnable) {
        new z(context, file, runnable).run();
    }

    protected abstract void a(Context context);

    @Override // java.lang.Runnable
    public final void run() {
        x xVarA = null;
        try {
            try {
                if (this.f1479a == null) {
                    this.f1479a = new File(this.a.getFilesDir(), "default_locker");
                }
                xVarA = x.a(this.a, this.f1479a);
                if (this.f1480a != null) {
                    this.f1480a.run();
                }
                a(this.a);
                if (xVarA == null) {
                    return;
                }
            } catch (IOException e) {
                e.printStackTrace();
                if (xVarA == null) {
                    return;
                }
            }
            xVarA.a();
        } catch (Throwable th) {
            if (xVarA != null) {
                xVarA.a();
            }
            throw th;
        }
    }
}
