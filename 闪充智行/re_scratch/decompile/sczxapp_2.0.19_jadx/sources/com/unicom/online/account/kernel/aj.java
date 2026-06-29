package com.unicom.online.account.kernel;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
public final class aj {
    public static String a(Context context, String str) {
        try {
            return context.getSharedPreferences("cu_auth", 0).getString(str, "");
        } catch (Exception unused) {
            ag.b();
            return "";
        }
    }
}
