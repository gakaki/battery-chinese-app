package com.xiaomi.push;

import android.util.Log;
import android.util.Pair;
import java.util.Date;

/* JADX INFO: loaded from: classes2.dex */
class dk implements Runnable {
    final /* synthetic */ dj a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f686a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ Throwable f687a;

    dk(dj djVar, String str, Throwable th) {
        this.a = djVar;
        this.f686a = str;
        this.f687a = th;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        dj.f683a.add(new Pair(String.format("%1$s %2$s %3$s ", dj.f682a.format(new Date()), this.a.b, this.f686a), this.f687a));
        if (dj.f683a.size() > 20000) {
            int size = (dj.f683a.size() - 20000) + 50;
            for (int i = 0; i < size; i++) {
                try {
                    if (dj.f683a.size() > 0) {
                        dj.f683a.remove(0);
                    }
                } catch (IndexOutOfBoundsException unused) {
                }
            }
            dj.f683a.add(new Pair(String.format("%1$s %2$s %3$s ", dj.f682a.format(new Date()), this.a.b, "flush " + size + " lines logs."), null));
        }
        try {
            if (ad.d()) {
                this.a.m416a();
            } else {
                Log.w(this.a.b, "SDCard is unavailable.");
            }
        } catch (Exception e) {
            Log.e(this.a.b, "", e);
        }
    }
}
