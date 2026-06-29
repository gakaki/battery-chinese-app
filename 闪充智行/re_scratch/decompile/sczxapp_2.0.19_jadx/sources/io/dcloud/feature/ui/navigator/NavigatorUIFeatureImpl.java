package io.dcloud.feature.ui.navigator;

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
import com.google.android.gms.common.ConnectionResult;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.io.DHFile;
import io.dcloud.common.adapter.ui.webview.DCWebView;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.adapter.util.SP;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.constant.StringConst;
import io.dcloud.common.ui.blur.DCBlurDraweeView;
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

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class NavigatorUIFeatureImpl implements IFeature {
    AbsMgr a;

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    class a extends PermissionUtil.StreamPermissionRequest {
        final /* synthetic */ IWebview a;
        final /* synthetic */ String[] b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ IApp f703c;
        final /* synthetic */ String d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(IApp iApp, IWebview iWebview, String[] strArr, IApp iApp2, String str) {
            super(iApp);
            this.a = iWebview;
            this.b = strArr;
            this.f703c = iApp2;
            this.d = str;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            NavigatorUIFeatureImpl.this.a(this.a, this.b, this.f703c, this.d);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    class b implements ISysEventListener {
        final /* synthetic */ int a;
        final /* synthetic */ IApp b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ IWebview f704c;
        final /* synthetic */ String d;
        final /* synthetic */ String e;

        b(int i, IApp iApp, IWebview iWebview, String str, String str2) {
            this.a = i;
            this.b = iApp;
            this.f704c = iWebview;
            this.d = str;
            this.e = str2;
        }

        @Override // io.dcloud.common.DHInterface.ISysEventListener
        public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
            Object[] objArr = (Object[]) obj;
            int iIntValue = ((Integer) objArr[0]).intValue();
            int[] iArr = (int[]) objArr[2];
            ISysEventListener.SysEventType sysEventType2 = ISysEventListener.SysEventType.onRequestPermissionsResult;
            if (sysEventType2 == sysEventType && iIntValue == this.a) {
                this.b.unregisterSysEventListener(this, sysEventType2);
                Deprecated_JSUtil.execCallback(this.f704c, this.e, StringUtil.format("{result:'%s'}", PermissionUtil.convert5PlusValue(iArr.length > 0 ? iArr[0] : this.f704c.obtainApp().checkSelfPermission(this.d, this.f704c.obtainApp().obtainAppName()))), JSUtil.OK, true, false);
            }
            return true;
        }
    }

    private void b(Context context, IWebview iWebview, String str, String str2) {
        String strRequestShortCut = ShortCutUtil.requestShortCut(context, str2);
        try {
            JSUtil.execCallback(iWebview, str, new JSONObject(ShortCutUtil.SHORT_CUT_EXISTING.equals(strRequestShortCut) ? StringUtil.format(DOMException.JSON_SHORTCUT_RESULT_INFO, "existing") : ShortCutUtil.SHORT_CUT_NONE.equals(strRequestShortCut) ? StringUtil.format(DOMException.JSON_SHORTCUT_RESULT_INFO, "none") : ShortCutUtil.NOPERMISSIONS.equals(strRequestShortCut) ? StringUtil.format(DOMException.JSON_SHORTCUT_RESULT_INFO, ShortCutUtil.NOPERMISSIONS) : StringUtil.format(DOMException.JSON_SHORTCUT_RESULT_INFO, "unknown")), JSUtil.OK, false);
        } catch (JSONException e) {
            e.printStackTrace();
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        IApp iAppObtainApp;
        String strObtainAppId;
        int iStringToColor;
        iAppObtainApp = iWebview.obtainApp();
        strObtainAppId = iAppObtainApp.obtainAppId();
        str.getClass();
        str.hashCode();
        switch (str) {
            case "getOrientation":
                try {
                    int rotation = iWebview.getActivity().getWindowManager().getDefaultDisplay().getRotation();
                    return JSUtil.wrapJsVar(rotation != 1 ? rotation != 2 ? rotation != 3 ? 0 : -90 : 180 : 90);
                } catch (Exception unused) {
                    return JSUtil.wrapJsVar(0.0f);
                }
            case "hideSystemNavigation":
                Window window = iAppObtainApp.getActivity().getWindow();
                window.getDecorView().setSystemUiVisibility(window.getDecorView().getSystemUiVisibility() | 4866);
                iWebview.obtainApp().setHideNavBarState(true);
                return null;
            case "updateSplashscreen":
                try {
                    JSONObject jSONObject = new JSONObject(strArr[0]);
                    SharedPreferences.Editor editorEdit = SP.getOrCreateBundle(iWebview.getContext(), "pdr").edit();
                    String strObtainAppId2 = iAppObtainApp.obtainAppId();
                    String strOptString = jSONObject.optString("image", null);
                    if (!TextUtils.isEmpty(strOptString)) {
                        String strConvert2AbsFullPath = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strOptString);
                        if (PdrUtil.isDeviceRootDir(strConvert2AbsFullPath)) {
                            DHFile.copyFile(strConvert2AbsFullPath, StringConst.STREAMAPP_KEY_ROOTPATH + "splash/" + iAppObtainApp.obtainAppId() + ".png", true, false);
                        }
                        editorEdit.putString(SP.UPDATE_SPLASH_IMG_PATH, strConvert2AbsFullPath);
                    }
                    if (!jSONObject.isNull(IApp.ConfigProperty.CONFIG_AUTOCLOSE)) {
                        editorEdit.putBoolean(strObtainAppId2 + SP.UPDATE_SPLASH_AUTOCLOSE, jSONObject.optBoolean(IApp.ConfigProperty.CONFIG_AUTOCLOSE));
                    }
                    if (!jSONObject.isNull(IApp.ConfigProperty.CONFIG_DELAY)) {
                        editorEdit.putInt(strObtainAppId2 + SP.UPDATE_SPLASH_DELAY, jSONObject.optInt(IApp.ConfigProperty.CONFIG_DELAY));
                    }
                    if (BaseInfo.isWap2AppAppid(strObtainAppId2)) {
                        if (!jSONObject.isNull(IApp.ConfigProperty.CONFIG_AUTOCLOSE_W2A)) {
                            editorEdit.putBoolean(strObtainAppId2 + SP.UPDATE_SPLASH_AUTOCLOSE_W2A, jSONObject.optBoolean(IApp.ConfigProperty.CONFIG_AUTOCLOSE_W2A));
                        }
                        if (!jSONObject.isNull(IApp.ConfigProperty.CONFIG_DELAY_W2A)) {
                            editorEdit.putInt(strObtainAppId2 + SP.UPDATE_SPLASH_DELAY_W2A, jSONObject.optInt(IApp.ConfigProperty.CONFIG_DELAY_W2A));
                        }
                    }
                    editorEdit.commit();
                    return null;
                } catch (JSONException e) {
                    e.printStackTrace();
                    return null;
                }
            case "hasShortcut":
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Navigator-" + str);
                String str2 = strArr[0];
                String str3 = strArr[1];
                String strObtainAppName = iWebview.obtainApp().obtainAppName();
                try {
                    strObtainAppName = new JSONObject(str2).optString("name", strObtainAppName);
                    break;
                } catch (JSONException e2) {
                    e2.printStackTrace();
                }
                b(iWebview.getContext(), iWebview, str3, strObtainAppName);
                return null;
            case "closeSplashscreen":
                Logger.d(Logger.MAIN_TAG, "appid=" + strObtainAppId + " closeSplashscreen");
                TestUtil.print(TestUtil.START_STREAM_APP, "closeSplashscreen appid=" + strObtainAppId);
                Logger.i("download_manager", "javascript webapp task begin success appid=" + strObtainAppId + " closeSplashscreen");
                this.a.processEvent(IMgr.MgrType.WindowMgr, 11, iWebview.obtainFrameView());
                return null;
            case "getStatusBarStyle":
                return JSUtil.wrapJsVar(iAppObtainApp.obtainConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_MODE));
            case "isLogs":
                return JSUtil.wrapJsVar(Logger.isOpen());
            case "showSystemNavigation":
                Window window2 = iAppObtainApp.getActivity().getWindow();
                window2.getDecorView().setSystemUiVisibility(window2.getDecorView().getSystemUiVisibility() & (-515));
                iWebview.obtainApp().setHideNavBarState(false);
                return null;
            case "isSimulator":
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Navigator-" + str);
                return JSUtil.wrapJsVar(EmulatorCheckUtil.getSingleInstance().emulatorCheck(iWebview.getContext()));
            case "removeSessionCookie":
                try {
                    iWebview.removeSessionCookie();
                    return null;
                } catch (Exception e3) {
                    e3.printStackTrace();
                    return null;
                }
            case "isImmersedStatusbar":
                return JSUtil.wrapJsVar(iAppObtainApp.obtainStatusBarMgr().checkImmersedStatusBar(iWebview.getActivity(), Boolean.valueOf(iAppObtainApp.obtainConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_IMMERSED)).booleanValue()));
            case "getStatusBarBackground":
                return JSUtil.wrapJsVar(PdrUtil.toHexFromColor(iAppObtainApp.getActivity().getWindow().getStatusBarColor()));
            case "setCookie":
                iWebview.setCookie(strArr[0], strArr[1]);
                return null;
            case "hasSplashscreen":
                return JSUtil.wrapJsVar(!iAppObtainApp.obtainWebAppRootView().didCloseSplash());
            case "getUserAgent":
                boolean z = Boolean.parseBoolean(iAppObtainApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_funSetUA));
                String strObtainConfigProperty = iWebview.obtainApp().obtainConfigProperty(IApp.ConfigProperty.CONFIG_USER_AGENT);
                if (TextUtils.isEmpty(strObtainConfigProperty)) {
                    strObtainConfigProperty = "";
                }
                if (!z) {
                    boolean z2 = Boolean.parseBoolean(iAppObtainApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_CONCATENATE));
                    boolean z3 = Boolean.parseBoolean(iAppObtainApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_H5PLUS));
                    if (z2) {
                        strObtainConfigProperty = BaseInfo.sDefWebViewUserAgent + Operators.SPACE_STR + strObtainConfigProperty;
                    }
                    if (PdrUtil.isEmpty(strObtainConfigProperty)) {
                        strObtainConfigProperty = strObtainConfigProperty + BaseInfo.sDefWebViewUserAgent;
                    }
                    if (z3) {
                        return strObtainConfigProperty + DCWebView.UserAgentExtInfo;
                    }
                }
                return strObtainConfigProperty;
            case "getCookie":
                return iWebview.getCookie(strArr[0]);
            case "createShortcut":
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Navigator-" + str);
                PermissionUtil.usePermission(iWebview.getActivity(), IFeature.F_NAVIGATOR, "SHORTCUT", 2, new a(iAppObtainApp, iWebview, strArr, iAppObtainApp, strObtainAppId));
                return null;
            case "setFullscreen":
                iAppObtainApp.setFullScreen(PdrUtil.parseBoolean(String.valueOf(strArr[0]), false, false));
                break;
            case "getUiStyle":
                return JSUtil.wrapJsVar(AppRuntime.getAppDarkMode(iWebview.getContext()) ? DCBlurDraweeView.DARK : DCBlurDraweeView.LIGHT);
            case "checkPermission":
                return JSUtil.wrapJsVar(PermissionUtil.checkPermission(iWebview, strArr));
            case "requestPermission":
                String str4 = strArr[0];
                String str5 = strArr[1];
                int requestCode = PermissionUtil.getRequestCode();
                String strConvertNativePermission = PermissionUtil.convertNativePermission(str4);
                iAppObtainApp.registerSysEventListener(new b(requestCode, iAppObtainApp, iWebview, strConvertNativePermission, str5), ISysEventListener.SysEventType.onRequestPermissionsResult);
                iAppObtainApp.requestPermissions(new String[]{strConvertNativePermission}, requestCode);
                break;
            case "isBackground":
                return JSUtil.wrapJsVar(iAppObtainApp.obtainAppStatus() == 2);
            case "getSignature":
                return JSUtil.wrapJsVar(LoadAppUtils.getAppSignatureSHA1(iWebview.getContext()));
            case "hasNotchInScreen":
                return JSUtil.wrapJsVar(QueryNotchTool.hasNotchInScreen(iWebview.getActivity()));
            case "setStatusBarBackground":
                String str6 = strArr[0];
                if (!TextUtils.isEmpty(str6)) {
                    try {
                        iStringToColor = Color.parseColor(str6);
                        break;
                    } catch (Exception unused2) {
                        iStringToColor = PdrUtil.stringToColor(str6);
                    }
                    iAppObtainApp.setConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_BC, strArr[0]);
                    iAppObtainApp.obtainStatusBarMgr().setStatusBarColor(iAppObtainApp.getActivity(), iStringToColor);
                    break;
                }
                break;
            case "removeAllCookie":
                try {
                    iWebview.removeAllCookie();
                    break;
                } catch (Exception e4) {
                    e4.printStackTrace();
                    break;
                }
                break;
            case "isFullScreen":
                return JSUtil.wrapJsVar(iAppObtainApp.isFullScreen());
            case "getStatusbarHeight":
                DeviceInfo.updateStatusBarHeight(iWebview.getActivity());
                return JSUtil.wrapJsVar(DeviceInfo.sStatusBarHeight / iWebview.getScale());
            case "setUserAgent":
                String str7 = strArr[0];
                String str8 = strArr[1];
                iAppObtainApp.setConfigProperty(IApp.ConfigProperty.CONFIG_USER_AGENT, str7);
                iAppObtainApp.setConfigProperty(IApp.ConfigProperty.CONFIG_funSetUA, AbsoluteConst.TRUE);
                iAppObtainApp.setConfigProperty(IApp.ConfigProperty.CONFIG_H5PLUS, str8);
                iWebview.setWebviewProperty(IWebview.USER_AGENT, str7);
                break;
            case "setLogs":
                Logger.setOpen(PdrUtil.parseBoolean(String.valueOf(strArr[0]), false, false));
                break;
            case "setStatusBarStyle":
                String str9 = strArr[0];
                iAppObtainApp.setConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_MODE, str9);
                iAppObtainApp.obtainStatusBarMgr().setStatusBarMode(iAppObtainApp.getActivity(), str9);
                break;
        }
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.a = absMgr;
    }

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    class c implements Runnable {
        final /* synthetic */ Context a;
        final /* synthetic */ String b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ IWebview f705c;
        final /* synthetic */ String d;

        c(Context context, String str, IWebview iWebview, String str2) {
            this.a = context;
            this.b = str;
            this.f705c = iWebview;
            this.d = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str;
            if (!ShortCutUtil.SHORT_CUT_EXISTING.equals(ShortCutUtil.requestShortCutForCommit(this.a, this.b))) {
                str = AbsoluteConst.FALSE;
            } else {
                str = AbsoluteConst.TRUE;
            }
            try {
                JSUtil.execCallback(this.f705c, this.d, new JSONObject(StringUtil.format(DOMException.JSON_SHORTCUT_SUCCESS_INFO, str)), JSUtil.OK, false);
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:30:0x00a4 A[Catch: Exception -> 0x00d0, TRY_LEAVE, TryCatch #0 {Exception -> 0x00d0, blocks: (B:28:0x009e, B:30:0x00a4, B:39:0x00c1, B:36:0x00ba, B:33:0x00b3), top: B:45:0x009e, inners: #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00b3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean a(io.dcloud.common.DHInterface.IWebview r16, java.lang.String[] r17, io.dcloud.common.DHInterface.IApp r18, java.lang.String r19) {
        /*
            Method dump skipped, instruction units count: 220
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: io.dcloud.feature.ui.navigator.NavigatorUIFeatureImpl.a(io.dcloud.common.DHInterface.IWebview, java.lang.String[], io.dcloud.common.DHInterface.IApp, java.lang.String):boolean");
    }

    private String b(IApp iApp) {
        Intent intentObtainWebAppIntent = iApp.obtainWebAppIntent();
        return intentObtainWebAppIntent != null ? intentObtainWebAppIntent.getStringExtra(IntentConst.WEBAPP_ACTIVITY_APPICON) : "";
    }

    private void a(Context context, IWebview iWebview, String str, String str2) {
        MessageHandler.postDelayed(new c(context, str2, iWebview, str), Build.VERSION.SDK_INT >= 25 ? ConnectionResult.DRIVE_EXTERNAL_STORAGE_REQUIRED : 500);
    }

    private Bitmap a(IApp iApp) {
        String strB = b(iApp);
        if (strB != null) {
            return BitmapFactory.decodeFile(strB);
        }
        return null;
    }

    private void a(IWebview iWebview, String str, Bitmap bitmap, String str2, String str3, JSONObject jSONObject, boolean z, boolean z2, String str4) {
        String str5;
        Intent intentObtainWebAppIntent;
        IApp iAppObtainApp = iWebview.obtainApp();
        String strObtainAppId = iAppObtainApp.obtainAppId();
        Activity activity = iWebview.getActivity();
        SharedPreferences orCreateBundle = SP.getOrCreateBundle(iWebview.getContext(), "pdr");
        if (PdrUtil.isEmpty(str)) {
            str = iAppObtainApp.obtainAppName();
        }
        boolean z3 = orCreateBundle.getBoolean(strObtainAppId + SP.K_CREATED_SHORTCUT, false);
        if (TextUtils.isEmpty(str2) && (intentObtainWebAppIntent = iWebview.obtainApp().obtainWebAppIntent()) != null) {
            str2 = intentObtainWebAppIntent.getStringExtra(IntentConst.WEBAPP_SHORT_CUT_CLASS_NAME);
        }
        String str6 = str2;
        if (Build.VERSION.SDK_INT >= 25) {
            if (!ShortCutUtil.hasShortcut(activity, str) || z) {
                str5 = str;
                if (ShortCutUtil.createShortcutToDeskTop(activity, strObtainAppId, str5, bitmap, str6, jSONObject, true) && !TextUtils.isEmpty(str3)) {
                    ToastCompat.makeText(activity.getApplicationContext(), (CharSequence) str3, 1).show();
                }
            } else {
                str5 = str;
            }
        } else {
            str5 = str;
            if (ShortcutCreateUtil.isDuplicateLauncher(activity)) {
                if (ShortCutUtil.createShortcutToDeskTop(activity, strObtainAppId, str5, bitmap, str6, jSONObject, true) && !TextUtils.isEmpty(str3) && ShortcutCreateUtil.needToast(activity)) {
                    ToastCompat.makeText(activity.getApplicationContext(), (CharSequence) str3, 1).show();
                }
            } else if (!ShortCutUtil.hasShortcut(activity, str5)) {
                if (z) {
                    if (!TextUtils.isEmpty(str3) && ShortcutCreateUtil.needToast(activity)) {
                        ToastCompat.makeText(activity.getApplicationContext(), (CharSequence) str3, 1).show();
                    }
                    ShortCutUtil.createShortcutToDeskTop(activity, strObtainAppId, str5, bitmap, str6, jSONObject, true);
                } else {
                    if (z3) {
                        return;
                    }
                    if (ShortCutUtil.createShortcutToDeskTop(activity, strObtainAppId, str5, bitmap, str6, jSONObject, true) && !TextUtils.isEmpty(str3) && ShortcutCreateUtil.needToast(activity)) {
                        ToastCompat.makeText(activity.getApplicationContext(), (CharSequence) str3, 1).show();
                    }
                }
            }
        }
        a(iWebview.getContext(), iWebview, str4, str5);
    }
}
