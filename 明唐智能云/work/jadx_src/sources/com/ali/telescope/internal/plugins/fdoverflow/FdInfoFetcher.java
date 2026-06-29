package com.ali.telescope.internal.plugins.fdoverflow;

/* JADX INFO: loaded from: classes.dex */
public class FdInfoFetcher {
    public static native int getCurrentFdNum();

    public static native int getFdLimit();

    public static native String[] getFileList();
}
