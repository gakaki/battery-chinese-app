package io.dcloud.feature.gallery.imageedit.p046c.p052k;

import android.content.Context;
import android.content.res.Resources;
import android.os.Build;
import com.taobao.weex.WXEnvironment;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.k.c */
/* JADX INFO: loaded from: classes2.dex */
public class C2142c {
    /* JADX WARN: Code restructure failed: missing block: B:16:0x003f, code lost:
    
        r3 = -1;
     */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static int m6063a(Context context) {
        int dimensionPixelSize;
        if (Build.VERSION.SDK_INT >= 29) {
            Resources resources = context.getResources();
            int identifier = resources.getIdentifier("status_bar_height", "dimen", WXEnvironment.f4644OS);
            dimensionPixelSize = identifier > 0 ? resources.getDimensionPixelSize(identifier) : -1;
        } else {
            Class<?> cls = Class.forName("com.android.internal.R$dimen");
            dimensionPixelSize = context.getResources().getDimensionPixelSize(Integer.parseInt(cls.getField("status_bar_height").get(cls.newInstance()).toString()));
        }
        return dimensionPixelSize;
    }
}
