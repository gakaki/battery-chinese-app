package com.ali.telescope.internal.plugins.a.a;

import android.content.Context;

/* JADX INFO: compiled from: HookFactory.java */
/* JADX INFO: loaded from: classes.dex */
public class b {
    public static Context a(Context context) {
        if (context == null) {
            return null;
        }
        return context instanceof a ? context : new a(context);
    }
}
