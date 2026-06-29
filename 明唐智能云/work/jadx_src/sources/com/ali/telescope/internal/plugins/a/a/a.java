package com.ali.telescope.internal.plugins.a.a;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import java.io.File;
import java.lang.reflect.Field;

/* JADX INFO: compiled from: ContextImplProxy.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends ContextWrapper {
    private final Context a;

    public a(Context context) {
        super(context);
        this.a = context;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public SharedPreferences getSharedPreferences(String str, int i) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        SharedPreferences sharedPreferences = super.getSharedPreferences(str, i);
        long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
        if (jCurrentTimeMillis2 > 500) {
            File file = null;
            try {
                Field declaredField = Class.forName("android.app.SharedPreferencesImpl").getDeclaredField("mFile");
                declaredField.setAccessible(true);
                file = (File) declaredField.get(sharedPreferences);
            } catch (Exception unused) {
            }
            if (file != null) {
                String absolutePath = file.getAbsolutePath();
                long length = file.length();
                com.ali.telescope.internal.plugins.mainthreadblock.a aVar = new com.ali.telescope.internal.plugins.mainthreadblock.a(System.currentTimeMillis(), absolutePath, "");
                aVar.a(new Throwable("SP cost too much timecost:" + jCurrentTimeMillis2 + " file size:" + length));
                com.ali.telescope.internal.c.b.m11a().getBeanReport().send(aVar);
            }
        }
        return new d(sharedPreferences);
    }

    @Override // android.content.ContextWrapper
    public Context getBaseContext() {
        Context context = this.a;
        if (context instanceof ContextWrapper) {
            return ((ContextWrapper) context).getBaseContext();
        }
        return super.getBaseContext();
    }
}
