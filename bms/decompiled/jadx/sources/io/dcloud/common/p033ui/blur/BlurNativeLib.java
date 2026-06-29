package io.dcloud.common.p033ui.blur;

import android.graphics.Bitmap;

/* JADX INFO: loaded from: classes2.dex */
public class BlurNativeLib {
    static {
        System.loadLibrary("dcblur");
    }

    public static native void blurBitmap(Bitmap bitmap, int i, int i2, int i3, int i4);
}
