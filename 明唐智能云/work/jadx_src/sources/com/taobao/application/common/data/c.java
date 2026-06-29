package com.taobao.application.common.data;

import android.content.SharedPreferences;
import com.taobao.monitor.impl.common.Global;

/* JADX INFO: compiled from: AppLaunchHelper.java */
/* JADX INFO: loaded from: classes2.dex */
public class c extends com.taobao.application.common.data.a {
    public void a(long j) {
        this.preferences.putLong("lastStartProcessTime", j);
    }

    public void b(long j) {
        this.preferences.putLong("startProcessSystemTime", j);
        a.f(j);
    }

    public void c(long j) {
        this.preferences.putLong("startProcessSystemClockTime", j);
    }

    public void d(long j) {
        this.preferences.putLong("startAppOnCreateSystemTime", j);
    }

    public void e(long j) {
        this.preferences.putLong("startAppOnCreateSystemClockTime", j);
    }

    public void a(boolean z) {
        this.preferences.putBoolean("isFullNewInstall", z);
    }

    public void b(boolean z) {
        this.preferences.putBoolean("isFirstLaunch", z);
    }

    public void a(String str) {
        this.preferences.putString("launchType", str);
    }

    /* JADX INFO: compiled from: AppLaunchHelper.java */
    public static class a {
        public static long a() {
            return Global.instance().context().getSharedPreferences("apm", 0).getLong("lastStartProcessTime", -1L);
        }

        public static void f(long j) {
            SharedPreferences.Editor editorEdit = Global.instance().context().getSharedPreferences("apm", 0).edit();
            editorEdit.putLong("lastStartProcessTime", j);
            editorEdit.apply();
        }
    }
}
