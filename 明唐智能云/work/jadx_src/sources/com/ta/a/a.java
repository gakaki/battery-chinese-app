package com.ta.a;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
public class a {
    private static final a a = new a();
    private Context mContext = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private long f308a = 0;

    private a() {
    }

    public static a a() {
        return a;
    }

    public synchronized void a(Context context) {
        if (this.mContext == null) {
            if (context == null) {
                return;
            }
            if (context.getApplicationContext() != null) {
                this.mContext = context.getApplicationContext();
            } else {
                this.mContext = context;
            }
        }
    }

    public Context getContext() {
        return this.mContext;
    }

    public void a(long j) {
        this.f308a = j - System.currentTimeMillis();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public long m198a() {
        return System.currentTimeMillis() + this.f308a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m199a() {
        return "" + m198a();
    }
}
