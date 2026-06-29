package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import java.util.HashMap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kc */
/* JADX INFO: compiled from: SPConfig.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0765kc {

    /* JADX INFO: renamed from: a */
    private static HashMap<String, String> f1966a = new HashMap<>();

    /* JADX INFO: renamed from: a */
    public static void m2950a(Context context, C0728it c0728it, String str, String str2) {
        if (c0728it == null || TextUtils.isEmpty(c0728it.m2633a())) {
            return;
        }
        String str3 = str + c0728it.m2633a();
        f1966a.put(c0728it.m2633a() + str, str2);
        if (context == null || TextUtils.isEmpty(str3) || TextUtils.isEmpty("d7afbc6a38848a6801f6e449f3ec8e53") || TextUtils.isEmpty(str2)) {
            return;
        }
        String strM2680g = C0729iu.m2680g(C0714if.m2389a(C0729iu.m2664a(str2)));
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("d7afbc6a38848a6801f6e449f3ec8e53", 0).edit();
        editorEdit.putString(str3, strM2680g);
        editorEdit.commit();
    }

    /* JADX INFO: renamed from: a */
    public static String m2949a(Context context, C0728it c0728it, String str) {
        if (c0728it == null || TextUtils.isEmpty(c0728it.m2633a())) {
            return null;
        }
        String str2 = f1966a.get(c0728it.m2633a() + str);
        if (!TextUtils.isEmpty(str2)) {
            return str2;
        }
        String str3 = str + c0728it.m2633a();
        return (context == null || TextUtils.isEmpty(str3)) ? "" : C0729iu.m2657a(C0714if.m2391b(C0729iu.m2674d(context.getSharedPreferences("d7afbc6a38848a6801f6e449f3ec8e53", 0).getString(str3, ""))));
    }
}
