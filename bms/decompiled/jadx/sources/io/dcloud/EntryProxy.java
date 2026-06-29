package io.dcloud;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.webkit.CookieSyncManager;
import android.widget.FrameLayout;
import com.dcloud.android.widget.toast.ToastCompat;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.common.DHInterface.ICore;
import io.dcloud.common.DHInterface.IOnCreateSplashView;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.core.p031ui.DCKeyboardManager;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.RuningAcitvityUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.p036e.p038c.C2065d;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class EntryProxy {

    /* JADX INFO: renamed from: a */
    public static boolean f4677a = false;

    /* JADX INFO: renamed from: b */
    private static EntryProxy f4678b;

    /* JADX INFO: renamed from: c */
    private ArrayList<Activity> f4679c = new ArrayList<>(1);

    /* JADX INFO: renamed from: d */
    boolean f4680d = false;

    /* JADX INFO: renamed from: e */
    C2065d f4681e = null;

    private EntryProxy() {
    }

    private void clearData() {
        Logger.m5244d("EntryProxy", " clearData");
        f4678b = null;
        f4677a = false;
        this.f4680d = false;
        AndroidResources.clearData();
        BaseInfo.clearData();
        this.f4681e = null;
    }

    public static EntryProxy getInstnace() {
        return f4678b;
    }

    public void destroy(Activity activity) {
        onStop(activity);
    }

    public boolean didCreate() {
        return this.f4680d;
    }

    public Activity getEntryActivity() {
        if (this.f4679c.size() > 0) {
            return this.f4679c.get(0);
        }
        return null;
    }

    public void onConfigurationChanged(Activity activity, int i) {
        C2065d c2065d = this.f4681e;
        if (c2065d != null) {
            c2065d.m5753a(activity, i);
        }
    }

    @Deprecated
    public boolean onCreate(Bundle bundle, FrameLayout frameLayout, SDK.IntegratedMode integratedMode, IOnCreateSplashView iOnCreateSplashView) {
        return onCreate(bundle, integratedMode, iOnCreateSplashView);
    }

    public void onNewIntent(Activity activity, Intent intent) {
        C2065d c2065d = this.f4681e;
        if (c2065d != null) {
            c2065d.m5754a(activity, intent);
        }
    }

    public void onPause(Activity activity) {
        C2065d c2065d = this.f4681e;
        if (c2065d != null) {
            c2065d.m5752a(activity);
        }
        CookieSyncManager.getInstance().stopSync();
    }

    public void onResume(Activity activity) {
        C2065d c2065d = this.f4681e;
        if (c2065d != null) {
            c2065d.m5759b(activity);
        }
        CookieSyncManager.getInstance().startSync();
    }

    public void onStop(Activity activity) {
        C2065d c2065d;
        try {
            DCKeyboardManager.getInstance().onStop();
            RuningAcitvityUtil.isRuningActivity = false;
            BaseInfo.isFirstRun = false;
            this.f4679c.remove(activity);
            if (this.f4679c.size() == 0 && ((c2065d = this.f4681e) == null || c2065d.m5760c(activity))) {
                clearData();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static EntryProxy init(Activity activity, ICore.ICoreStatusListener iCoreStatusListener) {
        f4677a = true;
        Context applicationContext = activity.getApplicationContext();
        DCLoudApplicationImpl.self().setContext(applicationContext);
        AndroidResources.initAndroidResources(applicationContext);
        EntryProxy entryProxy = f4678b;
        if (entryProxy != null) {
            entryProxy.f4681e.m5751a().setmCoreListener(iCoreStatusListener);
            if (f4678b.f4681e.m5758b() != applicationContext) {
                f4678b.destroy(activity);
            }
        }
        if (f4678b == null) {
            f4678b = new EntryProxy();
            CookieSyncManager.createInstance(applicationContext);
            f4678b.f4681e = new C2065d(applicationContext, iCoreStatusListener);
        }
        f4678b.f4679c.add(activity);
        return f4678b;
    }

    public ICore getCoreHandler() {
        C2065d c2065d = this.f4681e;
        if (c2065d != null) {
            return c2065d.m5751a();
        }
        return null;
    }

    public boolean onActivityExecute(Activity activity, ISysEventListener.SysEventType sysEventType, Object obj) {
        C2065d c2065d = this.f4681e;
        if (c2065d != null) {
            return c2065d.m5756a(activity, sysEventType, obj);
        }
        return false;
    }

    @Deprecated
    public boolean onCreate(Bundle bundle, SDK.IntegratedMode integratedMode, IOnCreateSplashView iOnCreateSplashView) {
        return onCreate(this.f4679c.get(r0.size() - 1), bundle, integratedMode, iOnCreateSplashView);
    }

    public boolean onCreate(Activity activity, Bundle bundle, SDK.IntegratedMode integratedMode, IOnCreateSplashView iOnCreateSplashView) {
        RuningAcitvityUtil.isRuningActivity = true;
        DCKeyboardManager.getInstance().onCreate(activity);
        AndroidResources.initAndroidResources(activity.getBaseContext());
        this.f4681e.m5755a(activity, bundle, integratedMode, iOnCreateSplashView);
        if (BaseInfo.SyncDebug && !activity.getPackageName().equals(activity.getResources().getString(PdrR.DCLOUD_PACKAGE_NAME_BASE))) {
            ToastCompat.makeText((Context) activity, PdrR.DCLOUD_SYNC_DEBUD_MESSAGE, 0).show();
        }
        return true;
    }

    @Deprecated
    public boolean onCreate(Bundle bundle) {
        return onCreate(bundle, (FrameLayout) null, (SDK.IntegratedMode) null, (IOnCreateSplashView) null);
    }

    public static EntryProxy init(Activity activity) {
        return init(activity, null);
    }
}
