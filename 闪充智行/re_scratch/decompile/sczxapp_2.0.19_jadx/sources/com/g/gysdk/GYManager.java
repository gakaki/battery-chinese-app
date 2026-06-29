package com.g.gysdk;

import android.content.Context;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.cmic.sso.sdk.AuthRegisterViewConfig;
import com.g.gysdk.a.ac;
import com.g.gysdk.a.ao;
import com.g.gysdk.a.ay;
import com.g.gysdk.a.c;
import com.g.gysdk.a.d;
import com.g.gysdk.a.t;
import com.g.gysdk.cta.AuthPageListener;
import com.g.gysdk.cta.ELoginThemeConfig;
import com.getui.gtc.dim.Caller;
import com.getui.gtc.dim.DimManager;
import io.dcloud.common.constant.AbsoluteConst;

/* JADX INFO: loaded from: classes.dex */
public class GYManager {
    public static final int TIMEOUT_MAX = 20000;
    public static final int TIMEOUT_MIN = 1000;

    private static class a {
        private static final GYManager a = new GYManager();
    }

    private static int a(int i) {
        StringBuilder sb;
        String str;
        if (i < 0) {
            sb = new StringBuilder("GyManager.checkTimeout:");
            sb.append(i);
            str = " < 0, change to:20000";
        } else {
            if (i < 1000) {
                ao.b("GyManager.checkTimeout:" + i + " too small, change to:1000");
                return 1000;
            }
            if (i <= 20000) {
                return i;
            }
            sb = new StringBuilder("GyManager.checkTimeout:");
            sb.append(i);
            str = " too large, change to:20000";
        }
        sb.append(str);
        ao.b(sb.toString());
        return 20000;
    }

    private void b(int i) {
        ao.b(ao.d("GyManager.setTestMode").a("test", i).toString());
        d.a = i;
    }

    public static GYManager getInstance() {
        return a.a;
    }

    @Deprecated
    public void addRegisterViewConfig(String str, AuthRegisterViewConfig authRegisterViewConfig) {
        ao.b(ao.d("Deprecated GyManager.addRegisterViewConfig").a("id", str).a("viewConfig", authRegisterViewConfig).a("please use", "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created").toString());
        com.g.gysdk.cta.b.a().a(str, authRegisterViewConfig);
    }

    @Deprecated
    public void cancelELogin() {
        ao.b(ao.d("Deprecated GyManager.cancelELogin").a("please use", "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created").toString());
        com.g.gysdk.cta.b.a().c();
    }

    public void eAccountLogin(EloginActivityParam eloginActivityParam, int i, GyCallBack gyCallBack) {
        d.m = 3;
        d.n = eloginActivityParam == null ? 1 : 3;
        ao.a(ao.d("GyManager.eAccountLogin").a("activityParam", eloginActivityParam).a("gyCallBack", gyCallBack).toString());
        c.a(true, eloginActivityParam, a(i), new com.g.gysdk.a(gyCallBack, true));
    }

    @Deprecated
    public void eAccountLogin(ELoginThemeConfig eLoginThemeConfig, GyCallBack gyCallBack) {
        d.m = 2;
        d.n = eLoginThemeConfig == null ? 1 : 2;
        ao.b(ao.d("Deprecated GyManager.eAccountLogin").a("themeConfig", eLoginThemeConfig).a("gyCallBack", gyCallBack).a("please use", "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created").toString());
        com.g.gysdk.cta.b.a().a(eLoginThemeConfig, new com.g.gysdk.a(gyCallBack, true));
    }

    public void ePreLogin(int i, GyCallBack gyCallBack) {
        ao.a(ao.d("GyManager.ePreLogin").a("timeout", i).a("gyCallBack", gyCallBack).toString());
        c.a(a(i), new com.g.gysdk.a(gyCallBack, true));
    }

    @Deprecated
    public void finishAuthActivity() {
        ao.b(ao.d("Deprecated GyManager.finishAuthActivity").a("please use", "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created").toString());
        com.g.gysdk.cta.b.a().b();
    }

    public GyPreloginResult getPreLoginResult() {
        ao.a(ao.d("GyManager.getPreLoginResult").toString());
        return c.a();
    }

    public int getSimCount(Context context) {
        return ay.a(context);
    }

    public void getVerifyToken(String str, int i, GyCallBack gyCallBack) {
        ao.a(ao.d("GyManager.getVerifyToken").a("phone", str).a("timeout", i).a("gyCallBack", gyCallBack).toString());
        c.a(str, a(i), new com.g.gysdk.a(gyCallBack, true));
    }

    public String getVersion() {
        return "GY-3.2.0.0";
    }

    public void init(Context context, GyCallBack gyCallBack) {
        init(GyConfig.with(context).callBack(gyCallBack).build());
    }

    public void init(GyConfig gyConfig) {
        if (gyConfig == null) {
            ao.c("GyManager.init gyConfig==null");
            return;
        }
        d.l = 2;
        ao.b = gyConfig.i;
        t.a().a(gyConfig);
        d.a(gyConfig.h);
        ao.a("GyManager.init " + gyConfig);
        c.a(gyConfig.a, new com.g.gysdk.a(gyConfig.l, false));
    }

    public boolean isPreLoginResultValid() {
        ao.a(ao.d("GyManager.isPreLoginResultValid").toString());
        return c.a(true);
    }

    @Deprecated
    public boolean isPrivacyChecked() {
        ao.b(ao.d("Deprecated GyManager.isPrivacyChecked").a("please use", "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created").toString());
        return com.g.gysdk.cta.b.a().j();
    }

    @Deprecated
    public void login(int i, ELoginThemeConfig eLoginThemeConfig, GyCallBack gyCallBack) {
        d.m = 1;
        d.n = eLoginThemeConfig == null ? 1 : 2;
        ao.b(ao.d("Deprecated GYManager.login").a("timeout", i).a(BindingXConstants.KEY_CONFIG, eLoginThemeConfig).a("gyCallBack", gyCallBack).a("please contact", "us").toString());
        com.g.gysdk.cta.b.a().a(a(i), eLoginThemeConfig, new com.g.gysdk.a(gyCallBack, true));
    }

    public void preInit(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context cannot be null");
        }
        com.g.gysdk.view.c.a().a(context);
    }

    public void releaseAll() {
        com.g.gysdk.view.c.a().b();
    }

    public void releaseNetwork() {
        ac.a().e();
    }

    public void requestNetwork(Context context) {
        ac.a().a(context);
    }

    public boolean setAdvertisingIdEnable(Context context, boolean z) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-9-1", Caller.GY.name(), String.valueOf(z));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setAdvertisingIdInterval(Context context, long j) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-9-2", Caller.GY.name(), String.valueOf(j * 3600000));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setAppListInterval(Context context, long j) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-1-2", Caller.GY.name(), String.valueOf(j * 3600000));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    @Deprecated
    public void setAuthPageListener(AuthPageListener authPageListener) {
        ao.b(ao.d("Deprecated GyManager.setAuthPageListener").a("authPageListener", authPageListener).a("please use", "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created").toString());
        com.g.gysdk.cta.b.a().a(authPageListener);
    }

    public boolean setCellInfoEnable(Context context, boolean z) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-10-1", Caller.GY.name(), String.valueOf(z));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setCellInfoInterval(Context context, long j) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-10-2", Caller.GY.name(), String.valueOf(j * 1000));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public void setChannel(String str) {
        ao.b(ao.d("GyManager.setChannel").a(AbsoluteConst.XML_CHANNEL, str).toString());
        d.a(str);
    }

    public void setDebug(boolean z) {
        ao.a(ao.d("GyManager.setDebug").a("isDebug", z).toString());
        ao.b = z;
    }

    public void setELoginDebug(boolean z) {
        ao.a(ao.d("GyManager.setELoginDebug").a("debug", z).toString());
        t.a().a(z);
    }

    public boolean setIccidEnable(Context context, boolean z) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-7-1", Caller.GY.name(), String.valueOf(z));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setIccidInterval(Context context, long j) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-7-2", Caller.GY.name(), String.valueOf(j * 3600000));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setImeiEnable(Context context, boolean z) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-4-1", Caller.GY.name(), String.valueOf(z));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setImeiInterval(Context context, long j) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-4-2", Caller.GY.name(), String.valueOf(j * 3600000));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setImsiEnable(Context context, boolean z) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-5-1", Caller.GY.name(), String.valueOf(z));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setImsiInterval(Context context, long j) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-5-2", Caller.GY.name(), String.valueOf(j * 3600000));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setLocationInterval(Context context, long j) {
        try {
            long j2 = j * 1000;
            return DimManager.getInstance().setSetting(context, "dim-2-3-3-2", Caller.GY.name(), String.valueOf(j2)) && DimManager.getInstance().setSetting(context, "dim-2-3-2-2", Caller.GY.name(), String.valueOf(j2)) && DimManager.getInstance().setSetting(context, "dim-2-3-13-2", Caller.GY.name(), String.valueOf(j2));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setMacEnable(Context context, boolean z) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-6-1", Caller.GY.name(), String.valueOf(z));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setMacInterval(Context context, long j) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-6-2", Caller.GY.name(), String.valueOf(j * 3600000));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setSecurity(Context context, boolean z) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-1-1", Caller.GY.name(), String.valueOf(z)) && DimManager.getInstance().setSetting(context, "dim-2-3-3-1", Caller.GY.name(), String.valueOf(z)) && DimManager.getInstance().setSetting(context, "dim-2-3-2-1", Caller.GY.name(), String.valueOf(z)) && DimManager.getInstance().setSetting(context, "dim-2-3-13-1", Caller.GY.name(), String.valueOf(z));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setSerialNumberEnable(Context context, boolean z) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-8-1", Caller.GY.name(), String.valueOf(z));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public boolean setSerialNumberInterval(Context context, long j) {
        try {
            return DimManager.getInstance().setSetting(context, "dim-2-3-8-2", Caller.GY.name(), String.valueOf(j * 3600000));
        } catch (Throwable th) {
            ao.b(th);
            return false;
        }
    }

    public void setTestMode(boolean z, boolean z2) {
        if (z || z2) {
            ao.c(ao.d("单元测试模式，仅用于调试！\nGyManager.setTestMode").a("onlyDebugUI", z).a("notTokenUpload", z2).toString());
        }
        b((z ? 1 : 0) | (z2 ? 2 : 0));
    }

    @Deprecated
    public void stopLoading() {
        ao.b(ao.d("Deprecated GyManager.stopLoading").a("please use", "eAccountLogin(EloginActivityParam, int, GyCallBack) on your activity created").toString());
        com.g.gysdk.cta.b.a().k();
    }

    public void verifyPhoneNumber(String str, String str2, String str3, int i, GyCallBack gyCallBack) {
        ao.a(ao.d("GYManager.verifyPhoneNumber").a("accessCode", str).a("processId", str2).a("phone", str3).a("operatorType", i).a("gyCallBack", gyCallBack).toString());
        c.a(str, str2, str3, i, -1, new com.g.gysdk.a(gyCallBack, false));
    }
}
