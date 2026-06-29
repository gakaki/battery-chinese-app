package com.ali.telescope.util;

import android.os.Looper;

/* JADX INFO: compiled from: ThreadUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class k {
    public static boolean e() {
        return Thread.currentThread() == Looper.getMainLooper().getThread();
    }
}
