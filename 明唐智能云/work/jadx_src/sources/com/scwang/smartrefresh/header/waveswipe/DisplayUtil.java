package com.scwang.smartrefresh.header.waveswipe;

import android.content.Context;
import android.util.DisplayMetrics;

/* JADX INFO: loaded from: classes2.dex */
public class DisplayUtil {
    private DisplayUtil() {
    }

    public static boolean isOver600dp(Context context) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        return ((float) displayMetrics.widthPixels) / displayMetrics.density >= 600.0f;
    }
}
