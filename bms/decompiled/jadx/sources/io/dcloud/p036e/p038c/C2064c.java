package io.dcloud.p036e.p038c;

import android.app.Activity;
import android.content.ComponentCallbacks2;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.common.WXConfig;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IBoot;
import io.dcloud.common.DHInterface.ICore;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IOnCreateSplashView;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.adapter.p029ui.webview.WebViewFactory;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.AsyncTaskHandler;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.DownloadUtil;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.MobilePhoneModel;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.core.p031ui.C1983l;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.TestUtil;
import io.dcloud.common.util.language.LanguageUtil;
import io.dcloud.common.util.net.NetMgr;
import io.dcloud.common.util.p035db.DCStorage;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.p036e.p037b.C2055a;
import io.dcloud.p036e.p038c.p039h.C2072d;
import io.dcloud.p057g.C2455b;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import java.io.File;
import java.util.Collection;
import java.util.HashMap;
import java.util.Locale;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.e.c.c */
/* JADX INFO: loaded from: classes2.dex */
class C2064c implements ICore {

    /* JADX INFO: renamed from: a */
    private static C2064c f5506a;

    /* JADX INFO: renamed from: b */
    boolean f5507b = false;

    /* JADX INFO: renamed from: c */
    Context f5508c = null;

    /* JADX INFO: renamed from: d */
    Context f5509d = null;

    /* JADX INFO: renamed from: e */
    AbsMgr f5510e = null;

    /* JADX INFO: renamed from: f */
    AbsMgr f5511f = null;

    /* JADX INFO: renamed from: g */
    AbsMgr f5512g = null;

    /* JADX INFO: renamed from: h */
    AbsMgr f5513h = null;

    /* JADX INFO: renamed from: i */
    String f5514i = "CORE";

    /* JADX INFO: renamed from: j */
    private ICore.ICoreStatusListener f5515j = null;

    /* JADX INFO: renamed from: k */
    HashMap<String, IBoot> f5516k = null;

    /* JADX INFO: renamed from: l */
    final int f5517l = 0;

    /* JADX INFO: renamed from: m */
    final int f5518m = 1;

    /* JADX INFO: renamed from: n */
    final int f5519n = 2;

    /* JADX INFO: renamed from: o */
    final int f5520o = 3;

    /* JADX INFO: renamed from: io.dcloud.e.c.c$a */
    class a implements MessageHandler.IMessages {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IApp f5521a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ Activity f5522b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5523c;

        a(IApp iApp, Activity activity, String str) {
            this.f5521a = iApp;
            this.f5522b = activity;
            this.f5523c = str;
        }

        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
        public void execute(Object obj) {
            IApp iApp = this.f5521a;
            if (iApp != null) {
                C2064c.this.m5737a(this.f5522b, iApp);
            }
            Object objDispatchEvent = C2064c.this.dispatchEvent(IMgr.MgrType.WindowMgr, 32, new Object[]{this.f5522b, this.f5523c});
            if (!((objDispatchEvent instanceof Boolean) && ((Boolean) objDispatchEvent).booleanValue()) && TextUtils.equals(BaseInfo.sLastRunApp, this.f5523c)) {
                BaseInfo.sLastRunApp = null;
                this.f5522b.finish();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.c.c$b */
    class b implements AsyncTaskHandler.IAsyncTaskListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f5525a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ Activity f5526b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5527c;

        b(String str, Activity activity, String str2) {
            this.f5525a = str;
            this.f5526b = activity;
            this.f5527c = str2;
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onCancel() {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteBegin() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteEnd(Object obj) {
            C2064c c2064c = C2064c.this;
            Activity activity = this.f5526b;
            c2064c.m5741a(activity, this.f5525a, this.f5527c, activity instanceof IOnCreateSplashView ? (IOnCreateSplashView) activity : null);
            if (!SDK.isUniMPSDK() || obj == null) {
                return;
            }
            ComponentCallbacks2 componentCallbacks2 = this.f5526b;
            if (componentCallbacks2 instanceof IActivityHandler) {
                ((IActivityHandler) componentCallbacks2).onAsyncStartAppEnd(this.f5525a, obj);
            }
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public Object onExecuting() {
            try {
                String str = TextUtils.isEmpty(this.f5525a) ? BaseInfo.sDefaultBootApp : this.f5525a;
                DCStorage dCStorage = DCStorage.getDCStorage(this.f5526b);
                if (dCStorage != null) {
                    dCStorage.checkSPstorageToDB(this.f5526b, str);
                }
            } catch (Exception unused) {
            }
            if (SDK.isUniMPSDK()) {
                ComponentCallbacks2 componentCallbacks2 = this.f5526b;
                if (componentCallbacks2 instanceof IActivityHandler) {
                    return ((IActivityHandler) componentCallbacks2).onAsyncStartAppStart(this.f5525a);
                }
            }
            return 0;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.c.c$c */
    static /* synthetic */ class c {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f5529a;

        /* JADX INFO: renamed from: b */
        static final /* synthetic */ int[] f5530b;

        static {
            int[] iArr = new int[IMgr.MgrType.values().length];
            f5530b = iArr;
            try {
                iArr[IMgr.MgrType.AppMgr.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f5530b[IMgr.MgrType.NetMgr.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f5530b[IMgr.MgrType.FeatureMgr.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f5530b[IMgr.MgrType.WindowMgr.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            int[] iArr2 = new int[ISysEventListener.SysEventType.values().length];
            f5529a = iArr2;
            try {
                iArr2[ISysEventListener.SysEventType.onStart.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f5529a[ISysEventListener.SysEventType.onStop.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f5529a[ISysEventListener.SysEventType.onPause.ordinal()] = 3;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f5529a[ISysEventListener.SysEventType.onResume.ordinal()] = 4;
            } catch (NoSuchFieldError unused8) {
            }
        }
    }

    private C2064c() {
    }

    /* JADX INFO: renamed from: b */
    public void m5747b(Activity activity) {
        ISysEventListener.SysEventType sysEventType = ISysEventListener.SysEventType.onPause;
        m5739a(activity, sysEventType, (Object) null);
        if (this.f5507b) {
            AbsMgr absMgr = this.f5512g;
            if (absMgr != null) {
                absMgr.onExecute(sysEventType, null);
            }
            onActivityExecute(activity, sysEventType, null);
        }
        System.gc();
    }

    /* JADX INFO: renamed from: c */
    public void m5748c(Activity activity) {
        ISysEventListener.SysEventType sysEventType = ISysEventListener.SysEventType.onResume;
        m5739a(activity, sysEventType, (Object) null);
        this.f5512g.onExecute(sysEventType, null);
        onActivityExecute(activity, sysEventType, null);
    }

    /* JADX INFO: renamed from: d */
    public boolean m5749d(Activity activity) {
        DownloadUtil.getInstance(activity).stop();
        PlatformUtil.invokeMethod("io.dcloud.feature.apsqh.QHNotifactionReceiver", "doSaveNotifications", null, new Class[]{Context.class}, new Object[]{activity.getBaseContext()});
        try {
            ISysEventListener.SysEventType sysEventType = ISysEventListener.SysEventType.onStop;
            onActivityExecute(activity, sysEventType, null);
            this.f5507b = false;
            BaseInfo.setLoadingLaunchePage(false, "onStop");
            m5739a(activity, sysEventType, (Object) null);
            f5506a = null;
            this.f5510e.dispose();
            this.f5510e = null;
            this.f5511f.dispose();
            this.f5511f = null;
            this.f5512g.dispose();
            this.f5512g = null;
            this.f5513h.dispose();
            this.f5513h = null;
            Logger.m5247e(Logger.MAIN_TAG, "core exit");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return true;
    }

    @Override // io.dcloud.common.DHInterface.ICore
    public Object dispatchEvent(IMgr.MgrType mgrType, int i, Object obj) {
        AbsMgr absMgr;
        if (mgrType == null) {
            return m5734a(i, obj);
        }
        try {
            if (f5506a == null) {
                f5506a = this;
            }
            int i2 = c.f5530b[mgrType.ordinal()];
            if (i2 == 1) {
                AbsMgr absMgr2 = f5506a.f5511f;
                if (absMgr2 != null) {
                    return absMgr2.processEvent(mgrType, i, obj);
                }
            } else if (i2 == 2) {
                AbsMgr absMgr3 = f5506a.f5512g;
                if (absMgr3 != null) {
                    return absMgr3.processEvent(mgrType, i, obj);
                }
            } else if (i2 == 3) {
                AbsMgr absMgr4 = f5506a.f5513h;
                if (absMgr4 != null) {
                    return absMgr4.processEvent(mgrType, i, obj);
                }
            } else if (i2 == 4 && (absMgr = f5506a.f5510e) != null) {
                return absMgr.processEvent(mgrType, i, obj);
            }
        } catch (Exception e) {
            Logger.m5254w("Core.dispatchEvent", e);
        }
        return null;
    }

    @Override // io.dcloud.common.DHInterface.ICore
    public Context obtainActivityContext() {
        return this.f5509d;
    }

    @Override // io.dcloud.common.DHInterface.ICore
    public Context obtainContext() {
        return this.f5508c;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.dcloud.common.DHInterface.ICore
    public boolean onActivityExecute(Activity activity, ISysEventListener.SysEventType sysEventType, Object obj) {
        String string;
        Bundle extras;
        if (obj instanceof IApp) {
            string = ((IApp) obj).obtainAppId();
        } else {
            string = BaseInfo.sRuntimeMode != null ? null : BaseInfo.sDefaultBootApp;
            Intent intent = activity.getIntent();
            if (intent != null && (extras = intent.getExtras()) != null && extras.containsKey("appid")) {
                string = extras.getString("appid");
            }
        }
        Object objDispatchEvent = dispatchEvent(IMgr.MgrType.AppMgr, 1, new Object[]{sysEventType, obj, string});
        ISysEventListener.SysEventType sysEventType2 = ISysEventListener.SysEventType.onKeyUp;
        if (!sysEventType.equals(sysEventType2) || objDispatchEvent == null || ((Boolean) objDispatchEvent).booleanValue() || ((Integer) ((Object[]) obj)[0]).intValue() != 4) {
            return Boolean.parseBoolean(String.valueOf(objDispatchEvent));
        }
        if (sysEventType.equals(sysEventType2)) {
            if (activity instanceof IActivityHandler) {
                ((IActivityHandler) activity).closeAppStreamSplash(string);
            }
            m5743a(activity, activity.getIntent(), (IApp) null, string);
        }
        return true;
    }

    @Override // io.dcloud.common.DHInterface.ICore
    public void setmCoreListener(ICore.ICoreStatusListener iCoreStatusListener) {
        this.f5515j = iCoreStatusListener;
    }

    /* JADX INFO: renamed from: a */
    public static C2064c m5733a(Context context, ICore.ICoreStatusListener iCoreStatusListener) {
        if (f5506a == null) {
            f5506a = new C2064c();
        }
        C2064c c2064c = f5506a;
        c2064c.f5508c = context;
        c2064c.f5515j = iCoreStatusListener;
        SDK.initSDK(c2064c);
        return f5506a;
    }

    @Override // io.dcloud.common.DHInterface.ICore
    public void onRestart(Context context) {
        Collection<IBoot> collectionValues;
        HashMap<String, IBoot> map = this.f5516k;
        if (map == null || (collectionValues = map.values()) == null) {
            return;
        }
        for (IBoot iBoot : collectionValues) {
            if (iBoot != null) {
                iBoot.onRestart(context);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5744a(Activity activity, Bundle bundle, SDK.IntegratedMode integratedMode) {
        this.f5509d = activity;
        DownloadUtil.getInstance(activity);
        WebViewFactory.resetSysWebViewState();
        m5735a();
        m5736a(activity);
        BaseInfo.sRuntimeMode = integratedMode;
        if (integratedMode != null) {
            BaseInfo.USE_ACTIVITY_HANDLE_KEYEVENT = true;
        }
        if (this.f5507b) {
            return;
        }
        DCloudAdapterUtil.getIActivityHandler(activity);
        m5738a(activity.getApplicationContext());
        Logger.m5250i("Core onInit mode=" + integratedMode);
        m5739a(activity, ISysEventListener.SysEventType.onStart, bundle);
        Logger.m5250i("Core onInit mCoreListener=" + this.f5515j);
        try {
            SDK.IntegratedMode integratedMode2 = BaseInfo.sRuntimeMode;
            if (integratedMode2 == null || integratedMode2 == SDK.IntegratedMode.RUNTIME) {
                ICore.ICoreStatusListener iCoreStatusListener = this.f5515j;
                if (iCoreStatusListener != null) {
                    iCoreStatusListener.onCoreInitEnd(this);
                }
            } else {
                ICore.ICoreStatusListener iCoreStatusListener2 = this.f5515j;
                if (iCoreStatusListener2 != null) {
                    iCoreStatusListener2.onCoreInitEnd(this);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5736a(Activity activity) {
        JSONObject jSONObject = new JSONObject();
        try {
            String str = Build.MANUFACTURER;
            jSONObject.put("deviceBrand", str);
            jSONObject.put("deviceModel", Build.MODEL);
            jSONObject.put("deviceType", DeviceInfo.getSystemUIModeType(activity));
            jSONObject.put("uniPlatform", AbsoluteConst.XML_APP);
            jSONObject.put(WXConfig.osName, WXEnvironment.f4644OS);
            jSONObject.put("osAndroidAPILevel", Build.VERSION.SDK_INT);
            jSONObject.put("osVersion", Build.VERSION.RELEASE);
            jSONObject.put("osLanguage", LanguageUtil.getDeviceDefLocalLanguage());
            jSONObject.put("romName", C2072d.m5794b(str));
            jSONObject.put("romVersion", C2072d.m5795c(Build.BRAND));
        } catch (Exception unused) {
        }
        DeviceInfo.sSystemInfo = jSONObject;
    }

    /* JADX INFO: renamed from: a */
    private void m5738a(Context context) {
        TestUtil.record("core", Thread.currentThread());
        this.f5513h = new C2455b(this);
        this.f5516k = (HashMap) dispatchEvent(IMgr.MgrType.FeatureMgr, 0, this.f5508c);
        BaseInfo.parseControl(context, this, this.f5515j);
        Logger.initLogger(context);
        DeviceInfo.init(context);
        this.f5511f = new C2055a(this);
        this.f5510e = new C1983l(this);
        this.f5512g = new NetMgr(this);
        this.f5507b = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5737a(Activity activity, IApp iApp) {
        onActivityExecute(activity, ISysEventListener.SysEventType.onWebAppStop, iApp);
    }

    /* JADX INFO: renamed from: a */
    public void m5743a(Activity activity, Intent intent, IApp iApp, String str) {
        boolean z = this.f5515j != null ? !r7.onCoreStop() : true;
        this.f5509d = null;
        if (iApp != null) {
            dispatchEvent(IMgr.MgrType.AppMgr, 13, iApp);
        }
        if (z) {
            IActivityHandler iActivityHandler = DCloudAdapterUtil.getIActivityHandler(activity);
            TextUtils.equals(activity.getIntent().getStringExtra("appid"), str);
            if (iActivityHandler != null && iApp == null) {
                if (MobilePhoneModel.HUAWEI.equalsIgnoreCase(Build.MANUFACTURER) && Build.VERSION.SDK_INT >= 24) {
                    if (iApp != null) {
                        m5737a(activity, iApp);
                    }
                    Object objDispatchEvent = dispatchEvent(IMgr.MgrType.WindowMgr, 32, new Object[]{activity, str});
                    if (!(objDispatchEvent instanceof Boolean) || !((Boolean) objDispatchEvent).booleanValue()) {
                        activity.finish();
                    }
                } else {
                    MessageHandler.sendMessage(new a(iApp, activity, str), 10, null);
                }
            } else {
                activity.finish();
            }
        }
        BaseInfo.sGlobalFullScreen = false;
    }

    /* JADX INFO: renamed from: a */
    public IApp m5741a(Activity activity, String str, String str2, IOnCreateSplashView iOnCreateSplashView) {
        return m5742a(activity, str, str2, iOnCreateSplashView, false);
    }

    /* JADX INFO: renamed from: a */
    boolean m5746a(Intent intent, String str) {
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
        return !intent.getBooleanExtra(IntentConst.WEBAPP_ACTIVITY_HAS_STREAM_SPLASH, false);
    }

    /* JADX INFO: renamed from: a */
    public IApp m5742a(Activity activity, String str, String str2, IOnCreateSplashView iOnCreateSplashView, boolean z) {
        TestUtil.record("GET_STATUS_BY_APPID");
        Logger.m5243d("syncStartApp " + str);
        IMgr.MgrType mgrType = IMgr.MgrType.AppMgr;
        Object objDispatchEvent = dispatchEvent(mgrType, 12, str);
        byte b2 = objDispatchEvent != null ? Byte.parseByte(String.valueOf(objDispatchEvent)) : (byte) 1;
        TestUtil.print("GET_STATUS_BY_APPID");
        boolean zM5746a = m5746a(activity.getIntent(), str);
        if (1 == b2) {
            Logger.m5243d("syncStartApp " + str + " STATUS_UN_RUNNING");
            if (iOnCreateSplashView != null) {
                Logger.m5243d("syncStartApp " + str + " ShowSplash");
                iOnCreateSplashView.onCreateSplash(activity);
            }
        }
        if (!zM5746a) {
            return null;
        }
        try {
            TestUtil.record(TestUtil.START_APP_SET_ROOTVIEW, "启动" + str);
            IApp iApp = (IApp) dispatchEvent(mgrType, 0, new Object[]{activity, str, str2});
            iApp.setOnCreateSplashView(iOnCreateSplashView);
            if (z && (3 == b2 || 2 == b2)) {
                onActivityExecute(activity, ISysEventListener.SysEventType.onNewIntent, str2);
            }
            return iApp;
        } catch (Exception unused) {
            Logger.m5243d("syncStartApp appid=" + str);
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5745a(Activity activity, String str, String str2) {
        AsyncTaskHandler.executeThreadTask(new b(str, activity, str2));
    }

    /* JADX INFO: renamed from: a */
    private void m5739a(Context context, ISysEventListener.SysEventType sysEventType, Object obj) {
        Collection<IBoot> collectionValues;
        HashMap<String, IBoot> map = this.f5516k;
        if (map == null || (collectionValues = map.values()) == null) {
            return;
        }
        for (IBoot iBoot : collectionValues) {
            if (iBoot != null) {
                try {
                    int i = c.f5529a[sysEventType.ordinal()];
                    if (i == 1) {
                        iBoot.onStart(context, (Bundle) obj, new String[]{BaseInfo.sDefaultBootApp});
                    } else if (i == 2) {
                        iBoot.onStop();
                    } else if (i == 3) {
                        iBoot.onPause();
                    } else if (i == 4) {
                        iBoot.onResume();
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private Object m5734a(int i, Object obj) {
        Activity activity;
        IApp iApp;
        Intent intentObtainWebAppIntent;
        String strObtainAppId;
        if (i == -1) {
            return BaseInfo.sRuntimeMode;
        }
        if (i != 0) {
            if (i == 1) {
                return Boolean.valueOf(this.f5516k.containsValue((IBoot) obj));
            }
            if (i != 2) {
                return null;
            }
            Object[] objArr = (Object[]) obj;
            m5741a((Activity) objArr[0], (String) objArr[1], (String) objArr[2], (IOnCreateSplashView) objArr[3]);
            return null;
        }
        if (obj instanceof IApp) {
            iApp = (IApp) obj;
            activity = iApp.getActivity();
            intentObtainWebAppIntent = iApp.obtainWebAppIntent();
            strObtainAppId = iApp.obtainAppId();
        } else if (obj instanceof Object[]) {
            Object[] objArr2 = (Object[]) obj;
            activity = (Activity) objArr2[0];
            intentObtainWebAppIntent = (Intent) objArr2[1];
            strObtainAppId = (String) objArr2[2];
            iApp = null;
        } else {
            activity = null;
            iApp = null;
            intentObtainWebAppIntent = null;
            strObtainAppId = null;
        }
        if (!SDK.isUniMPSDK()) {
            C2062a.m5724f().m5727g();
        }
        m5743a(activity, intentObtainWebAppIntent, iApp, strObtainAppId);
        return null;
    }

    /* JADX INFO: renamed from: a */
    private void m5735a() {
        String str;
        String str2;
        String metaValue = AndroidResources.getMetaValue("DCLOUD_LOCALE");
        if (PdrUtil.isEmpty(metaValue) || metaValue.equalsIgnoreCase("default")) {
            return;
        }
        String[] strArrSplit = metaValue.split("_");
        String upperCase = "";
        String lowerCase = (strArrSplit.length <= 0 || (str2 = strArrSplit[0]) == null) ? "" : str2.toLowerCase(Locale.ENGLISH);
        if (strArrSplit.length > 1 && (str = strArrSplit[1]) != null) {
            upperCase = str.toUpperCase();
        }
        Locale.setDefault(new Locale(lowerCase, upperCase));
    }
}
