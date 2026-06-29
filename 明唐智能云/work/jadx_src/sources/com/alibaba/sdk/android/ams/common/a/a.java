package com.alibaba.sdk.android.ams.common.a;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.preference.PreferenceManager;
import com.alibaba.sdk.android.ams.common.logger.AmsLogger;

/* JADX INFO: loaded from: classes.dex */
public class a {
    static volatile Context a = null;
    static volatile Application b = null;
    static volatile boolean c = false;
    static volatile String d;
    static volatile String e;
    static volatile String f;
    static volatile String g;

    public static Application a() {
        return b;
    }

    public static String a(String str) {
        try {
            ApplicationInfo applicationInfo = a.getPackageManager().getApplicationInfo(a.getPackageName(), 128);
            if (applicationInfo == null || applicationInfo.metaData == null || !applicationInfo.metaData.containsKey(str)) {
                return null;
            }
            return String.valueOf(applicationInfo.metaData.get(str));
        } catch (PackageManager.NameNotFoundException unused) {
            AmsLogger.getImportantLogger().e("Meta data name " + str + " not found!");
            return null;
        }
    }

    public static Context b() {
        return a;
    }

    public static boolean c() {
        return c;
    }

    public static String d() {
        return d == null ? "mpush-api.aliyun.com" : d;
    }

    public static String e() {
        return e == null ? "acs4public.m.taobao.com" : e;
    }

    public static String f() {
        return f == null ? "accscdn4public.m.taobao.com" : f;
    }

    public static String g() {
        return g == null ? "amdcopen.m.taobao.com" : g;
    }

    public static boolean h() {
        return d().equals("mpush-api.aliyun.com");
    }

    public static String i() {
        return "https://" + d() + "/config";
    }

    public static SharedPreferences j() {
        return PreferenceManager.getDefaultSharedPreferences(a);
    }

    public static String k() {
        return a.getPackageName();
    }
}
