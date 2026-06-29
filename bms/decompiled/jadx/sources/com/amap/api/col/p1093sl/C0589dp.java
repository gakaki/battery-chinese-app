package com.amap.api.col.p1093sl;

import android.graphics.Bitmap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dp */
/* JADX INFO: compiled from: PureScreenCheckTool.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0589dp {

    /* JADX INFO: renamed from: a */
    private static boolean f682a = false;

    /* JADX INFO: renamed from: b */
    private static boolean f683b = false;

    /* JADX INFO: renamed from: c */
    private static boolean f684c = false;

    /* JADX INFO: renamed from: d */
    private boolean f685d = false;

    /* JADX INFO: renamed from: e */
    private int f686e = 0;

    /* JADX INFO: renamed from: f */
    private int f687f = 20;

    /* JADX INFO: renamed from: a */
    public static void m1455a(boolean z) {
        f682a = z;
    }

    /* JADX INFO: renamed from: a */
    public static boolean m1456a() {
        return f682a;
    }

    /* JADX INFO: renamed from: b */
    public static void m1457b(boolean z) {
        f683b = z;
    }

    /* JADX INFO: renamed from: b */
    public static boolean m1458b() {
        return f683b;
    }

    /* JADX INFO: renamed from: c */
    public static void m1459c(boolean z) {
        f684c = z;
    }

    /* JADX INFO: renamed from: c */
    public static boolean m1460c() {
        return f684c;
    }

    /* JADX INFO: renamed from: d */
    public final boolean m1463d() {
        return this.f685d;
    }

    /* JADX INFO: renamed from: e */
    public final void m1464e() {
        this.f686e++;
    }

    /* JADX INFO: renamed from: f */
    public final boolean m1465f() {
        return this.f686e >= this.f687f;
    }

    /* JADX INFO: renamed from: a */
    public final boolean m1462a(Bitmap bitmap) {
        if (bitmap != null) {
            try {
                int width = bitmap.getWidth();
                int height = bitmap.getHeight();
                int i = -1;
                for (int i2 = (int) (width / 4.0f); i2 < (width * 3) / 4.0f; i2++) {
                    for (int i3 = (int) (height / 4.0f); i3 < (height * 3) / 4.0f; i3++) {
                        int pixel = bitmap.getPixel(i2, i3);
                        if (i == -1) {
                            i = pixel;
                        }
                        if (pixel != i) {
                            return false;
                        }
                        if (pixel != -16777216) {
                            return false;
                        }
                    }
                }
            } finally {
                try {
                } finally {
                }
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: g */
    public static void m1461g() {
        C0759jx.m2895c(new Exception("BlackScreen"), "PureScreenCheckTool", "uploadInfo");
    }
}
