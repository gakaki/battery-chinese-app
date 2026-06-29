package io.dcloud.feature.p054ui.navigator;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.os.Build;
import android.text.TextUtils;
import android.view.Window;
import com.dcloud.android.widget.toast.ToastCompat;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.PdrR;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.p029ui.webview.DCWebView;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.constant.StringConst;
import io.dcloud.common.p033ui.blur.DCBlurDraweeView;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.LoadAppUtils;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.ShortCutUtil;
import io.dcloud.common.util.ShortcutCreateUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.TestUtil;
import io.dcloud.common.util.emulator.EmulatorCheckUtil;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class NavigatorUIFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: a */
    AbsMgr f6228a;

    /* JADX INFO: renamed from: io.dcloud.feature.ui.navigator.NavigatorUIFeatureImpl$a */
    class C2287a extends PermissionUtil.StreamPermissionRequest {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6229a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String[] f6230b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IApp f6231c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6232d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C2287a(IApp iApp, IWebview iWebview, String[] strArr, IApp iApp2, String str) {
            super(iApp);
            this.f6229a = iWebview;
            this.f6230b = strArr;
            this.f6231c = iApp2;
            this.f6232d = str;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            NavigatorUIFeatureImpl.this.m6379a(this.f6229a, this.f6230b, this.f6231c, this.f6232d);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.navigator.NavigatorUIFeatureImpl$b */
    class C2288b implements ISysEventListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ int f6234a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IApp f6235b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6236c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6237d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ String f6238e;

        C2288b(int i, IApp iApp, IWebview iWebview, String str, String str2) {
            this.f6234a = i;
            this.f6235b = iApp;
            this.f6236c = iWebview;
            this.f6237d = str;
            this.f6238e = str2;
        }

        @Override // io.dcloud.common.DHInterface.ISysEventListener
        public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
            Object[] objArr = (Object[]) obj;
            int iIntValue = ((Integer) objArr[0]).intValue();
            int[] iArr = (int[]) objArr[2];
            ISysEventListener.SysEventType sysEventType2 = ISysEventListener.SysEventType.onRequestPermissionsResult;
            if (sysEventType2 == sysEventType && iIntValue == this.f6234a) {
                this.f6235b.unregisterSysEventListener(this, sysEventType2);
                Deprecated_JSUtil.execCallback(this.f6236c, this.f6238e, StringUtil.format("{result:'%s'}", PermissionUtil.convert5PlusValue(iArr.length > 0 ? iArr[0] : this.f6236c.obtainApp().checkSelfPermission(this.f6237d, this.f6236c.obtainApp().obtainAppName()))), JSUtil.f5263OK, true, false);
            }
            return true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.navigator.NavigatorUIFeatureImpl$c */
    class RunnableC2289c implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Context f6240a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6241b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6242c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6243d;

        RunnableC2289c(Context context, String str, IWebview iWebview, String str2) {
            this.f6240a = context;
            this.f6241b = str;
            this.f6242c = iWebview;
            this.f6243d = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                JSUtil.execCallback(this.f6242c, this.f6243d, new JSONObject(StringUtil.format(DOMException.JSON_SHORTCUT_SUCCESS_INFO, ShortCutUtil.SHORT_CUT_EXISTING.equals(ShortCutUtil.requestShortCutForCommit(this.f6240a, this.f6241b)) ? AbsoluteConst.TRUE : AbsoluteConst.FALSE)), JSUtil.f5263OK, false);
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private void m6382b(Context context, IWebview iWebview, String str, String str2) {
        String strRequestShortCut = ShortCutUtil.requestShortCut(context, str2);
        try {
            JSUtil.execCallback(iWebview, str, new JSONObject(ShortCutUtil.SHORT_CUT_EXISTING.equals(strRequestShortCut) ? StringUtil.format(DOMException.JSON_SHORTCUT_RESULT_INFO, "existing") : ShortCutUtil.SHORT_CUT_NONE.equals(strRequestShortCut) ? StringUtil.format(DOMException.JSON_SHORTCUT_RESULT_INFO, "none") : ShortCutUtil.NOPERMISSIONS.equals(strRequestShortCut) ? StringUtil.format(DOMException.JSON_SHORTCUT_RESULT_INFO, ShortCutUtil.NOPERMISSIONS) : StringUtil.format(DOMException.JSON_SHORTCUT_RESULT_INFO, "unknown")), JSUtil.f5263OK, false);
        } catch (JSONException e) {
            e.printStackTrace();
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        int iStringToColor;
        IApp iAppObtainApp = iWebview.obtainApp();
        String strObtainAppId = iAppObtainApp.obtainAppId();
        str.hashCode();
        str.hashCode();
        byte b = -1;
        switch (str.hashCode()) {
            case -2079769446:
                if (str.equals("getOrientation")) {
                    b = 0;
                }
                break;
            case -1980692731:
                if (str.equals("hideSystemNavigation")) {
                    b = 1;
                }
                break;
            case -1921914628:
                if (str.equals("updateSplashscreen")) {
                    b = 2;
                }
                break;
            case -1763010304:
                if (str.equals("hasShortcut")) {
                    b = 3;
                }
                break;
            case -1294581845:
                if (str.equals("closeSplashscreen")) {
                    b = 4;
                }
                break;
            case -1250806682:
                if (str.equals("getStatusBarStyle")) {
                    b = 5;
                }
                break;
            case -1180327431:
                if (str.equals("isLogs")) {
                    b = 6;
                }
                break;
            case -831443264:
                if (str.equals("showSystemNavigation")) {
                    b = 7;
                }
                break;
            case -802912774:
                if (str.equals("isSimulator")) {
                    b = 8;
                }
                break;
            case -583672202:
                if (str.equals("removeSessionCookie")) {
                    b = 9;
                }
                break;
            case -452882469:
                if (str.equals("isImmersedStatusbar")) {
                    b = 10;
                }
                break;
            case -108255335:
                if (str.equals("getStatusBarBackground")) {
                    b = 11;
                }
                break;
            case 126640486:
                if (str.equals("setCookie")) {
                    b = 12;
                }
                break;
            case 204345677:
                if (str.equals("hasSplashscreen")) {
                    b = 13;
                }
                break;
            case 301825860:
                if (str.equals("getUserAgent")) {
                    b = 14;
                }
                break;
            case 341257562:
                if (str.equals("getCookie")) {
                    b = 15;
                }
                break;
            case 580068706:
                if (str.equals("createShortcut")) {
                    b = 16;
                }
                break;
            case 586449341:
                if (str.equals("setFullscreen")) {
                    b = 17;
                }
                break;
            case 586897223:
                if (str.equals("getUiStyle")) {
                    b = 18;
                }
                break;
            case 686218487:
                if (str.equals("checkPermission")) {
                    b = 19;
                }
                break;
            case 746581438:
                if (str.equals("requestPermission")) {
                    b = 20;
                }
                break;
            case 839078392:
                if (str.equals("isBackground")) {
                    b = 21;
                }
                break;
            case 1063979522:
                if (str.equals("getSignature")) {
                    b = 22;
                }
                break;
            case 1094478863:
                if (str.equals("hasNotchInScreen")) {
                    b = 23;
                }
                break;
            case 1204872973:
                if (str.equals("setStatusBarBackground")) {
                    b = 24;
                }
                break;
            case 1217359681:
                if (str.equals("removeAllCookie")) {
                    b = 25;
                }
                break;
            case 1365206181:
                if (str.equals("isFullScreen")) {
                    b = 26;
                }
                break;
            case 1841443122:
                if (str.equals("getStatusbarHeight")) {
                    b = 27;
                }
                break;
            case 1850818488:
                if (str.equals("setUserAgent")) {
                    b = 28;
                }
                break;
            case 1984754993:
                if (str.equals("setLogs")) {
                    b = 29;
                }
                break;
            case 2104007794:
                if (str.equals("setStatusBarStyle")) {
                    b = 30;
                }
                break;
        }
        String strWrapJsVar = null;
        switch (b) {
            case 0:
                try {
                    int rotation = iWebview.getActivity().getWindowManager().getDefaultDisplay().getRotation();
                    strWrapJsVar = JSUtil.wrapJsVar(rotation != 1 ? rotation != 2 ? rotation != 3 ? 0 : -90 : 180 : 90);
                } catch (Exception unused) {
                    strWrapJsVar = JSUtil.wrapJsVar(0.0f);
                }
                break;
            case 1:
                Window window = iAppObtainApp.getActivity().getWindow();
                window.getDecorView().setSystemUiVisibility(window.getDecorView().getSystemUiVisibility() | 4866);
                iWebview.obtainApp().setHideNavBarState(true);
                break;
            case 2:
                try {
                    JSONObject jSONObject = new JSONObject(strArr[0]);
                    SharedPreferences.Editor editorEdit = C1955SP.getOrCreateBundle(iWebview.getContext(), "pdr").edit();
                    String strObtainAppId2 = iAppObtainApp.obtainAppId();
                    String strOptString = jSONObject.optString("image", null);
                    if (!TextUtils.isEmpty(strOptString)) {
                        String strConvert2AbsFullPath = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strOptString);
                        if (PdrUtil.isDeviceRootDir(strConvert2AbsFullPath)) {
                            DHFile.copyFile(strConvert2AbsFullPath, StringConst.STREAMAPP_KEY_ROOTPATH + "splash/" + iAppObtainApp.obtainAppId() + ".png", true, false);
                        }
                        editorEdit.putString(C1955SP.UPDATE_SPLASH_IMG_PATH, strConvert2AbsFullPath);
                    }
                    if (!jSONObject.isNull(IApp.ConfigProperty.CONFIG_AUTOCLOSE)) {
                        editorEdit.putBoolean(strObtainAppId2 + C1955SP.UPDATE_SPLASH_AUTOCLOSE, jSONObject.optBoolean(IApp.ConfigProperty.CONFIG_AUTOCLOSE));
                    }
                    if (!jSONObject.isNull(IApp.ConfigProperty.CONFIG_DELAY)) {
                        editorEdit.putInt(strObtainAppId2 + C1955SP.UPDATE_SPLASH_DELAY, jSONObject.optInt(IApp.ConfigProperty.CONFIG_DELAY));
                    }
                    if (BaseInfo.isWap2AppAppid(strObtainAppId2)) {
                        if (!jSONObject.isNull(IApp.ConfigProperty.CONFIG_AUTOCLOSE_W2A)) {
                            editorEdit.putBoolean(strObtainAppId2 + C1955SP.UPDATE_SPLASH_AUTOCLOSE_W2A, jSONObject.optBoolean(IApp.ConfigProperty.CONFIG_AUTOCLOSE_W2A));
                        }
                        if (!jSONObject.isNull(IApp.ConfigProperty.CONFIG_DELAY_W2A)) {
                            editorEdit.putInt(strObtainAppId2 + C1955SP.UPDATE_SPLASH_DELAY_W2A, jSONObject.optInt(IApp.ConfigProperty.CONFIG_DELAY_W2A));
                        }
                    }
                    editorEdit.commit();
                } catch (JSONException e) {
                    e.printStackTrace();
                }
                break;
            case 3:
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Navigator-" + str);
                String str2 = strArr[0];
                String str3 = strArr[1];
                String strObtainAppName = iWebview.obtainApp().obtainAppName();
                try {
                    strObtainAppName = new JSONObject(str2).optString("name", strObtainAppName);
                } catch (JSONException e2) {
                    e2.printStackTrace();
                }
                m6382b(iWebview.getContext(), iWebview, str3, strObtainAppName);
                break;
            case 4:
                Logger.m5244d(Logger.MAIN_TAG, "appid=" + strObtainAppId + " closeSplashscreen");
                TestUtil.print(TestUtil.START_STREAM_APP, "closeSplashscreen appid=" + strObtainAppId);
                Logger.m5251i("download_manager", "javascript webapp task begin success appid=" + strObtainAppId + " closeSplashscreen");
                this.f6228a.processEvent(IMgr.MgrType.WindowMgr, 11, iWebview.obtainFrameView());
                break;
            case 5:
                strWrapJsVar = JSUtil.wrapJsVar(iAppObtainApp.obtainConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_MODE));
                break;
            case 6:
                strWrapJsVar = JSUtil.wrapJsVar(Logger.isOpen());
                break;
            case 7:
                Window window2 = iAppObtainApp.getActivity().getWindow();
                window2.getDecorView().setSystemUiVisibility(window2.getDecorView().getSystemUiVisibility() & (-515));
                iWebview.obtainApp().setHideNavBarState(false);
                break;
            case 8:
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Navigator-" + str);
                strWrapJsVar = JSUtil.wrapJsVar(EmulatorCheckUtil.getSingleInstance().emulatorCheck(iWebview.getContext()));
                break;
            case 9:
                try {
                    iWebview.removeSessionCookie();
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
                break;
            case 10:
                strWrapJsVar = JSUtil.wrapJsVar(iAppObtainApp.obtainStatusBarMgr().checkImmersedStatusBar(iWebview.getActivity(), Boolean.valueOf(iAppObtainApp.obtainConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_IMMERSED)).booleanValue()));
                break;
            case 11:
                if (Build.VERSION.SDK_INT >= 21) {
                    strWrapJsVar = JSUtil.wrapJsVar(PdrUtil.toHexFromColor(iAppObtainApp.getActivity().getWindow().getStatusBarColor()));
                }
                break;
            case 12:
                iWebview.setCookie(strArr[0], strArr[1]);
                break;
            case 13:
                strWrapJsVar = JSUtil.wrapJsVar(!iAppObtainApp.obtainWebAppRootView().didCloseSplash());
                break;
            case 14:
                boolean z = Boolean.parseBoolean(iAppObtainApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_funSetUA));
                String strObtainConfigProperty = iWebview.obtainApp().obtainConfigProperty(IApp.ConfigProperty.CONFIG_USER_AGENT);
                if (TextUtils.isEmpty(strObtainConfigProperty)) {
                    strObtainConfigProperty = "";
                }
                if (z) {
                    return strObtainConfigProperty;
                }
                boolean z2 = Boolean.parseBoolean(iAppObtainApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_CONCATENATE));
                boolean z3 = Boolean.parseBoolean(iAppObtainApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_H5PLUS));
                if (z2) {
                    strObtainConfigProperty = BaseInfo.sDefWebViewUserAgent + Operators.SPACE_STR + strObtainConfigProperty;
                }
                if (PdrUtil.isEmpty(strObtainConfigProperty)) {
                    strObtainConfigProperty = strObtainConfigProperty + BaseInfo.sDefWebViewUserAgent;
                }
                if (!z3) {
                    return strObtainConfigProperty;
                }
                strWrapJsVar = strObtainConfigProperty + DCWebView.UserAgentExtInfo;
                break;
                break;
            case 15:
                strWrapJsVar = iWebview.getCookie(strArr[0]);
                break;
            case 16:
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Navigator-" + str);
                PermissionUtil.usePermission(iWebview.getActivity(), IFeature.F_NAVIGATOR, "SHORTCUT", 2, new C2287a(iAppObtainApp, iWebview, strArr, iAppObtainApp, strObtainAppId));
                break;
            case 17:
                iAppObtainApp.setFullScreen(PdrUtil.parseBoolean(String.valueOf(strArr[0]), false, false));
                break;
            case 18:
                strWrapJsVar = JSUtil.wrapJsVar(AppRuntime.getAppDarkMode(iWebview.getContext()) ? DCBlurDraweeView.DARK : DCBlurDraweeView.LIGHT);
                break;
            case 19:
                strWrapJsVar = JSUtil.wrapJsVar(PermissionUtil.checkPermission(iWebview, strArr));
                break;
            case 20:
                String str4 = strArr[0];
                String str5 = strArr[1];
                int requestCode = PermissionUtil.getRequestCode();
                String strConvertNativePermission = PermissionUtil.convertNativePermission(str4);
                iAppObtainApp.registerSysEventListener(new C2288b(requestCode, iAppObtainApp, iWebview, strConvertNativePermission, str5), ISysEventListener.SysEventType.onRequestPermissionsResult);
                iAppObtainApp.requestPermissions(new String[]{strConvertNativePermission}, requestCode);
                break;
            case 21:
                strWrapJsVar = JSUtil.wrapJsVar(iAppObtainApp.obtainAppStatus() == 2);
                break;
            case 22:
                strWrapJsVar = JSUtil.wrapJsVar(LoadAppUtils.getAppSignatureSHA1(iWebview.getContext()));
                break;
            case 23:
                strWrapJsVar = JSUtil.wrapJsVar(QueryNotchTool.hasNotchInScreen(iWebview.getActivity()));
                break;
            case 24:
                String str6 = strArr[0];
                if (!TextUtils.isEmpty(str6)) {
                    try {
                        iStringToColor = Color.parseColor(str6);
                    } catch (Exception unused2) {
                        iStringToColor = PdrUtil.stringToColor(str6);
                    }
                    if (Build.VERSION.SDK_INT >= 21) {
                        iAppObtainApp.setConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_BC, strArr[0]);
                        iAppObtainApp.obtainStatusBarMgr().setStatusBarColor(iAppObtainApp.getActivity(), iStringToColor);
                    }
                }
                break;
            case 25:
                try {
                    iWebview.removeAllCookie();
                } catch (Exception e4) {
                    e4.printStackTrace();
                }
                break;
            case 26:
                strWrapJsVar = JSUtil.wrapJsVar(iAppObtainApp.isFullScreen());
                break;
            case 27:
                DeviceInfo.updateStatusBarHeight(iWebview.getActivity());
                strWrapJsVar = JSUtil.wrapJsVar(DeviceInfo.sStatusBarHeight / iWebview.getScale());
                break;
            case 28:
                String str7 = strArr[0];
                String str8 = strArr[1];
                iAppObtainApp.setConfigProperty(IApp.ConfigProperty.CONFIG_USER_AGENT, str7);
                iAppObtainApp.setConfigProperty(IApp.ConfigProperty.CONFIG_funSetUA, AbsoluteConst.TRUE);
                iAppObtainApp.setConfigProperty(IApp.ConfigProperty.CONFIG_H5PLUS, str8);
                iWebview.setWebviewProperty(IWebview.USER_AGENT, str7);
                break;
            case 29:
                Logger.setOpen(PdrUtil.parseBoolean(String.valueOf(strArr[0]), false, false));
                break;
            case 30:
                String str9 = strArr[0];
                iAppObtainApp.setConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_MODE, str9);
                iAppObtainApp.obtainStatusBarMgr().setStatusBarMode(iAppObtainApp.getActivity(), str9);
                break;
        }
        return strWrapJsVar;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f6228a = absMgr;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:29:0x00a0 A[Catch: Exception -> 0x00d4, TRY_LEAVE, TryCatch #5 {Exception -> 0x00d4, blocks: (B:27:0x009a, B:29:0x00a0), top: B:60:0x009a }] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00ae  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00bc  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00c0 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00da A[PHI: r7
      0x00da: PHI (r7v5 android.graphics.Bitmap) = (r7v4 android.graphics.Bitmap), (r7v9 android.graphics.Bitmap), (r7v9 android.graphics.Bitmap) binds: [B:46:0x00d7, B:38:0x00be, B:39:0x00c0] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean m6379a(IWebview iWebview, String[] strArr, IApp iApp, String str) {
        JSONException jSONException;
        String str2;
        String strOptString;
        JSONObject jSONObjectOptJSONObject;
        boolean zOptBoolean;
        boolean zOptBoolean2;
        boolean z;
        String strOptString2;
        String str3;
        String str4;
        String str5 = strArr[0];
        String str6 = strArr[1];
        String strOptString3 = "";
        String strOptString4 = StringUtil.format(iWebview.getContext().getString(C1853R.string.dcloud_short_cut_created), iApp.obtainAppName());
        try {
            JSONObject jSONObject = new JSONObject(str5);
            zOptBoolean = jSONObject.optBoolean(AbsoluteConst.INSTALL_OPTIONS_FORCE, true);
            if (zOptBoolean) {
                try {
                    strOptString4 = strOptString4 + iWebview.getActivity().getString(C1853R.string.dcloud_short_cut_created_removed_manually);
                } catch (JSONException e) {
                    jSONException = e;
                    str2 = "";
                    strOptString = str2;
                    jSONObjectOptJSONObject = null;
                    jSONException.printStackTrace();
                    z = zOptBoolean;
                    strOptString2 = strOptString3;
                    str3 = strOptString4;
                    zOptBoolean2 = true;
                    str4 = str2;
                    if (TextUtils.isEmpty(strOptString)) {
                    }
                    if (bitmapDecodeFile == null) {
                    }
                    if (bitmapDecodeFile == null) {
                    }
                    m6378a(iWebview, strOptString2, bitmapDecodeResource, str4, str3, jSONObjectOptJSONObject, z, zOptBoolean2, str6);
                    return false;
                }
            }
            strOptString2 = jSONObject.optString("name");
            try {
                strOptString = jSONObject.optString("icon");
                try {
                    strOptString3 = jSONObject.optString("classname");
                    if (jSONObject.has("toast")) {
                        strOptString4 = jSONObject.optString("toast");
                    }
                    jSONObjectOptJSONObject = jSONObject.optJSONObject("extra");
                    try {
                        z = zOptBoolean;
                        zOptBoolean2 = jSONObject.optBoolean("check", true);
                        str4 = strOptString3;
                        str3 = strOptString4;
                    } catch (JSONException e2) {
                        jSONException = e2;
                        str2 = strOptString3;
                        strOptString3 = strOptString2;
                        jSONException.printStackTrace();
                        z = zOptBoolean;
                        strOptString2 = strOptString3;
                        str3 = strOptString4;
                        zOptBoolean2 = true;
                        str4 = str2;
                    }
                } catch (JSONException e3) {
                    jSONException = e3;
                    str2 = strOptString3;
                    jSONObjectOptJSONObject = null;
                    strOptString3 = strOptString2;
                    jSONException.printStackTrace();
                    z = zOptBoolean;
                    strOptString2 = strOptString3;
                    str3 = strOptString4;
                    zOptBoolean2 = true;
                    str4 = str2;
                    if (TextUtils.isEmpty(strOptString)) {
                    }
                    if (bitmapDecodeFile == null) {
                    }
                    if (bitmapDecodeFile == null) {
                    }
                    m6378a(iWebview, strOptString2, bitmapDecodeResource, str4, str3, jSONObjectOptJSONObject, z, zOptBoolean2, str6);
                    return false;
                }
            } catch (JSONException e4) {
                jSONException = e4;
                str2 = "";
                strOptString = str2;
            }
        } catch (JSONException e5) {
            jSONException = e5;
            str2 = "";
            strOptString = str2;
            jSONObjectOptJSONObject = null;
            zOptBoolean = true;
        }
        try {
            bitmapDecodeFile = TextUtils.isEmpty(strOptString) ? null : BitmapFactory.decodeFile(iApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strOptString));
            if (bitmapDecodeFile == null) {
                try {
                    try {
                        bitmapDecodeFile = m6376a(iApp);
                    } catch (Exception e6) {
                        e6.printStackTrace();
                    }
                } catch (Exception e7) {
                    e = e7;
                    e.printStackTrace();
                }
            }
        } catch (Exception e8) {
            e = e8;
        }
        Bitmap bitmapDecodeResource = (bitmapDecodeFile == null && bitmapDecodeFile == null) ? BitmapFactory.decodeResource(iWebview.getContext().getResources(), PdrR.DRAWABLE_ICON) : bitmapDecodeFile;
        m6378a(iWebview, strOptString2, bitmapDecodeResource, str4, str3, jSONObjectOptJSONObject, z, zOptBoolean2, str6);
        return false;
    }

    /* JADX INFO: renamed from: b */
    private String m6381b(IApp iApp) {
        Intent intentObtainWebAppIntent = iApp.obtainWebAppIntent();
        return intentObtainWebAppIntent != null ? intentObtainWebAppIntent.getStringExtra(IntentConst.WEBAPP_ACTIVITY_APPICON) : "";
    }

    /* JADX INFO: renamed from: a */
    private void m6377a(Context context, IWebview iWebview, String str, String str2) {
        MessageHandler.postDelayed(new RunnableC2289c(context, str2, iWebview, str), Build.VERSION.SDK_INT >= 25 ? 1500 : 500);
    }

    /* JADX INFO: renamed from: a */
    private Bitmap m6376a(IApp iApp) {
        String strM6381b = m6381b(iApp);
        if (strM6381b != null) {
            return BitmapFactory.decodeFile(strM6381b);
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private void m6378a(IWebview iWebview, String str, Bitmap bitmap, String str2, String str3, JSONObject jSONObject, boolean z, boolean z2, String str4) {
        Intent intentObtainWebAppIntent;
        IApp iAppObtainApp = iWebview.obtainApp();
        String strObtainAppId = iAppObtainApp.obtainAppId();
        Activity activity = iWebview.getActivity();
        SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(iWebview.getContext(), "pdr");
        String strObtainAppName = PdrUtil.isEmpty(str) ? iAppObtainApp.obtainAppName() : str;
        boolean z3 = orCreateBundle.getBoolean(strObtainAppId + C1955SP.K_CREATED_SHORTCUT, false);
        String stringExtra = (!TextUtils.isEmpty(str2) || (intentObtainWebAppIntent = iWebview.obtainApp().obtainWebAppIntent()) == null) ? str2 : intentObtainWebAppIntent.getStringExtra(IntentConst.WEBAPP_SHORT_CUT_CLASS_NAME);
        if (Build.VERSION.SDK_INT >= 25) {
            if ((!ShortCutUtil.hasShortcut(activity, strObtainAppName) || z) && ShortCutUtil.createShortcutToDeskTop(activity, strObtainAppId, strObtainAppName, bitmap, stringExtra, jSONObject, true) && !TextUtils.isEmpty(str3)) {
                ToastCompat.makeText(activity.getApplicationContext(), (CharSequence) str3, 1).show();
            }
        } else if (ShortcutCreateUtil.isDuplicateLauncher(activity)) {
            if (ShortCutUtil.createShortcutToDeskTop(activity, strObtainAppId, strObtainAppName, bitmap, stringExtra, jSONObject, true) && !TextUtils.isEmpty(str3) && ShortcutCreateUtil.needToast(activity)) {
                ToastCompat.makeText(activity.getApplicationContext(), (CharSequence) str3, 1).show();
            }
        } else if (!ShortCutUtil.hasShortcut(activity, strObtainAppName)) {
            if (z) {
                if (!TextUtils.isEmpty(str3) && ShortcutCreateUtil.needToast(activity)) {
                    ToastCompat.makeText(activity.getApplicationContext(), (CharSequence) str3, 1).show();
                }
                ShortCutUtil.createShortcutToDeskTop(activity, strObtainAppId, strObtainAppName, bitmap, stringExtra, jSONObject, true);
            } else {
                if (z3) {
                    return;
                }
                if (ShortCutUtil.createShortcutToDeskTop(activity, strObtainAppId, strObtainAppName, bitmap, stringExtra, jSONObject, true) && !TextUtils.isEmpty(str3) && ShortcutCreateUtil.needToast(activity)) {
                    ToastCompat.makeText(activity.getApplicationContext(), (CharSequence) str3, 1).show();
                }
            }
        }
        m6377a(iWebview.getContext(), iWebview, str4, strObtainAppName);
    }
}
