package com.facebook.imagepipeline.core;

/* JADX INFO: loaded from: classes2.dex */
public class NativeCodeSetup {
    private static boolean sUseNativeCode = true;

    public static boolean getUseNativeCode() {
        return sUseNativeCode;
    }

    public static void setUseNativeCode(boolean useNativeCode) {
        sUseNativeCode = useNativeCode;
    }

    private NativeCodeSetup() {
    }
}
