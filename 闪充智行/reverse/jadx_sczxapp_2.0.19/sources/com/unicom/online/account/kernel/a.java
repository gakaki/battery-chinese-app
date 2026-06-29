package com.unicom.online.account.kernel;

import android.util.Log;

/* JADX INFO: loaded from: classes2.dex */
public final class a {
    private static boolean a = false;

    public static void a() {
    }

    public static void a(String str) {
        if (a) {
            Log.i("uniaccount", "6.1.3 ".concat(String.valueOf(str)));
        }
    }

    public static void a(boolean z) {
        a = z;
    }

    public static void b(String str) {
        Log.e("uniaccount", "6.1.3 ".concat(String.valueOf(str)));
    }
}
