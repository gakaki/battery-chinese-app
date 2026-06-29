package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.res.AssetManager;
import java.io.File;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ds */
/* JADX INFO: compiled from: ResourcesUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0592ds {

    /* JADX INFO: renamed from: a */
    private static boolean f695a = new File("/system/framework/amap.jar").exists();

    /* JADX INFO: renamed from: a */
    public static AssetManager m1478a(Context context) {
        if (context == null) {
            return null;
        }
        AssetManager assets = context.getAssets();
        if (f695a) {
            try {
                assets.getClass().getDeclaredMethod("addAssetPath", String.class).invoke(assets, "/system/framework/amap.jar");
            } catch (Throwable th) {
                C0759jx.m2895c(th, "ResourcesUtil", "getSelfAssets");
            }
        }
        return assets;
    }

    /* JADX INFO: renamed from: a */
    public static int m1477a(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }
}
