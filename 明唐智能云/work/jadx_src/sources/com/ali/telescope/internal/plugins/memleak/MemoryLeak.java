package com.ali.telescope.internal.plugins.memleak;

/* JADX INFO: loaded from: classes.dex */
public class MemoryLeak {
    public static native void forkAndAnalyze(String str, String str2, String str3, String str4);

    static {
        try {
            System.loadLibrary("telescope_leak_analyzer");
        } catch (Throwable th) {
            th.getStackTrace();
        }
    }
}
