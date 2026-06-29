package io.dcloud.p036e.p038c;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICore;
import io.dcloud.common.DHInterface.IOnCreateSplashView;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.feature.internal.sdk.SDK;
import java.io.File;

/* JADX INFO: renamed from: io.dcloud.e.c.d */
/* JADX INFO: loaded from: classes2.dex */
public class C2065d {

    /* JADX INFO: renamed from: a */
    Context f5531a;

    /* JADX INFO: renamed from: b */
    C2064c f5532b;

    /* JADX INFO: renamed from: c */
    private long f5533c = 0;

    public C2065d(Context context, ICore.ICoreStatusListener iCoreStatusListener) {
        this.f5532b = null;
        this.f5531a = context;
        this.f5532b = C2064c.m5733a(context, iCoreStatusListener);
    }

    @Deprecated
    /* JADX INFO: renamed from: a */
    public ICore m5751a() {
        return this.f5532b;
    }

    /* JADX INFO: renamed from: a */
    public void m5755a(Activity activity, Bundle bundle, SDK.IntegratedMode integratedMode, IOnCreateSplashView iOnCreateSplashView) {
        Bundle extras;
        if (iOnCreateSplashView != null && integratedMode != SDK.IntegratedMode.WEBAPP && integratedMode != SDK.IntegratedMode.WEBVIEW) {
            iOnCreateSplashView.onCreateSplash(null);
        }
        this.f5532b.m5744a(activity, bundle, integratedMode);
        Intent intent = activity.getIntent();
        String string = (intent == null || (extras = intent.getExtras()) == null) ? null : extras.getString("appid");
        if (PdrUtil.isEmpty(string)) {
            string = BaseInfo.sDefaultBootApp;
        }
        if (SDK.isUniMPSDK()) {
            m5750a(activity, (Intent) null, (IOnCreateSplashView) null, string);
        } else if (m5757a(intent, string) && BaseInfo.sRuntimeMode == null) {
            m5750a(activity, activity.getIntent(), (IOnCreateSplashView) null, string);
        }
    }

    /* JADX INFO: renamed from: b */
    public Context m5758b() {
        return this.f5531a;
    }

    /* JADX INFO: renamed from: b */
    public void m5759b(Activity activity) {
        this.f5533c = System.currentTimeMillis();
        Logger.m5250i("onResume resumeTime=" + this.f5533c);
        this.f5532b.m5748c(activity);
    }

    /* JADX INFO: renamed from: c */
    public boolean m5760c(Activity activity) {
        Logger.m5250i("onStop");
        if (!this.f5532b.m5749d(activity)) {
            return false;
        }
        this.f5532b = null;
        return true;
    }

    /* JADX INFO: renamed from: a */
    boolean m5757a(Intent intent, String str) {
        boolean booleanExtra = intent.getBooleanExtra(IntentConst.WEBAPP_ACTIVITY_HAS_STREAM_SPLASH, false);
        if (booleanExtra) {
            if (TextUtils.isEmpty(str)) {
                str = intent.getStringExtra("appid");
            }
            String str2 = BaseInfo.sCacheFsAppsPath + str + "/www/";
            if (new File(str2).exists()) {
                File file = new File(str2 + "/manifest.json");
                if (file.exists() && file.length() > 0) {
                    return true;
                }
            }
            if (intent.hasExtra(IntentConst.DIRECT_PAGE) && BaseInfo.isWap2AppAppid(str)) {
                return true;
            }
        }
        return !booleanExtra;
    }

    /* JADX INFO: renamed from: a */
    public IApp m5750a(Activity activity, Intent intent, IOnCreateSplashView iOnCreateSplashView, String str) {
        String strObtainArgs = IntentConst.obtainArgs(intent, str);
        Logger.m5250i("onStart appid=" + str + ";intentArgs=" + strObtainArgs);
        if (iOnCreateSplashView == null) {
            this.f5532b.m5745a(activity, str, strObtainArgs);
            return null;
        }
        return this.f5532b.m5741a(activity, str, strObtainArgs, iOnCreateSplashView);
    }

    /* JADX INFO: renamed from: a */
    public boolean m5756a(Activity activity, ISysEventListener.SysEventType sysEventType, Object obj) {
        if (!m5757a(activity.getIntent(), (String) null) && !"all".equalsIgnoreCase(BaseInfo.sSplashExitCondition)) {
            return false;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j = this.f5533c;
        if (jCurrentTimeMillis - j > 500) {
            return this.f5532b.onActivityExecute(activity, sysEventType, obj);
        }
        return j > 0 && sysEventType == ISysEventListener.SysEventType.onKeyUp;
    }

    /* JADX INFO: renamed from: a */
    public void m5752a(Activity activity) {
        Logger.m5250i("onPause");
        this.f5532b.m5747b(activity);
        this.f5533c = 0L;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: a */
    public void m5754a(Activity activity, Intent intent) {
        Bundle extras;
        String string = (intent == null || (extras = intent.getExtras()) == null) ? null : extras.getString("appid");
        String strObtainArgs = IntentConst.obtainArgs(intent, string);
        if (!PdrUtil.isEmpty(string)) {
            this.f5532b.m5742a(activity, string, strObtainArgs, activity instanceof IOnCreateSplashView ? (IOnCreateSplashView) activity : null, intent.getBooleanExtra(IntentConst.EXE_NEW_INTENT, true));
        } else {
            this.f5532b.onActivityExecute(activity, ISysEventListener.SysEventType.onNewIntent, strObtainArgs);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5753a(Activity activity, int i) {
        Logger.m5251i(Logger.LAYOUT_TAG, "onConfigurationChanged pConfig=" + i);
        this.f5532b.onActivityExecute(activity, ISysEventListener.SysEventType.onConfigurationChanged, 1);
    }
}
