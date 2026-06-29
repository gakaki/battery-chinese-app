package com.ali.telescope.util;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: TeleScopeSharePreferences.java */
/* JADX INFO: loaded from: classes.dex */
public class j {
    private static g<j> a = new g<j>() { // from class: com.ali.telescope.util.j.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.ali.telescope.util.g
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public j create() {
            return new j();
        }
    };
    private Map<String, SharedPreferences> e;

    private j() {
        this.e = new HashMap();
    }

    public static j a() {
        return a.get();
    }

    public SharedPreferences a(Context context, String str) {
        SharedPreferences sharedPreferences = this.e.get(str);
        if (sharedPreferences == null) {
            synchronized (j.class) {
                sharedPreferences = this.e.get(str);
                if (sharedPreferences == null) {
                    SharedPreferences sharedPreferences2 = context.getSharedPreferences(str + e.c(context), 0);
                    this.e.put(str, sharedPreferences2);
                    sharedPreferences = sharedPreferences2;
                }
            }
        }
        return sharedPreferences;
    }
}
