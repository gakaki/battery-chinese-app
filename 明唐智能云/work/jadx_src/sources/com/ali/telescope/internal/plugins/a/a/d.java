package com.ali.telescope.internal.plugins.a.a;

import android.content.SharedPreferences;
import com.ali.telescope.util.k;
import java.io.File;
import java.lang.reflect.Field;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Executor;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: SharedPreferenceWrapper.java */
/* JADX INFO: loaded from: classes.dex */
public class d implements SharedPreferences {
    private final SharedPreferences a;

    public d(SharedPreferences sharedPreferences) {
        this.a = sharedPreferences;
    }

    @Override // android.content.SharedPreferences
    public Map<String, ?> getAll() {
        return this.a.getAll();
    }

    @Override // android.content.SharedPreferences
    public String getString(String str, String str2) {
        return this.a.getString(str, str2);
    }

    @Override // android.content.SharedPreferences
    public Set<String> getStringSet(String str, Set<String> set) {
        return this.a.getStringSet(str, set);
    }

    @Override // android.content.SharedPreferences
    public int getInt(String str, int i) {
        return this.a.getInt(str, i);
    }

    @Override // android.content.SharedPreferences
    public long getLong(String str, long j) {
        return this.a.getLong(str, j);
    }

    @Override // android.content.SharedPreferences
    public float getFloat(String str, float f) {
        return this.a.getFloat(str, f);
    }

    @Override // android.content.SharedPreferences
    public boolean getBoolean(String str, boolean z) {
        return this.a.getBoolean(str, z);
    }

    @Override // android.content.SharedPreferences
    public boolean contains(String str) {
        return this.a.contains(str);
    }

    @Override // android.content.SharedPreferences
    public SharedPreferences.Editor edit() {
        return new a(this.a.edit(), this.a);
    }

    @Override // android.content.SharedPreferences
    public void registerOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener) {
        this.a.registerOnSharedPreferenceChangeListener(onSharedPreferenceChangeListener);
    }

    @Override // android.content.SharedPreferences
    public void unregisterOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener) {
        this.a.unregisterOnSharedPreferenceChangeListener(onSharedPreferenceChangeListener);
    }

    /* JADX INFO: compiled from: SharedPreferenceWrapper.java */
    private static class a implements SharedPreferences.Editor {
        static final Executor a = new ThreadPoolExecutor(0, 1, 1000, TimeUnit.MILLISECONDS, new LinkedBlockingQueue());

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        final SharedPreferences.Editor f15a;
        final SharedPreferences b;

        public a(SharedPreferences.Editor editor, SharedPreferences sharedPreferences) {
            this.f15a = editor;
            this.b = sharedPreferences;
        }

        @Override // android.content.SharedPreferences.Editor
        public SharedPreferences.Editor putString(String str, String str2) {
            return this.f15a.putString(str, str2);
        }

        @Override // android.content.SharedPreferences.Editor
        public SharedPreferences.Editor putStringSet(String str, Set<String> set) {
            return this.f15a.putStringSet(str, set);
        }

        @Override // android.content.SharedPreferences.Editor
        public SharedPreferences.Editor putInt(String str, int i) {
            return this.f15a.putInt(str, i);
        }

        @Override // android.content.SharedPreferences.Editor
        public SharedPreferences.Editor putLong(String str, long j) {
            return this.f15a.putLong(str, j);
        }

        @Override // android.content.SharedPreferences.Editor
        public SharedPreferences.Editor putFloat(String str, float f) {
            return this.f15a.putFloat(str, f);
        }

        @Override // android.content.SharedPreferences.Editor
        public SharedPreferences.Editor putBoolean(String str, boolean z) {
            return this.f15a.putBoolean(str, z);
        }

        @Override // android.content.SharedPreferences.Editor
        public SharedPreferences.Editor remove(String str) {
            return this.f15a.remove(str);
        }

        @Override // android.content.SharedPreferences.Editor
        public SharedPreferences.Editor clear() {
            return this.f15a.clear();
        }

        @Override // android.content.SharedPreferences.Editor
        public boolean commit() {
            return b();
        }

        @Override // android.content.SharedPreferences.Editor
        public void apply() {
            if (k.e()) {
                a.execute(new Runnable() { // from class: com.ali.telescope.internal.plugins.a.a.d.a.1
                    @Override // java.lang.Runnable
                    public void run() {
                        a.this.b();
                    }
                });
            } else {
                b();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean b() {
            long jCurrentTimeMillis = System.currentTimeMillis();
            boolean zCommit = this.f15a.commit();
            long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
            if (jCurrentTimeMillis2 > 500) {
                File file = null;
                try {
                    Field declaredField = Class.forName("android.app.SharedPreferencesImpl").getDeclaredField("mFile");
                    declaredField.setAccessible(true);
                    file = (File) declaredField.get(this.b);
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
            return zCommit;
        }
    }
}
