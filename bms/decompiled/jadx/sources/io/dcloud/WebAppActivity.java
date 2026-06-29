package io.dcloud;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.text.TextUtils;
import android.util.Log;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import androidtranscoder.format.MediaFormatExtraConstants;
import com.bumptech.glide.Glide;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.application.DCloudApplication;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.DHInterface.SplashView;
import io.dcloud.common.DHInterface.message.ActionBus;
import io.dcloud.common.DHInterface.message.action.WebActivityOnDestroyAction;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.p029ui.FrameSwitchView;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MobilePhoneModel;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.constant.StringConst;
import io.dcloud.common.core.p031ui.DCKeyboardManager;
import io.dcloud.common.core.p031ui.TabBarWebviewMgr;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.ImageLoaderUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.ShortCutUtil;
import io.dcloud.common.util.TestUtil;
import io.dcloud.common.util.language.LanguageUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.feature.internal.splash.ISplash;
import io.dcloud.feature.internal.splash.SplashViewDBackground;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.Serializable;
import java.lang.ref.SoftReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class WebAppActivity extends AbstractActivityC1852b {
    public static final long ONE_SECOND = 1000;
    public static final long SPLASH_SECOND = 5000;
    protected boolean mSplashShowing;

    /* JADX INFO: renamed from: n */
    private AlertDialog f4694n;

    /* JADX INFO: renamed from: o */
    private boolean f4695o;

    /* JADX INFO: renamed from: r */
    BroadcastReceiver f4698r;

    /* JADX INFO: renamed from: s */
    private C1842f f4699s;

    /* JADX INFO: renamed from: t */
    private HomeKeyEventBroadcastReceiver f4700t;

    /* JADX INFO: renamed from: u */
    private Context f4701u;

    /* JADX INFO: renamed from: x */
    private ArrayList<ICallBack> f4704x;

    /* JADX INFO: renamed from: p */
    private Handler f4696p = new Handler();

    /* JADX INFO: renamed from: q */
    private final String f4697q = "remove-app_action";

    /* JADX INFO: renamed from: v */
    Bitmap f4702v = null;
    protected View mSplashView = null;

    /* JADX INFO: renamed from: w */
    long f4703w = 0;

    /* JADX INFO: renamed from: y */
    boolean f4705y = false;

    /* JADX INFO: renamed from: z */
    View f4706z = null;

    /* JADX INFO: renamed from: A */
    boolean f4688A = false;

    /* JADX INFO: renamed from: B */
    boolean f4689B = true;

    /* JADX INFO: renamed from: C */
    FrameLayout f4690C = null;

    /* JADX INFO: renamed from: D */
    LinearLayout f4691D = null;

    /* JADX INFO: renamed from: E */
    FrameLayout f4692E = null;

    /* JADX INFO: renamed from: F */
    ICallBack f4693F = null;

    /* JADX INFO: loaded from: classes2.dex */
    public static class HomeKeyEventBroadcastReceiver extends BroadcastReceiver {
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String stringExtra;
            if (!intent.getAction().equals("android.intent.action.CLOSE_SYSTEM_DIALOGS") || (stringExtra = intent.getStringExtra("reason")) == null) {
                return;
            }
            if (stringExtra.equals("homekey") || stringExtra.equals("recentapps")) {
                DCLoudApplicationImpl.self().onApp2Back();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebAppActivity$a */
    /* JADX INFO: loaded from: classes2.dex */
    class C1837a extends BroadcastReceiver {
        C1837a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action;
            action = intent.getAction();
            action.hashCode();
            action.hashCode();
            switch (action) {
                case "android.intent.action.BATTERY_CHANGED":
                    int intExtra = intent.getIntExtra(MediaFormatExtraConstants.KEY_LEVEL, 0);
                    double intExtra2 = intent.getIntExtra("temperature", 0);
                    Double.isNaN(intExtra2);
                    AppRuntime.setBatteryLevel(intExtra);
                    AppRuntime.setTemperature((int) (intExtra2 / 10.0d));
                    break;
                case "android.intent.action.LOCALE_CHANGED":
                    LanguageUtil.updateDeviceDefLocalLanguage(Locale.getDefault());
                    break;
                case "com.huawei.intent.action.CLICK_STATUSBAR":
                    WebAppActivity webAppActivity = WebAppActivity.this;
                    if (webAppActivity.f4690C != null && webAppActivity.f4704x != null) {
                        Iterator it = WebAppActivity.this.f4704x.iterator();
                        while (it.hasNext()) {
                            ((ICallBack) it.next()).onCallBack(1, action);
                        }
                        break;
                    }
                    break;
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebAppActivity$b */
    /* JADX INFO: loaded from: classes2.dex */
    class C1838b implements ICallBack {
        C1838b() {
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            if (i != 1) {
                return null;
            }
            WebAppActivity webAppActivity = WebAppActivity.this;
            if (webAppActivity.f4693F == null) {
                webAppActivity.f4688A = true;
                return null;
            }
            webAppActivity.closeAppStreamSplash((String) obj);
            WebAppActivity.this.f4688A = false;
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebAppActivity$c */
    /* JADX INFO: loaded from: classes2.dex */
    class DialogInterfaceOnClickListenerC1839c implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f4709a;

        DialogInterfaceOnClickListenerC1839c(String str) {
            this.f4709a = str;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            WebAppActivity.this.m5076b(this.f4709a, 1);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebAppActivity$d */
    /* JADX INFO: loaded from: classes2.dex */
    class DialogInterfaceOnClickListenerC1840d implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f4711a;

        DialogInterfaceOnClickListenerC1840d(String str) {
            this.f4711a = str;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            WebAppActivity webAppActivity = WebAppActivity.this;
            webAppActivity.updateParam("closewebapp", webAppActivity.that);
            WebAppActivity.this.m5076b(this.f4711a, 0);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebAppActivity$e */
    /* JADX INFO: loaded from: classes2.dex */
    class DialogInterfaceOnKeyListenerC1841e implements DialogInterface.OnKeyListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f4713a;

        DialogInterfaceOnKeyListenerC1841e(String str) {
            this.f4713a = str;
        }

        @Override // android.content.DialogInterface.OnKeyListener
        public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
            if (keyEvent.getAction() != 1 || i != 4) {
                return false;
            }
            WebAppActivity webAppActivity = WebAppActivity.this;
            webAppActivity.updateParam("closewebapp", webAppActivity.that);
            WebAppActivity.this.m5076b(this.f4713a, 0);
            return true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebAppActivity$f */
    /* JADX INFO: loaded from: classes2.dex */
    private class C1842f implements DCLoudApplicationImpl.ActivityStatusListener {

        /* JADX INFO: renamed from: a */
        private SoftReference<Activity> f4715a;

        public C1842f(Activity activity) {
            this.f4715a = new SoftReference<>(activity);
        }

        @Override // io.dcloud.application.DCLoudApplicationImpl.ActivityStatusListener
        public void onBack() {
            if (AppRuntime.hasPrivacyForNotShown(this.f4715a.get())) {
                return;
            }
            Activity activity = this.f4715a.get();
            if (activity.isDestroyed() || activity.isFinishing()) {
                return;
            }
            try {
                Class<?> cls = Class.forName("io.dcloud.feature.gg.dcloud.dcmgr.SIAolManager");
                cls.getMethod("load", Activity.class).invoke(cls.getMethod("getInstance", new Class[0]).invoke(null, new Object[0]), activity);
            } catch (Exception unused) {
            }
        }

        @Override // io.dcloud.application.DCLoudApplicationImpl.ActivityStatusListener
        public void onFront() {
            if (AppRuntime.hasPrivacyForNotShown(this.f4715a.get())) {
                return;
            }
            Activity activity = this.f4715a.get();
            if (activity.isDestroyed() || activity.isFinishing()) {
                return;
            }
            try {
                Class<?> cls = Class.forName("io.dcloud.feature.gg.dcloud.dcmgr.SIAolManager");
                cls.getMethod(AbsoluteConst.EVENTS_WEBVIEW_SHOW, Activity.class).invoke(cls.getMethod("getInstance", new Class[0]).invoke(null, new Object[0]), activity);
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebAppActivity$g */
    /* JADX INFO: loaded from: classes2.dex */
    class C1843g extends RelativeLayout {

        /* JADX INFO: renamed from: a */
        int f4717a;

        /* JADX INFO: renamed from: b */
        float f4718b;

        /* JADX INFO: renamed from: c */
        int f4719c;

        /* JADX INFO: renamed from: d */
        Paint f4720d;

        /* JADX INFO: renamed from: e */
        int f4721e;

        /* JADX INFO: renamed from: f */
        int f4722f;

        /* JADX INFO: renamed from: g */
        int f4723g;

        /* JADX INFO: renamed from: io.dcloud.WebAppActivity$g$a */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                C1843g c1843g = C1843g.this;
                int i = c1843g.f4723g - 5;
                c1843g.f4723g = i;
                if (i > 0) {
                    c1843g.postDelayed(this, 5L);
                } else {
                    ViewGroup viewGroup = (ViewGroup) c1843g.getParent();
                    if (viewGroup != null) {
                        viewGroup.removeView(C1843g.this);
                    }
                }
                C1843g.this.invalidate();
            }
        }

        /* JADX INFO: renamed from: io.dcloud.WebAppActivity$g$b */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                C1843g c1843g = C1843g.this;
                int i = c1843g.f4722f;
                int i2 = c1843g.f4721e;
                int i3 = 10;
                int i4 = (i - i2) / 10;
                if (i4 <= 10) {
                    i3 = 1;
                    if (i4 >= 1) {
                        i3 = i4;
                    }
                }
                int i5 = i2 + i3;
                c1843g.f4721e = i5;
                if (i > i5) {
                    c1843g.postDelayed(this, 5L);
                } else if (i >= c1843g.f4717a) {
                    c1843g.m5088a();
                }
                C1843g.this.invalidate();
            }
        }

        /* JADX INFO: renamed from: a */
        void m5088a() {
            postDelayed(new a(), 50L);
        }

        /* JADX INFO: renamed from: b */
        void m5090b() {
            m5089a(100);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            this.f4720d.setColor(Color.argb(this.f4723g, 26, 173, 25));
            float f = this.f4719c;
            canvas.drawRect(0.0f, f, this.f4721e, f + this.f4718b, this.f4720d);
        }

        @Override // android.widget.RelativeLayout, android.view.View
        protected void onMeasure(int i, int i2) {
            super.onMeasure(i, i2);
            setMeasuredDimension(this.f4717a, this.f4719c + ((int) this.f4718b));
        }

        C1843g(Context context) {
            super(context);
            this.f4719c = 0;
            this.f4720d = new Paint();
            this.f4721e = 0;
            this.f4722f = 0;
            this.f4723g = 255;
            this.f4717a = context.getResources().getDisplayMetrics().widthPixels;
            int i = context.getResources().getDisplayMetrics().heightPixels;
            if (i == 1280) {
                this.f4718b = 6.0f;
            } else if (i != 1920) {
                this.f4718b = context.getResources().getDisplayMetrics().heightPixels * 0.0045f;
            } else {
                this.f4718b = 9.0f;
            }
        }

        /* JADX INFO: renamed from: a */
        void m5089a(int i) {
            int i2 = (this.f4717a * i) / 100;
            if (this.f4721e >= this.f4722f) {
                postDelayed(new b(), 5L);
            }
            this.f4722f = i2;
        }
    }

    /* JADX INFO: renamed from: b */
    private String m5075b(String str) {
        if (DCloudAdapterUtil.isPlugin()) {
            return null;
        }
        try {
            ApplicationInfo applicationInfo = this.that.getPackageManager().getApplicationInfo(getPackageName(), 128);
            Bundle bundle = applicationInfo != null ? applicationInfo.metaData : null;
            if (bundle == null || PdrUtil.isEmpty(bundle.get(str))) {
                return null;
            }
            return String.valueOf(bundle.get(str));
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static void deviceInjectionGeoLocationJs(Context context) {
        BaseInfo.injectionGeolocationJS = !MobilePhoneModel.checkDeviceHtml5Geo();
    }

    /* JADX INFO: renamed from: f */
    private void m5077f() {
        Intent intent = getIntent();
        boolean booleanExtra = intent != null ? intent.getBooleanExtra(IntentConst.PL_AUTO_HIDE, false) : false;
        Log.d("WebAppActivity", "checkAutoHide " + booleanExtra);
        if (booleanExtra) {
            Intent intent2 = new Intent();
            String stringExtra = intent.getStringExtra(IntentConst.PL_AUTO_HIDE_SHOW_PN);
            String stringExtra2 = intent.getStringExtra(IntentConst.PL_AUTO_HIDE_SHOW_ACTIVITY);
            intent2.putExtra(IntentConst.PL_AUTO_HIDE_SHOW_PN, true);
            intent2.setClassName(stringExtra, stringExtra2);
            this.that.startActivity(intent2);
            this.that.overridePendingTransition(0, 0);
            Log.d("WebAppActivity", "checkAutoHide return mini package " + stringExtra2);
        }
    }

    /* JADX INFO: renamed from: g */
    private String m5078g() {
        return this.f4695o ? getIntent().getStringExtra("appid") : BaseInfo.sDefaultBootApp;
    }

    /* JADX INFO: renamed from: h */
    private void m5079h() {
        Intent intent = getIntent();
        if (intent != null) {
            boolean booleanExtra = intent.getBooleanExtra(IntentConst.IS_STREAM_APP, false);
            this.f4695o = booleanExtra;
            if (booleanExtra) {
                return;
            }
            intent.removeExtra("appid");
        }
    }

    /* JADX INFO: renamed from: i */
    private void m5080i() {
        IntentFilter intentFilter = new IntentFilter("com.huawei.intent.action.CLICK_STATUSBAR");
        intentFilter.addAction("android.intent.action.LOCALE_CHANGED");
        intentFilter.addAction("android.intent.action.BATTERY_CHANGED");
        if (this.f4698r == null) {
            this.f4698r = new C1837a();
        }
        if (Build.VERSION.SDK_INT >= 33) {
            registerReceiver(this.f4698r, intentFilter, "huawei.permission.CLICK_STATUSBAR_BROADCAST", null, 2);
        } else {
            registerReceiver(this.f4698r, intentFilter, "huawei.permission.CLICK_STATUSBAR_BROADCAST", (Handler) null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: j */
    public /* synthetic */ void m5081j() {
        View view = this.f4706z;
        if (view == null || this.mSplashView == null) {
            return;
        }
        if (view.getHeight() == 0 || this.f4706z.getWidth() == 0) {
            this.f4706z.measure(View.MeasureSpec.makeMeasureSpec(this.mSplashView.getWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(this.mSplashView.getHeight(), 1073741824));
            this.f4706z.layout(0, 0, this.mSplashView.getWidth(), this.mSplashView.getHeight());
        }
    }

    protected void addViewToContentView(View view) {
        int iIndexOfChild = this.f4690C.indexOfChild(this.mSplashView);
        int childCount = this.f4690C.getChildCount();
        if (childCount <= 0) {
            this.f4690C.addView(view);
            return;
        }
        for (int i = childCount - 1; i >= 0; i--) {
            View childAt = this.f4690C.getChildAt(i);
            if (childAt != view) {
                if ("AppRootView".equals(childAt.getTag())) {
                    this.f4690C.addView(view, i);
                    this.f4690C.removeView(childAt);
                    return;
                } else if (i == 0) {
                    if (childAt == this.mSplashView) {
                        this.f4690C.addView(view, 0);
                    } else if (iIndexOfChild > 0) {
                        this.f4690C.addView(view, iIndexOfChild - 1);
                    } else {
                        this.f4690C.addView(view);
                    }
                }
            }
        }
    }

    public int backPressed() {
        return 0;
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ void callBack(String str, Bundle bundle) {
        super.callBack(str, bundle);
    }

    @Override // io.dcloud.AbstractActivityC1852b
    public /* bridge */ /* synthetic */ void checkAndRequestPhoneState() {
        super.checkAndRequestPhoneState();
    }

    @Override // io.dcloud.AbstractActivityC1852b
    public /* bridge */ /* synthetic */ void checkAndRequestStoragePermission() {
        super.checkAndRequestStoragePermission();
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void closeAppStreamSplash(String str) {
        Logger.m5243d("webappActivity closeAppStreamSplash");
        DCloudAdapterUtil.Plugin2Host_closeAppStreamSplash(str);
        Bitmap bitmap = this.f4702v;
        if (bitmap != null && !bitmap.isRecycled()) {
            try {
                this.f4702v.recycle();
                this.f4702v = null;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        if (this.mSplashView != null) {
            Logger.m5243d("webappActivity removeView mSplashView");
            View view = this.mSplashView;
            if (view instanceof C1843g) {
                ((C1843g) view).m5090b();
            } else {
                this.f4690C.removeView(view);
            }
            this.mSplashView = null;
            this.f4706z = null;
        }
        this.f4705y = false;
        this.mSplashShowing = false;
        this.f4703w = 0L;
        ICallBack iCallBack = this.f4693F;
        if (iCallBack != null) {
            iCallBack.onCallBack(1, null);
            this.f4693F = null;
        }
        initBackToFrontSplashAd();
        if (TextUtils.isEmpty(str)) {
            str = m5078g();
        }
        C1849a.m5117a(this, str, "onCloseSplashNoAd", null);
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void closeSideBar() {
    }

    @Override // android.app.Activity
    public void finish() {
        super.finish();
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ int getActivityState() {
        return super.getActivityState();
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ Context getContext() {
        return super.getContext();
    }

    public String getErrorTipMsg() {
        int i = TestUtil.PointTime.mEc;
        if (i == 4) {
            return "" + getString(C1853R.string.dcloud_common_not_sd_card);
        }
        if (i == 9) {
            return "" + getString(C1853R.string.dcloud_common_sd_not_space);
        }
        int i2 = TestUtil.PointTime.mEt;
        if (i2 == 1) {
            return "" + getString(C1853R.string.dcloud_common_setting_download_failed);
        }
        if (i2 != 3 && i2 != 2) {
            return "";
        }
        return "" + getString(C1853R.string.dcloud_common_app_res_download_failed);
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public Context getOriginalContext() {
        return this.f4701u;
    }

    public View getProgressView() {
        View view = this.mSplashView;
        if (view == null || !(view instanceof C1843g)) {
            return null;
        }
        return view;
    }

    @Override // io.dcloud.AbstractActivityC1852b, androidx.appcompat.app.AppCompatActivity, android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public /* bridge */ /* synthetic */ Resources getResources() {
        return super.getResources();
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ String getUrlByFilePath(String str, String str2) {
        return super.getUrlByFilePath(str, str2);
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.dcloud.common.DHInterface.IActivityHandler
    public boolean hasAdService() {
        return super.hasAdService() && this.f4705y;
    }

    public void initBackToFrontSplashAd() {
        if (!SDK.isUniMPSDK() && (getApplication() instanceof DCloudApplication) && this.f4699s == null) {
            HomeKeyEventBroadcastReceiver homeKeyEventBroadcastReceiver = new HomeKeyEventBroadcastReceiver();
            this.f4700t = homeKeyEventBroadcastReceiver;
            if (Build.VERSION.SDK_INT >= 33) {
                registerReceiver(homeKeyEventBroadcastReceiver, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"), 2);
            } else {
                registerReceiver(homeKeyEventBroadcastReceiver, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"));
            }
            this.f4699s = new C1842f(this);
            ((DCloudApplication) getApplication()).addActivityStatusListener(this.f4699s);
        }
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ boolean isMultiProcessMode() {
        return super.isMultiProcessMode();
    }

    @Override // io.dcloud.common.DHInterface.IActivityDelegate
    public FrameLayout obtainActivityContentView() {
        return this.f4690C;
    }

    @Override // io.dcloud.AbstractActivityC1852b, androidx.fragment.app.FragmentActivity, android.app.Activity
    public /* bridge */ /* synthetic */ void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
    }

    public void onAppActive(IApp iApp) {
    }

    public void onAppActive(String str) {
    }

    public void onAppStart(IApp iApp) {
    }

    public void onAppStart(String str) {
    }

    public void onAppStop(String str) {
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ void onAsyncStartAppEnd(String str, Object obj) {
        super.onAsyncStartAppEnd(str, obj);
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ Object onAsyncStartAppStart(String str) {
        return super.onAsyncStartAppStart(str);
    }

    @Override // io.dcloud.AbstractActivityC1852b, androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        int iBackPressed;
        Logger.m5247e("back", "WebAppActivity onBackPressed");
        if (isMultiProcessMode() || !(2 == (iBackPressed = backPressed()) || 1 == iBackPressed)) {
            C1849a.m5117a(this, TextUtils.isEmpty(this.f4778e) ? m5078g() : this.f4778e, "onBack", this.f4706z);
            super.onBackPressed();
        }
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.dcloud.common.DHInterface.IOnCreateSplashView
    public /* bridge */ /* synthetic */ void onCloseSplash() {
        super.onCloseSplash();
    }

    @Override // io.dcloud.AbstractActivityC1852b, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity, android.content.ComponentCallbacks
    public /* bridge */ /* synthetic */ void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.dcloud.AbstractActivityC1854c, io.src.dcloud.adapter.DCloudBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        BaseInfo.startTime = System.currentTimeMillis();
        AppRuntime.restartWeex(getApplication(), null, getIntent().getStringExtra("appid"));
        LanguageUtil.updateDeviceDefLocalLanguage(this);
        Log.e("Html5Plus-onCreate", System.currentTimeMillis() + "");
        ShortCutUtil.activityNameSDK = getIntent().getStringExtra(IntentConst.WEBAPP_ACTIVITY_SHORTCUTACTIVITY);
        ShortCutUtil.mAutoCreateShortcut = getIntent().getBooleanExtra(IntentConst.WEBAPP_ACTIVITY_AUTOCREATESHORTCUT, true);
        Serializable serializableExtra = getIntent().getSerializableExtra(IntentConst.WEBAPP_ACTIVITY_EXTRAPRO);
        if (PdrUtil.isEmpty(serializableExtra)) {
            ShortCutUtil.extraProSDK = (HashMap) serializableExtra;
        }
        if (getIntent().hasExtra(IntentConst.INTENT_ORIENTATION)) {
            setRequestedOrientation(getIntent().getIntExtra(IntentConst.INTENT_ORIENTATION, 2));
        }
        deviceInjectionGeoLocationJs(getApplicationContext());
        Log.d("WebAppActivity", "onCreate");
        m5079h();
        if (!this.f4695o) {
            TestUtil.record(AbsoluteConst.RUN_5AP_TIME_KEY);
        }
        super.onCreate(bundle);
        BaseInfo.isFirstRun = false;
        FrameSwitchView frameSwitchView = FrameSwitchView.getInstance(this.that);
        if (!frameSwitchView.isInit()) {
            frameSwitchView.initView();
        }
        m5077f();
    }

    @Override // io.dcloud.AbstractActivityC1852b, android.app.Activity
    public /* bridge */ /* synthetic */ boolean onCreateOptionsMenu(Menu menu) {
        return super.onCreateOptionsMenu(menu);
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.dcloud.common.DHInterface.IOnCreateSplashView
    public Object onCreateSplash(Context context) {
        Window window = getWindow();
        int i = Build.VERSION.SDK_INT;
        if (i <= 25) {
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.flags |= 1024;
            window.setAttributes(attributes);
        } else if (i > 25) {
            window.getDecorView().setSystemUiVisibility(window.getDecorView().getSystemUiVisibility() | 1280);
            window.setStatusBarColor(0);
            if (i >= 28 && window.getDecorView().getRootWindowInsets() != null) {
                WindowManager.LayoutParams attributes2 = window.getAttributes();
                attributes2.flags |= 1024;
                attributes2.layoutInDisplayCutoutMode = 1;
                window.setAttributes(attributes2);
            }
        }
        if (this.mSplashView != null) {
            return null;
        }
        BaseInfo.splashCreateTime = System.currentTimeMillis();
        m5072a(context);
        return null;
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.dcloud.AbstractActivityC1854c, io.src.dcloud.adapter.DCloudBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onDestroy() {
        ActionBus.getInstance().sendToBus(WebActivityOnDestroyAction.obtain());
        super.onDestroy();
        try {
            unregisterReceiver(this.f4698r);
            this.f4704x.clear();
            PermissionUtil.clearUseRejectedCache();
            ImageLoaderUtil.clearCache();
        } catch (Exception unused) {
        }
        Handler handler = this.f4696p;
        if (handler != null) {
            handler.removeCallbacksAndMessages(null);
        }
        if (getApplication() instanceof DCloudApplication) {
            ((DCloudApplication) getApplication()).removeActivityStatusListener(this.f4699s);
        }
        HomeKeyEventBroadcastReceiver homeKeyEventBroadcastReceiver = this.f4700t;
        if (homeKeyEventBroadcastReceiver != null) {
            unregisterReceiver(homeKeyEventBroadcastReceiver);
        }
        FrameSwitchView.getInstance(this.that).clearData();
        TabBarWebviewMgr.getInstance().setLancheTabBar(null);
        AlertDialog alertDialog = this.f4694n;
        if (alertDialog != null && alertDialog.isShowing()) {
            this.f4694n.dismiss();
        }
        PlatformUtil.invokeMethod("io.dcloud.feature.weex.WeexDevtoolImpl", "unregisterReceiver", null, new Class[]{Context.class}, new Object[]{getContext()});
        this.f4694n = null;
        this.f4701u = null;
        Glide.get(this).clearMemory();
    }

    @Override // io.dcloud.AbstractActivityC1852b, androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public /* bridge */ /* synthetic */ boolean onKeyDown(int i, KeyEvent keyEvent) {
        return super.onKeyDown(i, keyEvent);
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.dcloud.common.DHInterface.IKeyHandler
    public /* bridge */ /* synthetic */ boolean onKeyEventExecute(ISysEventListener.SysEventType sysEventType, int i, KeyEvent keyEvent) {
        return super.onKeyEventExecute(sysEventType, i, keyEvent);
    }

    @Override // io.dcloud.AbstractActivityC1852b, android.app.Activity, android.view.KeyEvent.Callback
    public /* bridge */ /* synthetic */ boolean onKeyLongPress(int i, KeyEvent keyEvent) {
        return super.onKeyLongPress(i, keyEvent);
    }

    @Override // io.dcloud.AbstractActivityC1852b, android.app.Activity, android.view.KeyEvent.Callback
    public /* bridge */ /* synthetic */ boolean onKeyUp(int i, KeyEvent keyEvent) {
        return super.onKeyUp(i, keyEvent);
    }

    @Override // io.dcloud.AbstractActivityC1852b, androidx.fragment.app.FragmentActivity, android.app.Activity, android.content.ComponentCallbacks
    public /* bridge */ /* synthetic */ void onLowMemory() {
        super.onLowMemory();
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.src.dcloud.adapter.DCloudBaseActivity
    public void onNewIntentImpl(Intent intent) {
        super.onNewIntentImpl(intent);
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.dcloud.AbstractActivityC1854c, androidx.fragment.app.FragmentActivity, android.app.Activity
    public /* bridge */ /* synthetic */ void onPause() {
        super.onPause();
    }

    @Override // io.dcloud.AbstractActivityC1852b, androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
    public /* bridge */ /* synthetic */ void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.dcloud.AbstractActivityC1854c, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        Log.e("Html5Plus-onResume", System.currentTimeMillis() + "");
        getWindow().setBackgroundDrawable(new ColorDrawable(Color.parseColor("#333333")));
    }

    @Override // io.dcloud.AbstractActivityC1852b
    protected void onRuntimeCreate(Bundle bundle) {
        m5080i();
        super.onRuntimeCreate(bundle);
    }

    @Override // io.dcloud.AbstractActivityC1852b, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public /* bridge */ /* synthetic */ void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        PlatformUtil.SCREEN_WIDTH(this.that);
        PlatformUtil.SCREEN_HEIGHT(this.that);
        PlatformUtil.MESURE_SCREEN_STATUSBAR_HEIGHT(this.that);
    }

    public void recordDialog(Dialog dialog) {
    }

    @Override // io.dcloud.AbstractActivityC1854c
    public /* bridge */ /* synthetic */ void registerLocalReceiver(io.dcloud.feature.internal.reflect.BroadcastReceiver broadcastReceiver, IntentFilter intentFilter) {
        super.registerLocalReceiver(broadcastReceiver, intentFilter);
    }

    @Override // io.dcloud.AbstractActivityC1854c
    public /* bridge */ /* synthetic */ Intent registerReceiver(io.dcloud.feature.internal.reflect.BroadcastReceiver broadcastReceiver, IntentFilter intentFilter, String str, Handler handler) {
        return super.registerReceiver(broadcastReceiver, intentFilter, str, handler);
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void removeClickStatusbarCallBack(ICallBack iCallBack) {
        ArrayList<ICallBack> arrayList = this.f4704x;
        if (arrayList == null || !arrayList.contains(iCallBack)) {
            return;
        }
        this.f4704x.remove(iCallBack);
    }

    public void removeFromRecord(Dialog dialog) {
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ void sendLocalBroadcast(Intent intent) {
        super.sendLocalBroadcast(intent);
    }

    public void setProgressView() {
        int i = 0;
        while (true) {
            if (i < this.f4690C.getChildCount()) {
                View childAt = this.f4690C.getChildAt(i);
                if (childAt != null && childAt == this.mSplashView) {
                    this.f4690C.removeViewAt(i);
                    break;
                }
                i++;
            } else {
                break;
            }
        }
        C1843g c1843g = new C1843g(this.that);
        this.mSplashView = c1843g;
        this.f4690C.addView(c1843g);
    }

    @Override // io.dcloud.AbstractActivityC1852b
    public /* bridge */ /* synthetic */ void setSecondPrivacyAlert() {
        super.setSecondPrivacyAlert();
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void setSideBarVisibility(int i) {
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void showSplashWaiting() {
        if (this.f4689B) {
            View view = this.mSplashView;
            if (view instanceof SplashView) {
                ((SplashView) view).showWaiting();
            }
        }
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void sideBarHideMenu() {
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void sideBarShowMenu(String str, String str2, IWebview iWebview, String str3) {
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ void unregisterReceiver(io.dcloud.feature.internal.reflect.BroadcastReceiver broadcastReceiver) {
        super.unregisterReceiver(broadcastReceiver);
    }

    @Override // io.dcloud.AbstractActivityC1852b, io.dcloud.common.DHInterface.IActivityHandler
    public void updateParam(String str, Object obj) {
        if ("progress".equals(str)) {
            View view = this.mSplashView;
            if (view instanceof C1843g) {
                ((C1843g) view).m5089a(((Integer) obj).intValue());
                return;
            }
            return;
        }
        if ("setProgressView".equals(str)) {
            setProgressView();
        } else {
            super.updateParam(str, obj);
        }
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void updateSplash(String str) {
        KeyEvent.Callback callback = this.mSplashView;
        if (callback == null || !(callback instanceof ISplash)) {
            return;
        }
        ((ISplash) callback).setNameText(str);
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void addClickStatusbarCallBack(ICallBack iCallBack) {
        if (this.f4704x == null) {
            this.f4704x = new ArrayList<>();
        }
        if (this.f4704x.contains(iCallBack)) {
            return;
        }
        this.f4704x.add(iCallBack);
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.dcloud.common.DHInterface.IActivityHandler
    public /* bridge */ /* synthetic */ void registerReceiver(io.dcloud.feature.internal.reflect.BroadcastReceiver broadcastReceiver, IntentFilter intentFilter) {
        super.registerReceiver(broadcastReceiver, intentFilter);
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void setViewAsContentView(View view, FrameLayout.LayoutParams layoutParams) {
        if (this.f4690C == null) {
            FrameLayout frameLayout = new FrameLayout(this.that);
            this.f4690C = frameLayout;
            if (this.f4691D != null) {
                this.f4690C.setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
                this.f4691D.addView(this.f4690C);
                setContentView(this.f4691D);
            } else {
                setContentView(frameLayout);
            }
            DCKeyboardManager.getInstance().setContentView(this);
        }
        PlatformUtil.invokeMethod("io.dcloud.appstream.actionbar.StreamAppActionBarUtil", "checkNeedTitleView", null, new Class[]{Activity.class, String.class}, new Object[]{this.that, getIntent().getStringExtra("appid")});
        addViewToContentView(view);
        if (layoutParams != null) {
            view.setLayoutParams(layoutParams);
        }
        TestUtil.print(TestUtil.START_APP_SET_ROOTVIEW, "start" + view);
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void setWebViewIntoPreloadView(View view) {
        if (this.f4692E == null) {
            FrameLayout frameLayout = new FrameLayout(this.that);
            this.f4692E = frameLayout;
            this.f4690C.addView(frameLayout, 0);
        }
        this.f4692E.addView(view);
    }

    public void showDownloadDialog(String str, String str2) {
        if (this.mSplashShowing) {
            AlertDialog alertDialog = this.f4694n;
            if (alertDialog == null || !alertDialog.isShowing()) {
                if (this.f4694n == null) {
                    this.f4694n = new AlertDialog.Builder(this.that).create();
                }
                this.f4694n.setTitle(getString(C1853R.string.dcloud_common_tips));
                if (TestUtil.PointTime.mEc == 20) {
                    this.f4694n.setMessage(getString(C1853R.string.dcloud_common_no_network_tips));
                } else if (str != null) {
                    this.f4694n.setMessage(getString(C1853R.string.dcloud_common_into) + str + getString(C1853R.string.dcloud_common_fail) + getErrorTipMsg());
                } else {
                    this.f4694n.setMessage(getString(C1853R.string.dcloud_common_run_app_failed) + getErrorTipMsg());
                }
                this.f4694n.setCanceledOnTouchOutside(false);
                this.f4694n.setButton(-1, getString(C1853R.string.dcloud_common_retry), new DialogInterfaceOnClickListenerC1839c(str2));
                this.f4694n.setButton(-2, getString(C1853R.string.dcloud_common_close), new DialogInterfaceOnClickListenerC1840d(str2));
                this.f4694n.setOnKeyListener(new DialogInterfaceOnKeyListenerC1841e(str2));
                this.f4694n.show();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private Bitmap m5070a(String str, String str2, String str3) {
        Bitmap bitmapDecodeFile = null;
        try {
            if (!TextUtils.isEmpty(str) && new File(str).exists()) {
                Logger.m5244d(Logger.MAIN_TAG, "use splashPath=" + str);
                bitmapDecodeFile = BitmapFactory.decodeFile(str);
                if (bitmapDecodeFile != null) {
                    this.f4689B = false;
                    try {
                        DHFile.deleteFile(str);
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                    Logger.m5244d(Logger.MAIN_TAG, "use splashPath=" + str);
                }
            }
            if (bitmapDecodeFile == null && !TextUtils.isEmpty(str2) && new File(str2).exists()) {
                Logger.m5244d(Logger.MAIN_TAG, "use splashPath=" + str2);
                bitmapDecodeFile = BitmapFactory.decodeFile(str2);
            }
            if (bitmapDecodeFile != null || TextUtils.isEmpty(str3) || !new File(str3).exists()) {
                return bitmapDecodeFile;
            }
            Logger.m5244d(Logger.MAIN_TAG, "use splashPath=" + str3);
            return BitmapFactory.decodeFile(str3);
        } catch (Exception e2) {
            e2.printStackTrace();
            return bitmapDecodeFile;
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        this.f4701u = context;
        if (Build.VERSION.SDK_INT < 26) {
            super.attachBaseContext(context);
        } else {
            super.attachBaseContext(LanguageUtil.updateContextLanguageAfterO(context, false));
        }
    }

    @Override // io.dcloud.common.DHInterface.IActivityHandler
    public void setSplashCloseListener(String str, ICallBack iCallBack) {
        this.f4693F = iCallBack;
        if (this.mSplashView == null) {
            iCallBack.onCallBack(1, null);
            this.f4693F = null;
        }
        if (this.f4688A) {
            closeAppStreamSplash(str);
        }
        if (TextUtils.isEmpty(str)) {
            str = m5078g();
        }
        C1849a.m5117a(this, str, "onWillCloseSplash", this.f4706z);
        this.f4688A = false;
    }

    public void onCreateAdSplash(Context context) {
        if (this.f4695o || this.mSplashView == null || this.f4706z != null) {
            return;
        }
        if (super.hasAdService()) {
            this.f4706z = C1849a.m5116a(this.that, new C1838b(), BaseInfo.sDefaultBootApp);
        }
        View view = this.f4706z;
        this.f4705y = view != null;
        if (view != null) {
            if (view.getParent() != null) {
                ((ViewGroup) this.f4706z.getParent()).removeView(this.f4706z);
            }
            View view2 = this.mSplashView;
            if (view2 instanceof ViewGroup) {
                ((ViewGroup) view2).addView(this.f4706z, new ViewGroup.LayoutParams(-1, -1));
            }
            this.mSplashView.post(new Runnable() { // from class: io.dcloud.WebAppActivity$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m5081j();
                }
            });
        }
    }

    public boolean isSideBarCanRefresh() {
        if (this.f4690C == null) {
            return false;
        }
        for (int i = 0; i < this.f4690C.getChildCount(); i++) {
            View childAt = this.f4690C.getChildAt(i);
            if (childAt != null && (childAt instanceof SplashView)) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m5076b(String str, int i) {
        Intent intent = new Intent(AbsoluteConst.ACTION_APP_DOWNLOAD_ERROR_DIALOG_CLICKED);
        intent.putExtra("type", i);
        intent.putExtra("appid", str);
        intent.setPackage(getPackageName());
        sendBroadcast(intent);
    }

    /* JADX INFO: renamed from: a */
    private Object m5072a(Context context) {
        boolean booleanExtra;
        KeyEvent.Callback callback;
        KeyEvent.Callback callback2;
        Intent intent = getIntent();
        String stringExtra = intent.getStringExtra("appid");
        Logger.m5244d("splash", "WebAppActivity.onCreateSplash().appid=" + stringExtra + " this.appid=" + this.f4778e + " this=" + this.that);
        StringBuilder sb = new StringBuilder("WebAppActivity.onCreateSplash().mSplashView is Null =");
        sb.append(this.mSplashView == null);
        Logger.m5244d("splash", sb.toString());
        View view = this.mSplashView;
        if (view != null && view.getTag() != null) {
            if (this.mSplashView.getTag().equals(stringExtra)) {
                return null;
            }
            closeAppStreamSplash(this.mSplashView.getTag().toString());
        }
        this.f4689B = true;
        Logger.m5244d("WebAppActivity", "onCreateSplash;intent=" + intent);
        boolean booleanExtra2 = intent.getBooleanExtra(IntentConst.IS_START_FIRST_WEB, false);
        boolean z = intent.hasExtra(IntentConst.DIRECT_PAGE) && BaseInfo.isWap2AppAppid(stringExtra);
        if ((booleanExtra2 && !z) || !(booleanExtra = intent.getBooleanExtra(IntentConst.SPLASH_VIEW, true))) {
            return null;
        }
        Logger.m5244d("WebAppActivity", "onCreateSplash hasSplash=" + booleanExtra);
        if (intent.getBooleanExtra(IntentConst.PL_AUTO_HIDE, false)) {
            return null;
        }
        String stringExtra2 = intent.getStringExtra(IntentConst.WEBAPP_ACTIVITY_SPLASH_MODE);
        intent.removeExtra(IntentConst.WEBAPP_ACTIVITY_SPLASH_MODE);
        if (stringExtra2 == null || "".equals(stringExtra2.trim()) || (!"auto".equals(stringExtra2) && !"default".equals(stringExtra2))) {
            stringExtra2 = "auto";
        }
        Logger.m5244d("WebAppActivity", "onCreateSplash __splash_mode__=" + stringExtra2);
        if (intent.getBooleanExtra(IntentConst.WEBAPP_ACTIVITY_HIDE_STREAM_SPLASH, false)) {
            setViewAsContentView(new View(context), null);
            this.f4703w = System.currentTimeMillis();
            this.mSplashShowing = true;
            return null;
        }
        if (intent.getBooleanExtra(IntentConst.WEBAPP_ACTIVITY_HAS_STREAM_SPLASH, false)) {
            if (this.mSplashView == null) {
                if ("auto".equals(stringExtra2)) {
                    if (!z) {
                        StringBuilder sb2 = new StringBuilder();
                        String str = StringConst.STREAMAPP_KEY_ROOTPATH;
                        sb2.append(str);
                        sb2.append("splash_temp/");
                        sb2.append(stringExtra);
                        sb2.append(".png");
                        this.f4702v = m5070a(sb2.toString(), intent.getStringExtra(IntentConst.APP_SPLASH_PATH), str + "splash/" + stringExtra + ".png");
                    }
                    if (this.f4702v != null) {
                        SplashView splashView = new SplashView(this.that, this.f4702v);
                        this.mSplashView = splashView;
                        if (!this.f4689B) {
                            splashView.showWaiting(SplashView.STYLE_BLACK);
                        }
                    }
                }
                if (this.mSplashView == null) {
                    String stringExtra3 = intent.getStringExtra(IntentConst.WEBAPP_ACTIVITY_APPICON);
                    if (!TextUtils.isEmpty(stringExtra3) && new File(stringExtra3).exists()) {
                        this.f4702v = BitmapFactory.decodeFile(stringExtra3);
                    }
                    this.mSplashView = m5071a(context, this.f4702v, intent.getStringExtra(IntentConst.NAME), stringExtra);
                    if (this.f4702v == null && PdrUtil.isEmpty(stringExtra) && (callback2 = this.mSplashView) != null && (callback2 instanceof ISplash)) {
                        ((ISplash) callback2).setImageBitmap(BitmapFactory.decodeResource(getResources(), PdrR.getInt(getContext(), "drawable", "icon")));
                    }
                }
            }
            this.mSplashView.setTag(stringExtra);
            setViewAsContentView(this.mSplashView, null);
            this.f4703w = System.currentTimeMillis();
            this.mSplashShowing = true;
            Logger.m5247e("IAN", "onCreateSplash aliyun ended");
            return null;
        }
        if (this.mSplashView != null) {
            return null;
        }
        try {
            if ("auto".equals(stringExtra2)) {
                if (!z) {
                    StringBuilder sb3 = new StringBuilder();
                    String str2 = StringConst.STREAMAPP_KEY_ROOTPATH;
                    sb3.append(str2);
                    sb3.append("splash_temp/");
                    sb3.append(stringExtra);
                    sb3.append(".png");
                    this.f4702v = m5070a(sb3.toString(), intent.getStringExtra(IntentConst.APP_SPLASH_PATH), str2 + "splash/" + stringExtra + ".png");
                }
                if (this.f4702v == null) {
                    String string = C1955SP.getOrCreateBundle(getContext(), "pdr").getString(C1955SP.UPDATE_SPLASH_IMG_PATH, "");
                    if (!TextUtils.isEmpty(string)) {
                        try {
                            if (PdrUtil.isDeviceRootDir(string)) {
                                this.f4702v = BitmapFactory.decodeFile(string);
                            } else {
                                InputStream inputStreamOpen = getResources().getAssets().open(string);
                                this.f4702v = BitmapFactory.decodeStream(inputStreamOpen);
                                inputStreamOpen.close();
                            }
                        } catch (Exception unused) {
                            this.f4702v = null;
                        }
                    }
                    if (this.f4702v == null && !this.f4695o) {
                        this.f4702v = BitmapFactory.decodeResource(getResources(), PdrR.getInt(context, "drawable", "splash"));
                    }
                }
                if (this.f4702v != null) {
                    SplashView splashView2 = new SplashView(this.that, this.f4702v);
                    this.mSplashView = splashView2;
                    if (!this.f4689B) {
                        splashView2.showWaiting(SplashView.STYLE_BLACK);
                    }
                }
            }
            if (this.mSplashView == null) {
                String stringExtra4 = intent.getStringExtra(IntentConst.WEBAPP_ACTIVITY_APPICON);
                if (!TextUtils.isEmpty(stringExtra4) && new File(stringExtra4).exists()) {
                    this.f4702v = BitmapFactory.decodeFile(stringExtra4);
                }
                Log.d(Logger.MAIN_TAG, "use defaultSplash");
                this.mSplashView = m5071a(context, this.f4702v, intent.getStringExtra(IntentConst.NAME), stringExtra);
                if (this.f4702v == null && PdrUtil.isEmpty(stringExtra) && (callback = this.mSplashView) != null && (callback instanceof ISplash)) {
                    ((ISplash) callback).setImageBitmap(BitmapFactory.decodeResource(getResources(), PdrR.getInt(getContext(), "drawable", "icon")));
                }
            }
            this.mSplashView.setTag(stringExtra);
            setViewAsContentView(this.mSplashView, null);
            this.f4703w = System.currentTimeMillis();
            this.mSplashShowing = true;
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private View m5071a(Context context, Bitmap bitmap, String str, String str2) {
        boolean z;
        String strM5075b = m5075b("DCLOUD_STREAMAPP_CHANNEL");
        if (PdrUtil.isEmpty(str2) && PdrUtil.isEmpty(str)) {
            str = getString(PdrR.getInt(context, "string", IntentConst.WEBAPP_ACTIVITY_APPNAME));
            z = true;
        } else {
            z = false;
        }
        return "_12214060304".equals(strM5075b) ? (View) PlatformUtil.newInstance("io.dcloud.html5pframework.splash.SplashView4Yunos", new Class[]{Context.class, Bitmap.class, String.class}, new Object[]{context, bitmap, str}) : new SplashViewDBackground(context, bitmap, str, z);
    }
}
