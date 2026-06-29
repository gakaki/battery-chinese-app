package com.tencent.map.geolocation;

import android.os.Bundle;
import android.text.TextUtils;
import c.t.m.g.f8;
import c.t.m.g.l5;
import c.t.m.g.o7;
import io.dcloud.common.constant.AbsoluteConst;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes2.dex */
public class TencentLocationManagerOptions {
    public static boolean a = true;
    public static String b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static String f545c = "";
    public static boolean d = false;
    public static Bundle e = new Bundle();
    public static boolean isForeground = true;
    public static boolean startCoreLog = false;

    public static String getExtraDataForKey(String str) {
        return "isBaGun".equals(str) ? e.getString("isBaGun", AbsoluteConst.FALSE) : "disableNmeaListener".equals(str) ? e.getString("disableNmeaListener", AbsoluteConst.FALSE) : "disableStatusListener".equals(str) ? e.getString("disableStatusListener", AbsoluteConst.FALSE) : "";
    }

    public static String getExtraKey() {
        return f545c;
    }

    public static String getKey() {
        return b;
    }

    public static boolean isLoadLibraryEnabled() {
        return a;
    }

    public static boolean isUploadGpsForNavi() {
        return d;
    }

    public static void setDebuggable(boolean z) {
        f8.a = z;
    }

    public static void setExtraData(String str, String str2) {
        if ("isBaGun".equals(str)) {
            e.putString("isBaGun", str2);
            e.putString("disableNmeaListener", str2);
            e.putString("disableStatusListener", str2);
            return;
        }
        if ("totalLogFilesMaxSize".equals(str)) {
            int i = Integer.parseInt(str2);
            if (i >= 10485760) {
                o7.i = i;
                return;
            }
            return;
        }
        if (AbsoluteConst.EVENTS_WEBAPP_FOREGROUND.equals(str)) {
            isForeground = Boolean.parseBoolean(str2);
            return;
        }
        if ("startCoreLog".equals(str)) {
            boolean z = Boolean.parseBoolean(str2);
            startCoreLog = z;
            if (z) {
                l5.k().e();
                return;
            } else {
                l5.k().c();
                return;
            }
        }
        if ("disableNmeaListener".equals(str)) {
            e.putString("disableNmeaListener", str2);
        } else if ("disableStatusListener".equals(str)) {
            e.putString("disableStatusListener", str2);
        }
    }

    public static boolean setExtraKey(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        f545c = str;
        return true;
    }

    public static boolean setKey(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        b = str;
        return true;
    }

    public static void setLoadLibraryEnabled(boolean z) {
        a = z;
    }

    public static void setUploadGpsForNavi(boolean z) {
        d = z;
    }

    public static void starRtkLog(boolean z) {
        f8.a(z);
    }
}
