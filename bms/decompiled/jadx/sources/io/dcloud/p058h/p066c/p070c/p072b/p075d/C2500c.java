package io.dcloud.p058h.p066c.p070c.p072b.p075d;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.sdk.core.DCloudAOLManager;
import java.lang.reflect.Field;
import java.util.Locale;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.d.c */
/* JADX INFO: loaded from: classes.dex */
public class C2500c {
    /* JADX INFO: renamed from: a */
    public static Object m6790a() {
        try {
            Class<?> cls = Class.forName("io.dcloud.common.util.BaseInfo");
            Field declaredField = cls.getDeclaredField("sBaseVersion");
            declaredField.setAccessible(true);
            return declaredField.get(cls);
        } catch (ClassNotFoundException | IllegalAccessException | NoSuchFieldException unused) {
            return DCloudAOLManager.getVersion();
        }
    }

    /* JADX INFO: renamed from: c */
    public static int m6793c() {
        return 0;
    }

    /* JADX INFO: renamed from: b */
    public static String m6792b() {
        try {
            return Build.VERSION.SDK_INT >= 21 ? Locale.forLanguageTag((String) Class.forName("android.os.SystemProperties").getMethod("get", String.class).invoke(null, "persist.sys.locale")).getCountry() : Locale.getDefault().getCountry();
        } catch (Exception unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m6791a(Context context) {
        String string;
        String packageName = context.getPackageName();
        try {
            string = context.getPackageManager().getApplicationInfo(packageName, 128).metaData.getString("DCLOUD_STREAMAPP_CHANNEL");
        } catch (Exception unused) {
            string = null;
        }
        if (!TextUtils.isEmpty(string)) {
            return string;
        }
        return packageName + "|" + C2482a.m6616d().m6621b().getAppId() + "|" + C2482a.m6616d().m6621b().getAdId();
    }
}
