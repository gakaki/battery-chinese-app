package io.dcloud;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.view.View;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IWaiter;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.language.LanguageUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.p036e.p038c.C2063b;

/* JADX INFO: renamed from: io.dcloud.a */
/* JADX INFO: loaded from: classes.dex */
public class C1849a {

    /* JADX INFO: renamed from: a */
    private static Class f4765a;

    /* JADX INFO: renamed from: a */
    public static void m5118a(Application application) {
        IWaiter iWaiterM5121b = m5121b();
        if (iWaiterM5121b != null) {
            iWaiterM5121b.doForFeature("onAppCreate", application);
        }
    }

    /* JADX INFO: renamed from: b */
    private static IWaiter m5121b() {
        if (m5122c()) {
            try {
                Object objInvoke = f4765a.getMethod("self", new Class[0]).invoke(null, new Object[0]);
                if (objInvoke instanceof IWaiter) {
                    return (IWaiter) objInvoke;
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public static void m5119a(Context context) {
        IWaiter iWaiterM5121b = m5121b();
        DeviceInfo.sApplicationContext = context;
        if (iWaiterM5121b != null) {
            iWaiterM5121b.doForFeature("onAppAttachBaseContext", context);
        }
    }

    /* JADX INFO: renamed from: c */
    public static boolean m5122c() {
        if (f4765a != null) {
            return true;
        }
        try {
            f4765a = Class.forName("io.dcloud.feature.gg.AolFeatureImplMgr");
        } catch (Exception unused) {
        }
        return f4765a != null;
    }

    /* JADX INFO: renamed from: a */
    public static Object m5117a(Context context, String str, String str2, Object obj) {
        IWaiter iWaiterM5121b;
        if (SDK.isUniMPSDK()) {
            return null;
        }
        if ((!PdrUtil.checkIntl() || ((PdrUtil.checkIntl() && LanguageUtil.getDeviceDefCountry().equalsIgnoreCase(C2063b.m5732c().decryptStr("GJ", (byte) 4))) || (PdrUtil.checkIntl() && m5120a()))) && (iWaiterM5121b = m5121b()) != null) {
            return iWaiterM5121b.doForFeature(str2, new Object[]{context, str, obj});
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m5120a() {
        IWaiter iWaiterM5121b = m5121b();
        if (iWaiterM5121b != null) {
            return ((Boolean) iWaiterM5121b.doForFeature("adc", null)).booleanValue();
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public static View m5116a(Activity activity, ICallBack iCallBack, String str) {
        IWaiter iWaiterM5121b = m5121b();
        if (iWaiterM5121b != null) {
            return (View) iWaiterM5121b.doForFeature("onCreateAdSplash", new Object[]{activity, iCallBack, str});
        }
        return null;
    }
}
