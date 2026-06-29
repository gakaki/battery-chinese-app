package com.g.gysdk.a;

import android.content.Context;
import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public class av {
    private static Bundle a;

    public static String a(String str, String str2) {
        try {
            if (a == null) {
                Context contextC = d.c();
                a = contextC.getPackageManager().getApplicationInfo(contextC.getPackageName(), 128).metaData;
            }
            return a.getString(str, str2);
        } catch (Throwable th) {
            ap.c("get meta data value error", th);
            return str2;
        }
    }
}
