package com.ali.telescope.internal.plugins;

/* JADX INFO: compiled from: SoLoader.java */
/* JADX INFO: loaded from: classes.dex */
public class b {
    private static volatile boolean e = false;

    public static void d() {
        if (e) {
            return;
        }
        System.loadLibrary("telescope_hook");
        e = true;
    }
}
