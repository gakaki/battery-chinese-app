package io.dcloud.p057g;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.os.Build;
import android.os.Process;
import android.text.TextUtils;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.BaseFeature;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IBoot;
import io.dcloud.common.DHInterface.ICore;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWaiter;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.core.permission.PermissionControler;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.DataUtil;
import io.dcloud.common.util.ErrorDialogUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONException;

/* JADX INFO: renamed from: io.dcloud.g.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2455b extends AbsMgr implements IMgr.FeatureEvent {

    /* JADX INFO: renamed from: a */
    private HashMap<String, HashMap<String, String>> f6264a;

    /* JADX INFO: renamed from: b */
    private HashMap<String, String> f6265b;

    /* JADX INFO: renamed from: c */
    private HashMap<String, IFeature> f6266c;

    /* JADX INFO: renamed from: d */
    private HashMap<String, String> f6267d;

    /* JADX INFO: renamed from: e */
    private HashMap<String, IBoot> f6268e;

    /* JADX INFO: renamed from: f */
    private String f6269f;

    /* JADX INFO: renamed from: g */
    private ArrayList<String> f6270g;

    /* JADX INFO: renamed from: h */
    HashMap<String, String> f6271h;

    /* JADX INFO: renamed from: i */
    InterfaceC2456c f6272i;

    public C2455b(ICore iCore) {
        super(iCore, "featuremgr", IMgr.MgrType.FeatureMgr);
        this.f6264a = null;
        this.f6265b = null;
        this.f6266c = null;
        this.f6267d = null;
        this.f6268e = null;
        this.f6269f = null;
        this.f6270g = new ArrayList<>();
        this.f6271h = new HashMap<>();
        this.f6272i = null;
        m6405b();
        if (m6412c()) {
            return;
        }
        m6412c();
    }

    /* JADX INFO: renamed from: a */
    private String m6398a(IApp iApp, IFrameView iFrameView) {
        String strM6399a = this.f6271h.get(iApp.obtainAppId() + "_" + iApp.obtainAppVersionName());
        if (strM6399a == null) {
            strM6399a = m6399a(iApp, iFrameView.obtainWebView());
            if (Build.VERSION.SDK_INT > 19) {
                this.f6271h.put(iApp.obtainAppId() + "_" + iApp.obtainAppVersionName(), strM6399a);
            }
        }
        return strM6399a;
    }

    /* JADX INFO: renamed from: b */
    private String m6403b(IApp iApp) {
        String metaValue = AndroidResources.getMetaValue("DCLOUD_UNIPUSH");
        return (PdrUtil.isEmpty(metaValue) || !Boolean.valueOf(metaValue).booleanValue()) ? "" : "window.__isUniPush__ = true;";
    }

    /* JADX INFO: renamed from: c */
    private void m6407c(String str) {
        if (this.f6266c.get(str) == null) {
            try {
                IFeature iFeature = (IFeature) Class.forName(str).newInstance();
                this.f6266c.put(str, iFeature);
                iFeature.init(this, str);
            } catch (ClassNotFoundException | IllegalAccessException | InstantiationException unused) {
            }
        }
    }

    @Override // io.dcloud.common.DHInterface.IMgr
    public Object processEvent(IMgr.MgrType mgrType, int i, Object obj) {
        Object objDoForFeature;
        try {
        } catch (Throwable th) {
            Logger.m5254w("FeatureMgr.processEvent", th);
            return null;
        }
        if (checkMgrId(mgrType)) {
            switch (i) {
                case 0:
                    this.f6266c = new HashMap<>(1);
                    this.f6265b = new HashMap<>(1);
                    this.f6264a = new HashMap<>(1);
                    this.f6268e = new HashMap<>();
                    this.f6267d = new HashMap<>(1);
                    break;
                case 1:
                    Object[] objArr = (Object[]) obj;
                    objDoForFeature = !AbsoluteConst.UNI_SYNC_EXEC_METHOD.equalsIgnoreCase(String.valueOf(objArr[2])) ? m6404b(objArr) : m6400a(objArr);
                    break;
                case 2:
                    Object[] objArr2 = (Object[]) obj;
                    String strM6398a = m6398a((IApp) objArr2[0], (IFrameView) objArr2[1]);
                    if (strM6398a == null) {
                        Process.killProcess(Process.myPid());
                    }
                    break;
                case 3:
                    m6410a(String.valueOf(obj));
                    break;
                case 4:
                    objDoForFeature = this.f6264a.get(String.valueOf(obj));
                    break;
                case 5:
                    String[] strArr = (String[]) obj;
                    String str = strArr[0];
                    String str2 = strArr[1];
                    String str3 = strArr[2];
                    if (!PdrUtil.isEmpty(str) && !PdrUtil.isEmpty(str2)) {
                        this.f6265b.put(str.toLowerCase(Locale.ENGLISH), str2);
                    }
                    if (!PdrUtil.isEmpty(str3)) {
                        this.f6270g.add(str3);
                    }
                    break;
                case 8:
                    String[] strArr2 = (String[]) obj;
                    objDoForFeature = Boolean.valueOf(PermissionControler.checkPermission(strArr2[0], strArr2[1]));
                    break;
                case 9:
                    objDoForFeature = Boolean.valueOf(m6406b(String.valueOf(obj)));
                    break;
                case 10:
                    try {
                        Object[] objArr3 = (Object[]) obj;
                        Object obj2 = objArr3[0];
                        IFeature iFeatureM6411b = m6411b(String.valueOf(objArr3[1]), obj2 instanceof IWebview ? ((IWebview) obj2).getActivity() : obj2 instanceof IApp ? ((IApp) obj2).getActivity() : null);
                        if (iFeatureM6411b instanceof IWaiter) {
                            objDoForFeature = ((IWaiter) iFeatureM6411b).doForFeature(String.valueOf(objArr3[2]), objArr3[3]);
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                        return null;
                    }
                    break;
                case 11:
                    m6407c((String) ((Object[]) obj)[0]);
                    break;
            }
            return null;
        }
        objDoForFeature = this.mCore.dispatchEvent(mgrType, i, obj);
        return objDoForFeature;
    }

    @Override // io.dcloud.common.DHInterface.AbsMgr
    public void dispose() {
        HashMap<String, IFeature> map = this.f6266c;
        if (map != null) {
            Collection<IFeature> collectionValues = map.values();
            if (collectionValues != null) {
                Iterator<IFeature> it = collectionValues.iterator();
                while (it.hasNext()) {
                    it.next().dispose(null);
                }
            }
            this.f6266c.clear();
            this.f6266c = null;
        }
    }

    /* JADX INFO: renamed from: b */
    private synchronized String m6404b(Object[] objArr) {
        return m6400a(objArr);
    }

    /* JADX INFO: renamed from: d */
    HashMap<String, IBoot> m6413d() {
        IBoot iBoot;
        InstantiationException e;
        IllegalAccessException e2;
        ClassNotFoundException e3;
        ClassCastException e4;
        HashMap<String, IBoot> map = this.f6268e;
        HashMap<String, String> map2 = this.f6267d;
        PdrUtil.loadProperties2HashMap(map2, this.f6265b, this.f6264a, BaseInfo.s_properties);
        Set<String> setKeySet = map2.keySet();
        if (setKeySet != null) {
            map = new HashMap<>(2);
            this.f6268e = map;
            for (String str : setKeySet) {
                IBoot iBootM6394b = C2454a.m6394b(this, str);
                if (iBootM6394b == null) {
                    try {
                        iBoot = (IBoot) Class.forName(map2.get(str)).newInstance();
                        try {
                            if (iBoot instanceof BaseFeature) {
                                ((BaseFeature) iBoot).init(this, str);
                            }
                        } catch (ClassCastException e5) {
                            e4 = e5;
                            Logger.m5247e(Logger.MAIN_TAG, "FeatureMgr.loadBootOptions " + e4.getMessage());
                        } catch (ClassNotFoundException e6) {
                            e3 = e6;
                            Logger.m5247e(Logger.MAIN_TAG, "FeatureMgr.loadBootOptions " + e3.getMessage());
                        } catch (IllegalAccessException e7) {
                            e2 = e7;
                            Logger.m5244d(Logger.MAIN_TAG, "FeatureMgr.loadBootOptions " + e2.getMessage());
                        } catch (InstantiationException e8) {
                            e = e8;
                            Logger.m5244d(Logger.MAIN_TAG, "FeatureMgr.loadBootOptions " + e.getMessage());
                        }
                    } catch (ClassCastException e9) {
                        iBoot = iBootM6394b;
                        e4 = e9;
                    } catch (ClassNotFoundException e10) {
                        iBoot = iBootM6394b;
                        e3 = e10;
                    } catch (IllegalAccessException e11) {
                        iBoot = iBootM6394b;
                        e2 = e11;
                    } catch (InstantiationException e12) {
                        iBoot = iBootM6394b;
                        e = e12;
                    }
                    iBootM6394b = iBoot;
                }
                if (iBootM6394b != null) {
                    map.put(str, iBootM6394b);
                }
            }
        }
        HashMap<String, IBoot> mapM6401a = m6401a(map);
        m6402a(this.f6265b.values().iterator());
        Iterator<HashMap<String, String>> it = this.f6264a.values().iterator();
        while (it.hasNext()) {
            m6402a(it.next().values().iterator());
        }
        return mapM6401a;
    }

    /* JADX INFO: renamed from: b */
    IFeature m6411b(String str, Activity activity) {
        String str2;
        ClassNotFoundException e;
        IFeature iFeature;
        IFeature iFeature2;
        if (str.contains(",")) {
            String[] strArrSplit = str.split(",");
            String str3 = strArrSplit[0];
            str2 = strArrSplit[1];
            str = str3;
        } else {
            str2 = null;
        }
        IFeature iFeatureM6393a = this.f6266c.get(str);
        if (iFeatureM6393a != null) {
            return iFeatureM6393a;
        }
        String str4 = this.f6265b.get(str);
        if (!PdrUtil.isEmpty(str4)) {
            str2 = str4;
        }
        if (str2 != null && this.f6268e.containsKey(str)) {
            IBoot iBoot = this.f6268e.get(str);
            if ((iBoot instanceof BaseFeature) && str2.equals(iBoot.getClass().getName())) {
                iFeatureM6393a = (BaseFeature) iBoot;
            }
        }
        if (iFeatureM6393a != null) {
            this.f6266c.put(str, iFeatureM6393a);
            return iFeatureM6393a;
        }
        if (str2 != null) {
            try {
                iFeatureM6393a = C2454a.m6393a(this, str);
                if (iFeatureM6393a == null) {
                    iFeature = (IFeature) Class.forName(str2).newInstance();
                    try {
                        this.f6266c.put(str, iFeature);
                        iFeature.init(this, str);
                        iFeatureM6393a = iFeature;
                    } catch (ClassNotFoundException e2) {
                        e = e2;
                        Logger.m5251i("featuremgr", "loadFeature error " + e.toString());
                        try {
                            iFeature2 = (IFeature) m6395a(str, activity);
                            if (iFeature2 == null) {
                                return iFeature2;
                            }
                            try {
                                this.f6266c.put(str, iFeature2);
                                iFeature2.init(this, str);
                                return iFeature2;
                            } catch (Exception e3) {
                                e = e3;
                                e.printStackTrace();
                                return iFeature2;
                            }
                        } catch (Exception e4) {
                            e = e4;
                            iFeature2 = iFeature;
                        }
                    } catch (IllegalAccessException e5) {
                        e = e5;
                        iFeatureM6393a = iFeature;
                        e.printStackTrace();
                        return iFeatureM6393a;
                    } catch (InstantiationException e6) {
                        e = e6;
                        iFeatureM6393a = iFeature;
                        e.printStackTrace();
                        return iFeatureM6393a;
                    }
                } else {
                    this.f6266c.put(str, iFeatureM6393a);
                }
                return iFeatureM6393a;
            } catch (ClassNotFoundException e7) {
                IFeature iFeature3 = iFeatureM6393a;
                e = e7;
                iFeature = iFeature3;
            } catch (IllegalAccessException e8) {
                e = e8;
            } catch (InstantiationException e9) {
                e = e9;
            }
        } else {
            try {
                IFeature iFeature4 = (IFeature) m6395a(str, activity);
                if (iFeature4 != null) {
                    try {
                        this.f6266c.put(str, iFeature4);
                        iFeature4.init(this, str);
                    } catch (Exception e10) {
                        e = e10;
                        iFeatureM6393a = iFeature4;
                        e.printStackTrace();
                        return iFeatureM6393a;
                    }
                }
                return iFeature4;
            } catch (Exception e11) {
                e = e11;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public String m6408a(IWebview iWebview) {
        StringBuffer stringBuffer = new StringBuffer();
        String webviewUUID = iWebview.getWebviewUUID();
        if (PdrUtil.isEmpty(webviewUUID)) {
            webviewUUID = String.valueOf(iWebview.obtainFrameView().hashCode());
        }
        stringBuffer.append("window.__HtMl_Id__= '" + webviewUUID + "';");
        if (PdrUtil.isEmpty(iWebview.obtainFrameId())) {
            stringBuffer.append("window.__WebVieW_Id__= undefined;");
        } else {
            stringBuffer.append("window.__WebVieW_Id__= '" + iWebview.obtainFrameId() + "';");
        }
        stringBuffer.append("try{window.plus.__tag__='_plus_all_'}catch(e){}");
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: c */
    public boolean m6412c() {
        try {
            if (BaseInfo.ISDEBUG && DHFile.isExist("/sdcard/dcloud/all.js")) {
                this.f6269f = new String(PlatformUtil.getFileContent("/sdcard/dcloud/all.js", 2));
            } else {
                this.f6269f = new String(PlatformUtil.getFileContent(DCloudAdapterUtil.getRuntimeJsPath(), 1));
            }
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: a */
    private String m6399a(IApp iApp, IWebview iWebview) {
        StringBuffer stringBuffer = new StringBuffer("javascript:function __load__plus__(){try{");
        int i = Build.VERSION.SDK_INT;
        if (i <= 19) {
            stringBuffer.append(m6408a(iWebview));
        }
        if (TextUtils.isEmpty(this.f6269f) || this.f6269f.length() < 400) {
            return null;
        }
        stringBuffer.append("window._____isDebug_____=" + BaseInfo.ISDEBUG + ";");
        stringBuffer.append("window._____platform_____=1;");
        stringBuffer.append("window._____platform_os_version_____=" + i + ";");
        stringBuffer.append(this.f6269f);
        if (PermissionControler.checkPermission(iApp.obtainAppId(), IFeature.F_DEVICE.toLowerCase(Locale.ENGLISH)) || !iApp.manifestBeParsed()) {
            if (PdrUtil.isEmpty(DeviceInfo.DEVICESTATUS_JS)) {
                try {
                    DeviceInfo.initGsmCdmaCell();
                } catch (SecurityException e) {
                    e.printStackTrace();
                }
                DeviceInfo.getDevicestatus_js(iApp);
            }
            stringBuffer.append(DeviceInfo.DEVICESTATUS_JS);
        }
        SDK.IntegratedMode integratedMode = BaseInfo.sRuntimeMode;
        StringBuilder sb = new StringBuilder("window.__NWin_Enable__=");
        sb.append(integratedMode == SDK.IntegratedMode.WEBVIEW ? String.valueOf(false) : String.valueOf(true));
        sb.append(";");
        stringBuffer.append(sb.toString());
        if (PermissionControler.checkPermission(iApp.obtainAppId(), IFeature.F_RUNTIME) || !iApp.manifestBeParsed()) {
            String strObtainConfigProperty = iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_LOADED_TIME);
            stringBuffer.append(StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, BaseInfo.ISAMU ? StringUtil.format(AbsoluteConst.JS_RUNTIME_VERSIONs, iApp.obtainAppVersionName(), "1.9.9.82272", iApp.obtainAppId(), strObtainConfigProperty) : StringUtil.format(AbsoluteConst.JS_RUNTIME_VERSIONs, AndroidResources.mApplicationInfo.versionName, "1.9.9.82272", iApp.obtainAppId(), strObtainConfigProperty)));
            stringBuffer.append(StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, StringUtil.format(AbsoluteConst.JS_RUNTIME_ARGUMENTS, DataUtil.utf8ToUnicode(iApp.obtainRuntimeArgs(true)))));
            String launcherData = BaseInfo.getLauncherData(iApp.obtainAppId());
            if (!PdrUtil.isEmpty(iApp.obtainWebAppIntent())) {
                String stringExtra = iApp.obtainWebAppIntent().getStringExtra(IntentConst.FROM_STREAM_OPEN_FLAG);
                if (!TextUtils.isEmpty(stringExtra) && !TextUtils.equals(stringExtra, iApp.obtainAppId())) {
                    launcherData = launcherData + ":" + stringExtra;
                }
            }
            stringBuffer.append(StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, StringUtil.format(AbsoluteConst.JS_RUNTIME_LAUNCHER, launcherData)));
            stringBuffer.append(StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, StringUtil.format(AbsoluteConst.JS_RUNTIME_CHANNEL, BaseInfo.getAnalysisChannel())));
            String bundleData = C1955SP.getBundleData(iApp.getActivity(), "pdr", iApp.obtainAppId() + AbsoluteConst.LAUNCHTYPE);
            if (TextUtils.isEmpty(bundleData)) {
                bundleData = "default";
            }
            stringBuffer.append(StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, StringUtil.format(AbsoluteConst.JS_RUNTIME_ORIGIN, bundleData)));
            stringBuffer.append(StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, StringUtil.format(AbsoluteConst.JS_RUNTIME_STARTUPTIME, String.valueOf(BaseInfo.getStartupTimeData(iApp.obtainAppId())))));
            stringBuffer.append(StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, StringUtil.format(AbsoluteConst.JS_RUNTIME_PROCESSID, Long.valueOf(BaseInfo.sProcessId))));
            stringBuffer.append(StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, StringUtil.format("p.runtime.versionCode = %d;", Integer.valueOf(AndroidResources.versionCode))));
            if (BaseInfo.isUniAppAppid(iApp)) {
                stringBuffer.append(StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, StringUtil.format("p.runtime.uniVersion = '%s';", BaseInfo.uniVersionV3)));
            }
        }
        if (PermissionControler.checkPermission(iApp.obtainAppId(), IFeature.F_NAVIGATOR)) {
            DeviceInfo.updateStatusBarHeight(iWebview.getActivity());
            stringBuffer.append(String.format(Locale.UK, AbsoluteConst.JS_NAVIGATOR_STATUSBAR_HEIGHT, Float.valueOf(DeviceInfo.sStatusBarHeight / iWebview.getScale())));
        }
        int size = this.f6270g.size();
        for (int i2 = 0; i2 < size; i2++) {
            stringBuffer.append(this.f6270g.get(i2));
        }
        stringBuffer.append(m6396a());
        stringBuffer.append("}catch(e){console.log('__load__plus__ function error=' + e);}}window.__load__plus__&&window.__load__plus__();");
        stringBuffer.append(m6397a(iApp));
        stringBuffer.append(m6403b(iApp));
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: b */
    private void m6405b() {
        try {
            this.f6272i = (InterfaceC2456c) Class.forName("io.dcloud.feature.d").getConstructor(Context.class).newInstance(getContext());
        } catch (Exception unused) {
            Logger.m5246e("fmgr no dp");
        }
    }

    /* JADX INFO: renamed from: b */
    private boolean m6406b(String str) {
        return this.f6265b.containsKey(str);
    }

    /* JADX INFO: renamed from: a */
    private String m6397a(IApp iApp) {
        if (BaseInfo.isUniNViewBackgroud()) {
            String str = (String) processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iApp, "weex,io.dcloud.feature.weex.WeexFeature", "getUniNViewModules", null});
            if (!PdrUtil.isEmpty(str)) {
                return "window.__NATIVE_PLUGINS__ = " + str + ";window.__NATIVE_PLUGINS_REGISTERED__ = true;";
            }
        }
        return "";
    }

    /* JADX INFO: renamed from: a */
    private String m6396a() {
        StringBuffer stringBuffer = new StringBuffer(";Object.defineProperty(plus.screen,\"resolutionHeight\",{get:function(){var e=window,l=e.__html5plus__&&e.__html5plus__.isReady?e.__html5plus__:n.plus&&n.plus.isReady?n.plus:window.plus;return l.bridge.execSync(\"Device\",\"s.resolutionHeight\",[])}}),Object.defineProperty(plus.screen,\"resolutionWidth\",{get:function(){var e=window,l=e.__html5plus__&&e.__html5plus__.isReady?e.__html5plus__:n.plus&&n.plus.isReady?n.plus:window.plus;return l.bridge.execSync(\"Device\",\"s.resolutionWidth\",[])}}),Object.defineProperty(plus.display,\"resolutionHeight\",{get:function(){var e=window,l=e.__html5plus__&&e.__html5plus__.isReady?e.__html5plus__:n.plus&&n.plus.isReady?n.plus:window.plus;return l.bridge.execSync(\"Device\",\"d.resolutionHeight\",[])}}),Object.defineProperty(plus.display,\"resolutionWidth\",{get:function(){var e=window,l=e.__html5plus__&&e.__html5plus__.isReady?e.__html5plus__:n.plus&&n.plus.isReady?n.plus:window.plus;return l.bridge.execSync(\"Device\",\"d.resolutionWidth\",[])}});;plus.webview.__test__('save');");
        if (Build.VERSION.SDK_INT > 19) {
            stringBuffer.append("plus.webview.__test__('update');");
        }
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: a */
    private String m6400a(Object[] objArr) {
        IWebview iWebview = (IWebview) objArr[0];
        String lowerCase = String.valueOf(objArr[1]).toLowerCase(Locale.ENGLISH);
        String strValueOf = String.valueOf(objArr[2]);
        JSONArray jSONArray = (JSONArray) objArr[3];
        String str = null;
        strArrJsonArrayToStringArr = null;
        String[] strArrJsonArrayToStringArr = null;
        str = null;
        str = null;
        str = null;
        if (iWebview != null && iWebview.obtainApp() != null && iWebview.obtainFrameView() != null && iWebview.obtainFrameView().obtainWebView() != null) {
            IFeature iFeatureM6411b = m6411b(lowerCase, iWebview.getActivity());
            if (iFeatureM6411b != null) {
                if (iFeatureM6411b instanceof BaseFeature) {
                    BaseFeature baseFeature = (BaseFeature) iFeatureM6411b;
                    if (!baseFeature.isOldMode()) {
                        return baseFeature.execute(iWebview, strValueOf, jSONArray);
                    }
                }
                if (jSONArray != null) {
                    try {
                        strArrJsonArrayToStringArr = JSUtil.jsonArrayToStringArr(jSONArray);
                    } catch (JSONException e) {
                        e.printStackTrace();
                    }
                }
                return iFeatureM6411b.execute(iWebview, strValueOf, strArrJsonArrayToStringArr);
            }
            str = "";
            if (iWebview.obtainFrameView().getFrameType() != 3 && !PermissionControler.checkSafePermission(iWebview.obtainApp().obtainAppId(), lowerCase)) {
                Logger.m5247e("featuremgr", "not found " + lowerCase + " feature plugin ; action=" + strValueOf + ";" + StringUtil.format(getContext().getString(C1853R.string.dcloud_feature_error_tips), lowerCase));
                m6409a(iWebview, lowerCase);
            }
        }
        return str;
    }

    /* JADX INFO: renamed from: a */
    private Object m6395a(String str, Activity activity) {
        InterfaceC2456c interfaceC2456c = this.f6272i;
        if (interfaceC2456c != null) {
            return interfaceC2456c.m6415a(str, activity);
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private HashMap<String, IBoot> m6401a(HashMap<String, IBoot> map) {
        if (this.f6272i == null) {
            return map;
        }
        if (map == null) {
            map = new HashMap<>();
        }
        Set<String> setKeySet = this.f6272i.m6416a().keySet();
        if (setKeySet != null) {
            for (String str : setKeySet) {
                Object objM6414a = this.f6272i.m6414a(str);
                if (objM6414a != null) {
                    if (objM6414a instanceof BaseFeature) {
                        ((BaseFeature) objM6414a).init(this, str);
                    }
                    map.put(str, (IBoot) objM6414a);
                }
            }
        }
        return map;
    }

    /* JADX INFO: renamed from: a */
    private void m6402a(Iterator<String> it) {
        if (SDK.isUniMPSDK()) {
            return;
        }
        while (it.hasNext()) {
            String strValueOf = String.valueOf(PlatformUtil.invokeMethod(it.next(), "getJsContent"));
            if (!PdrUtil.isEmpty(strValueOf)) {
                this.f6270g.add(strValueOf);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6410a(String str) {
        String next;
        Collection<IFeature> collectionValues;
        HashMap<String, IFeature> map = this.f6266c;
        if (map != null && (collectionValues = map.values()) != null) {
            Iterator<IFeature> it = collectionValues.iterator();
            while (it.hasNext()) {
                try {
                    it.next().dispose(str);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
        HashMap<String, String> map2 = this.f6271h;
        if (map2 != null) {
            Iterator<String> it2 = map2.keySet().iterator();
            while (true) {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
                if (next.startsWith(str + "_")) {
                    break;
                }
            }
            if (TextUtils.isEmpty(next)) {
                return;
            }
            this.f6271h.remove(next);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6409a(IWebview iWebview, String str) {
        Dialog lossDialog = ErrorDialogUtil.getLossDialog(iWebview, StringUtil.format(iWebview.getContext().getString(C1853R.string.dcloud_feature_error_tips2) + "https://ask.dcloud.net.cn/article/283", str), "https://ask.dcloud.net.cn/article/283", str);
        if (lossDialog != null) {
            lossDialog.show();
        }
    }
}
