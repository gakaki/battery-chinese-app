package io.dcloud.feature.pdr;

import android.app.Activity;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationChannelGroup;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.alibaba.fastjson.JSON;
import com.amap.api.maps.AMap;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import com.facebook.common.util.UriUtil;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.PandoraEntry;
import io.dcloud.PdrR;
import io.dcloud.WebviewActivity;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.DHInterface.message.ActionBus;
import io.dcloud.common.DHInterface.message.action.BadgeSyncAction;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.constant.StringConst;
import io.dcloud.common.p033ui.Info.AndroidPrivacyResponse;
import io.dcloud.common.p033ui.PrivacyManager;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.CustomPath;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.LoadAppUtils;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.TelephonyUtil;
import java.io.File;
import java.io.FileOutputStream;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class RuntimeFeatureImpl implements IFeature, MessageHandler.IMessages {

    /* JADX INFO: renamed from: a */
    final String f5867a = PandoraEntry.class.getName();

    /* JADX INFO: renamed from: b */
    AbsMgr f5868b = null;

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.RuntimeFeatureImpl$a */
    class C2254a extends Thread {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String[] f5869a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5870b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f5871c;

        C2254a(String[] strArr, String str, IWebview iWebview) {
            this.f5869a = strArr;
            this.f5870b = str;
            this.f5871c = iWebview;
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
        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            String[] strArr = this.f5869a;
            String str = strArr[1];
            Object[] objArr = (Object[]) RuntimeFeatureImpl.this.f5868b.processEvent(IMgr.MgrType.AppMgr, 4, new Object[]{this.f5870b, !PdrUtil.isEmpty(strArr[2]) ? JSONUtil.createJSONObject(this.f5869a[2]) : null, this.f5871c});
            boolean zBooleanValue = Boolean.valueOf(String.valueOf(objArr[0])).booleanValue();
            String strValueOf = String.valueOf(objArr[1]);
            if (zBooleanValue) {
                Deprecated_JSUtil.execCallback(this.f5871c, str, strValueOf, JSUtil.ERROR, true, false);
            } else {
                Deprecated_JSUtil.execCallback(this.f5871c, str, strValueOf, JSUtil.f5263OK, true, false);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.RuntimeFeatureImpl$b */
    class C2255b implements PrivacyManager.InterfaceC1993b {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f5873a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5874b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ Activity f5875c;

        C2255b(IWebview iWebview, String str, Activity activity) {
            this.f5873a = iWebview;
            this.f5874b = str;
            this.f5875c = activity;
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: a */
        public void mo5234a(String str) {
            JSUtil.execCallback(this.f5873a, this.f5874b, new JSONObject(), JSUtil.ERROR, false);
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: b */
        public void mo5235b(AndroidPrivacyResponse androidPrivacyResponse) {
            if (!TextUtils.isEmpty(androidPrivacyResponse.second.message)) {
                PrivacyManager.getInstance().showPrivacyDialog(this.f5875c, new a(), true, true);
                return;
            }
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("code", -1);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            JSUtil.execCallback(this.f5873a, this.f5874b, jSONObject, JSUtil.f5263OK, false);
        }

        /* JADX INFO: renamed from: io.dcloud.feature.pdr.RuntimeFeatureImpl$b$a */
        class a implements PrivacyManager.InterfaceC1993b {
            a() {
            }

            @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
            /* JADX INFO: renamed from: a */
            public void mo5234a(String str) {
                JSONObject jSONObject = new JSONObject();
                C2255b c2255b = C2255b.this;
                JSUtil.execCallback(c2255b.f5873a, c2255b.f5874b, jSONObject, JSUtil.ERROR, false);
            }

            @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
            /* JADX INFO: renamed from: b */
            public void mo5235b(AndroidPrivacyResponse androidPrivacyResponse) {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("code", -1);
                } catch (JSONException e) {
                    e.printStackTrace();
                }
                C2255b c2255b = C2255b.this;
                JSUtil.execCallback(c2255b.f5873a, c2255b.f5874b, jSONObject, JSUtil.f5263OK, false);
            }

            @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
            /* JADX INFO: renamed from: a */
            public void mo5232a() {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("code", 1);
                } catch (JSONException e) {
                    e.printStackTrace();
                }
                C2255b c2255b = C2255b.this;
                JSUtil.execCallback(c2255b.f5873a, c2255b.f5874b, jSONObject, JSUtil.f5263OK, false);
            }

            @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
            /* JADX INFO: renamed from: a */
            public void mo5233a(AndroidPrivacyResponse androidPrivacyResponse) {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("code", 2);
                } catch (JSONException e) {
                    e.printStackTrace();
                }
                C2255b c2255b = C2255b.this;
                JSUtil.execCallback(c2255b.f5873a, c2255b.f5874b, jSONObject, JSUtil.f5263OK, false);
            }
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: a */
        public void mo5232a() {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("code", 1);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            JSUtil.execCallback(this.f5873a, this.f5874b, jSONObject, JSUtil.f5263OK, false);
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: a */
        public void mo5233a(AndroidPrivacyResponse androidPrivacyResponse) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("code", 2);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            JSUtil.execCallback(this.f5873a, this.f5874b, jSONObject, JSUtil.f5263OK, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.RuntimeFeatureImpl$c */
    class C2256c implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f5878a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5879b;

        C2256c(IWebview iWebview, String str) {
            this.f5878a = iWebview;
            this.f5879b = str;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            if (i == 1) {
                return null;
            }
            Deprecated_JSUtil.excCallbackError(this.f5878a, this.f5879b, String.valueOf(obj), true);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.RuntimeFeatureImpl$d */
    class C2257d implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f5881a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5882b;

        C2257d(IWebview iWebview, String str) {
            this.f5881a = iWebview;
            this.f5882b = str;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            if (i == 1) {
                Deprecated_JSUtil.execCallback(this.f5881a, this.f5882b, "{}", JSUtil.f5263OK, true, false);
                return null;
            }
            Deprecated_JSUtil.excCallbackError(this.f5881a, this.f5882b, String.valueOf(obj), true);
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6145a(IWebview iWebview, String str, String str2) throws Throwable {
        String strValueOf = (TextUtils.isEmpty(str) || str.equals(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT)) ? "" : String.valueOf(Math.max(0, Integer.valueOf(str).intValue()));
        try {
            String str3 = Build.MANUFACTURER;
            if (str3.equalsIgnoreCase("Xiaomi")) {
                m6148b(iWebview, strValueOf, str2);
                return;
            }
            if (str3.equalsIgnoreCase("samsung")) {
                m6150c(iWebview, strValueOf);
                return;
            }
            Locale locale = Locale.ENGLISH;
            if (str3.toLowerCase(locale).contains("sony")) {
                m6151d(iWebview, strValueOf);
                return;
            }
            if (str3.toLowerCase(locale).contains("huawei")) {
                m6152e(iWebview, strValueOf);
                return;
            }
            if (str3.toLowerCase(locale).contains("vivo")) {
                m6154g(iWebview, strValueOf);
            } else if (str3.toLowerCase(locale).contains("oppo")) {
                m6153f(iWebview, strValueOf);
            } else if (str3.toLowerCase(locale).contains("honor")) {
                m6147b(iWebview, strValueOf);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    private void m6148b(IWebview iWebview, String str, String str2) throws Throwable {
        JSONObject jSONObject;
        Notification.Builder builder;
        try {
            jSONObject = new JSONObject(str2);
        } catch (JSONException unused) {
            jSONObject = new JSONObject();
        }
        NotificationManager notificationManager = (NotificationManager) iWebview.getContext().getSystemService("notification");
        boolean z = false;
        Notification notificationBuild = null;
        try {
            try {
                if (Build.VERSION.SDK_INT >= 26) {
                    m6143a(iWebview.getContext());
                    builder = new Notification.Builder(iWebview.getContext(), "LOCAL_BADGE_NUM");
                } else {
                    builder = new Notification.Builder(iWebview.getContext());
                }
                builder.setContentText(PdrUtil.isEmpty(jSONObject.optString(UriUtil.LOCAL_CONTENT_SCHEME)) ? StringUtil.format(iWebview.getContext().getString(C1853R.string.dcloud_common_msg_unread_prompt), str) : jSONObject.optString(UriUtil.LOCAL_CONTENT_SCHEME));
                builder.setAutoCancel(true);
                int i = PdrR.getInt(iWebview.getContext(), "drawable", "push");
                if (i <= 0) {
                    builder.setSmallIcon(iWebview.getContext().getApplicationInfo().icon);
                } else {
                    builder.setSmallIcon(i);
                }
                builder.setDefaults(4);
                String packageName = iWebview.getActivity().getPackageName();
                PackageManager packageManager = iWebview.getActivity().getPackageManager();
                Intent launchIntentForPackage = packageManager.getLaunchIntentForPackage(packageName);
                builder.setContentTitle(PdrUtil.isEmpty(jSONObject.optString("title")) ? AndroidResources.mApplicationInfo.applicationInfo.loadLabel(packageManager) : jSONObject.optString("title"));
                builder.setContentIntent(PendingIntent.getActivity(iWebview.getActivity(), 10019, launchIntentForPackage, 1073741824));
                builder.setAutoCancel(true);
                notificationBuild = builder.build();
                notificationBuild.flags = 16;
                Object obj = notificationBuild.getClass().getDeclaredField("extraNotification").get(notificationBuild);
                obj.getClass().getDeclaredMethod("setMessageCount", Integer.TYPE).invoke(obj, Integer.valueOf(Integer.parseInt(str)));
                notificationManager.notify(101010, notificationBuild);
            } catch (Exception e) {
                e.printStackTrace();
                try {
                    Intent intent = new Intent("android.intent.action.APPLICATION_MESSAGE_UPDATE");
                    intent.putExtra("android.intent.extra.update_application_component_name", this.f5867a);
                    intent.putExtra("android.intent.extra.update_application_message_text", str);
                    iWebview.getContext().sendBroadcast(intent);
                } catch (Throwable th) {
                    th = th;
                    if (notificationBuild != null) {
                        notificationManager.notify(101010, notificationBuild);
                    }
                    throw th;
                }
            }
        } catch (Throwable th2) {
            th = th2;
            z = true;
            if (notificationBuild != null && z) {
                notificationManager.notify(101010, notificationBuild);
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: c */
    private void m6150c(IWebview iWebview, String str) {
        Intent intent = new Intent("android.intent.action.BADGE_COUNT_UPDATE");
        intent.putExtra("badge_count", Integer.parseInt(str));
        intent.putExtra("badge_count_package_name", iWebview.getContext().getPackageName());
        intent.putExtra("badge_count_class_name", this.f5867a);
        iWebview.getContext().sendBroadcast(intent);
    }

    /* JADX INFO: renamed from: d */
    private void m6151d(IWebview iWebview, String str) {
        if (iWebview.getContext().getPackageManager().resolveContentProvider("com.sonymobile.home.resourceprovider", 0) == null) {
            Intent intent = new Intent("android.intent.action.BADGE_COUNT_UPDATE");
            intent.putExtra("badge_count", str);
            intent.putExtra("badge_count_package_name", iWebview.getContext().getPackageName());
            intent.putExtra("badge_count_class_name", this.f5867a);
            iWebview.getActivity().sendBroadcast(intent);
            return;
        }
        boolean z = Integer.parseInt(str) != 0;
        Intent intent2 = new Intent();
        intent2.setAction("com.sonyericsson.home.action.UPDATE_BADGE");
        intent2.putExtra("com.sonyericsson.home.intent.extra.badge.SHOW_MESSAGE", z);
        intent2.putExtra("com.sonyericsson.home.intent.extra.badge.ACTIVITY_NAME", this.f5867a);
        intent2.putExtra("com.sonyericsson.home.intent.extra.badge.MESSAGE", str);
        intent2.putExtra("com.sonyericsson.home.intent.extra.badge.PACKAGE_NAME", iWebview.getContext().getPackageName());
        iWebview.getContext().sendBroadcast(intent2);
    }

    /* JADX INFO: renamed from: e */
    private void m6152e(IWebview iWebview, String str) {
        int i = !str.equals("") ? Integer.parseInt(str) : 0;
        int i2 = i >= 0 ? i : 0;
        Bundle bundle = new Bundle();
        bundle.putString("package", iWebview.getContext().getPackageName());
        bundle.putString("class", iWebview.getContext().getPackageManager().getLaunchIntentForPackage(iWebview.getContext().getPackageName()).getComponent().getClassName());
        bundle.putInt("badgenumber", i2);
        iWebview.getContext().getContentResolver().call(Uri.parse("content://com.huawei.android.launcher.settings/badge/"), "change_badge", (String) null, bundle);
        ActionBus.getInstance().sendToBus(BadgeSyncAction.obtain(BadgeSyncAction.ENUM_ACTION_TYPE.SYNC_NUM).setSyncNum(i2));
    }

    /* JADX INFO: renamed from: f */
    private void m6153f(IWebview iWebview, String str) {
        int i = Integer.parseInt(str);
        if (i == 0) {
            i = -1;
        }
        Bundle bundle = new Bundle();
        bundle.putInt("app_badge_count", i);
        iWebview.getContext().getContentResolver().call(Uri.parse("content://com.android.badge/badge"), "setAppBadgeCount", (String) null, bundle);
    }

    /* JADX INFO: renamed from: g */
    private void m6154g(IWebview iWebview, String str) {
        try {
            Intent intent = new Intent("launcher.action.CHANGE_APPLICATION_NOTIFICATION_NUM");
            intent.putExtra("packageName", iWebview.getContext().getPackageName());
            intent.putExtra("className", iWebview.getContext().getPackageManager().getLaunchIntentForPackage(iWebview.getContext().getPackageName()).getComponent().getClassName());
            intent.putExtra("notificationNum", Integer.parseInt(str));
            iWebview.getContext().sendBroadcast(intent);
        } catch (Exception unused) {
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:4:0x0018  */
    @Override // io.dcloud.common.DHInterface.IFeature
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String execute(IWebview iWebview, String str, String[] strArr) {
        boolean z;
        String strSubstring;
        String str2;
        String str3;
        str.hashCode();
        str.hashCode();
        z = false;
        switch (str) {
            case "getDCloudId":
                String bundleData = C1955SP.getBundleData(iWebview.getContext(), "pdr", C1955SP.STARTUP_DEVICE_ID);
                return !PdrUtil.isEmpty(bundleData) ? Deprecated_JSUtil.wrapJsVar(bundleData, true) : Deprecated_JSUtil.wrapJsVar(TelephonyUtil.getIMEI(iWebview.getContext(), true, true), true);
            case "isApplicationExist":
                String str4 = strArr[0];
                if (TextUtils.isEmpty(str4)) {
                    return AbsoluteConst.FALSE;
                }
                try {
                    JSONObject jSONObject = new JSONObject(str4);
                    if (!jSONObject.has("pname")) {
                        return AbsoluteConst.FALSE;
                    }
                    String string = jSONObject.getString("pname");
                    if (TextUtils.isEmpty(string)) {
                        return AbsoluteConst.FALSE;
                    }
                    if (LoadAppUtils.isAppLoad(iWebview.getContext(), string)) {
                        return AbsoluteConst.TRUE;
                    }
                } catch (JSONException e) {
                    e.printStackTrace();
                }
                return AbsoluteConst.FALSE;
            case "isCustomLaunchPath":
                if (iWebview.obtainFrameView().obtainApp().checkIsCustomPath()) {
                    return AbsoluteConst.TRUE;
                }
                return AbsoluteConst.FALSE;
            case "processDirectPage":
                String directPage = iWebview.obtainApp().getDirectPage();
                iWebview.obtainApp().setDirectPage(null);
                if (TextUtils.isEmpty(directPage)) {
                    directPage = "";
                }
                return JSUtil.wrapJsVar(directPage);
            case "isStreamValid":
                if (BaseInfo.existsStreamEnv() && BaseInfo.existsLibso()) {
                    return AbsoluteConst.TRUE;
                }
                return AbsoluteConst.FALSE;
            case "isAgreePrivacy":
                String bundleData2 = C1955SP.getBundleData(iWebview.getContext(), "pdr", "scok");
                String metaValue = AndroidResources.getMetaValue("DCLOUD_PRIVACY_PROMPT");
                if (PdrUtil.isEmpty(metaValue) ? PdrUtil.isEmpty(bundleData2) || bundleData2.equals("1") : !metaValue.equalsIgnoreCase("template") ? !metaValue.equalsIgnoreCase(AMap.CUSTOM) ? PdrUtil.isEmpty(bundleData2) || bundleData2.equals("1") : !PdrUtil.isEmpty(bundleData2) && bundleData2.equals("1") : !PdrUtil.isEmpty(bundleData2) && bundleData2.equals("1")) {
                    z = true;
                }
                return JSUtil.wrapJsVar(z);
            case "downloadBlob":
                try {
                    strSubstring = strArr[0];
                    try {
                        str2 = strArr[2];
                    } catch (Exception unused) {
                        str2 = null;
                    }
                    try {
                        str3 = strArr[1];
                    } catch (Exception unused2) {
                        str3 = null;
                    }
                    break;
                } catch (Exception unused3) {
                    strSubstring = null;
                    str2 = null;
                }
                if (PdrUtil.isEmpty(strSubstring)) {
                    Deprecated_JSUtil.execCallback(iWebview, str2, DOMException.toJSON(-1, "blob error"), JSUtil.ERROR, true, false);
                } else {
                    try {
                        strSubstring = strSubstring.substring(strSubstring.indexOf(",") + 1);
                        break;
                    } catch (Exception unused4) {
                    }
                    String str5 = DeviceInfo.sDeviceRootDir + "/Download/";
                    StringBuilder sb = new StringBuilder();
                    sb.append(str5);
                    boolean zIsEmpty = PdrUtil.isEmpty(str3);
                    Object objValueOf = str3;
                    if (zIsEmpty) {
                        objValueOf = Long.valueOf(System.currentTimeMillis());
                    }
                    sb.append(objValueOf);
                    File file = new File(sb.toString());
                    byte[] bArrDecode = Base64.decode(strSubstring, 0);
                    try {
                        FileOutputStream fileOutputStream = new FileOutputStream(file, false);
                        fileOutputStream.write(bArrDecode);
                        fileOutputStream.flush();
                        Deprecated_JSUtil.execCallback(iWebview, str2, "{'code':0,'message':'" + file.getPath() + "'}", JSUtil.ERROR, true, false);
                    } catch (Exception e2) {
                        JSONObject jSONObject2 = new JSONObject();
                        try {
                            jSONObject2.put("code", -1);
                            jSONObject2.put("message", e2.toString());
                            break;
                        } catch (JSONException unused5) {
                        }
                        JSUtil.execCallback(iWebview, str2, jSONObject2, JSUtil.ERROR, false);
                        return null;
                    }
                }
                return null;
            case "disagreePrivacy":
                C1955SP.setBundleData(iWebview.getContext(), "pdr", "scok", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                return null;
            case "agreePrivacy":
                C1955SP.setBundleData(iWebview.getContext(), "pdr", "scok", "1");
                return null;
            default:
                MessageHandler.sendMessage(this, new Object[]{iWebview, str, strArr});
                return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f5868b = absMgr;
    }

    /* JADX INFO: renamed from: a */
    private void m6144a(IWebview iWebview, String str) {
        try {
            if (TextUtils.isEmpty(str)) {
                return;
            }
            Intent intent = new Intent();
            intent.setClass(iWebview.getActivity(), WebviewActivity.class);
            intent.putExtra("url", str);
            intent.setData(Uri.parse(str));
            intent.setAction("android.intent.action.VIEW");
            intent.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
            iWebview.getContext().startActivity(intent);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6146a(String str, IApp iApp) {
        if (TextUtils.isEmpty(str) || !BaseInfo.ISAMU) {
            return;
        }
        int length = str.length();
        String str2 = StringConst.POINT_APP_EN;
        if ((length - str.indexOf(str2)) - str2.length() == 0 || (length - str.indexOf(".wgt")) - 4 == 0 || (length - str.indexOf(".wgtu")) - 5 == 0) {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("type", "install");
                jSONObject.put("file", str);
                jSONObject.put("appid", iApp.obtainOriginalAppId());
                jSONObject.put("version", iApp.obtainAppVersionName());
                Log.i(AbsoluteConst.HBUILDER_TAG, jSONObject.toString());
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6143a(Context context) {
        if (Build.VERSION.SDK_INT < 26 || !Build.MANUFACTURER.equalsIgnoreCase("Xiaomi")) {
            return;
        }
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        notificationManager.createNotificationChannelGroup(new NotificationChannelGroup("LOCAL_BADGE_SETTING", "badge"));
        NotificationChannel notificationChannel = new NotificationChannel("LOCAL_BADGE_NUM", context.getString(C1853R.string.dcloud_nf_desktop_icon_corner), 3);
        notificationChannel.enableLights(true);
        notificationChannel.setShowBadge(true);
        notificationManager.createNotificationChannel(notificationChannel);
    }

    /* JADX INFO: renamed from: b */
    private void m6147b(IWebview iWebview, String str) {
        int i = !str.equals("") ? Integer.parseInt(str) : 0;
        int i2 = i >= 0 ? i : 0;
        Bundle bundle = new Bundle();
        bundle.putString("package", iWebview.getContext().getPackageName());
        bundle.putString("class", iWebview.getContext().getPackageManager().getLaunchIntentForPackage(iWebview.getContext().getPackageName()).getComponent().getClassName());
        bundle.putInt("badgenumber", i2);
        iWebview.getContext().getContentResolver().call(Uri.parse("content://com.hihonor.android.launcher.settings/badge/"), "change_badge", (String) null, bundle);
        ActionBus.getInstance().sendToBus(BadgeSyncAction.obtain(BadgeSyncAction.ENUM_ACTION_TYPE.SYNC_NUM).setSyncNum(i2));
    }

    /* JADX INFO: renamed from: b */
    private void m6149b(String str, IApp iApp) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("type", "openurl");
            jSONObject.put("url", str);
            jSONObject.put("appid", iApp.obtainOriginalAppId());
            jSONObject.put("version", iApp.obtainAppVersionName());
            Log.i(AbsoluteConst.HBUILDER_TAG, jSONObject.toString());
        } catch (JSONException e) {
            e.printStackTrace();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:117:0x0259  */
    /* JADX WARN: Removed duplicated region for block: B:4:0x0030  */
    @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void execute(Object obj) throws Throwable {
        int i;
        IWebview iWebview;
        String[] strArr;
        IApp iAppObtainApp;
        String strOptString;
        String str;
        String strOptString2;
        JSONObject jSONObject;
        Object[] objArr = (Object[]) obj;
        i = 0;
        iWebview = (IWebview) objArr[0];
        String strValueOf = String.valueOf(objArr[1]);
        strArr = (String[]) objArr[2];
        iAppObtainApp = iWebview.obtainFrameView().obtainApp();
        strValueOf.hashCode();
        switch (strValueOf) {
            case "openURL":
                try {
                    String str2 = strArr[0];
                    if (PdrUtil.isDeviceRootDir(str2) || PdrUtil.isNetPath(str2) || str2.startsWith(DeviceInfo.FILE_PROTOCOL) || iAppObtainApp.checkSchemeWhite(str2)) {
                        m6149b(strArr[0], iAppObtainApp);
                        PlatformUtil.openURL(iWebview.getActivity(), strArr[0], String.valueOf(PdrUtil.getObject(strArr, 2)));
                    }
                    break;
                } catch (Exception e) {
                    e.printStackTrace();
                    Deprecated_JSUtil.excCallbackError(iWebview, strArr[1], e.getMessage());
                }
                break;
            case "openWeb":
                m6144a(iWebview, strArr[0]);
                break;
            case "launchApplication":
                try {
                    JSONObject jSONObject2 = new JSONObject(strArr[0]);
                    JSONArray jSONArrayNames = jSONObject2.names();
                    HashMap map = new HashMap();
                    String string = null;
                    String string2 = null;
                    boolean z = true;
                    while (i < jSONArrayNames.length()) {
                        String string3 = jSONArrayNames.getString(i);
                        if (string3.equals("pname")) {
                            string2 = jSONObject2.getString(string3);
                        } else if (string3.equals("action")) {
                            string = jSONObject2.getString(string3);
                        } else if (string3.equals("extra")) {
                            JSONObject jSONObject3 = jSONObject2.getJSONObject(string3);
                            Iterator<String> itKeys = jSONObject3.keys();
                            while (itKeys.hasNext()) {
                                String next = itKeys.next();
                                map.put(next, jSONObject3.get(next));
                            }
                        } else if (string3.equals("newTask")) {
                            z = jSONObject2.getBoolean("newTask");
                        }
                        i++;
                    }
                    PlatformUtil.launchApplication(iWebview.getActivity(), string2, string, map, z);
                    break;
                } catch (Exception e2) {
                    e2.printStackTrace();
                    Deprecated_JSUtil.execCallback(iWebview, strArr[1], DOMException.toJSON(-99, e2.getMessage()), JSUtil.f5263OK, true, false);
                    return;
                }
                break;
            case "openDocument":
                String strCheckPrivateDirAndCopy2Temp = iAppObtainApp.checkPrivateDirAndCopy2Temp(strArr[0]);
                String str3 = strArr[2];
                try {
                    JSONObject jSONObject4 = new JSONObject(strArr[1]);
                    strOptString = jSONObject4.optString("pname");
                    try {
                        String lowerCase = jSONObject4.optString("fileType").toLowerCase(Locale.ENGLISH);
                        switch (lowerCase.hashCode()) {
                            case 99640:
                                if (!lowerCase.equals(CustomPath.CUSTOM_PATH_DOC)) {
                                    i = -1;
                                }
                                break;
                            case 110834:
                                if (lowerCase.equals("pdf")) {
                                    i = 6;
                                    break;
                                }
                                break;
                            case 111220:
                                if (lowerCase.equals("ppt")) {
                                    i = 4;
                                    break;
                                }
                                break;
                            case 118783:
                                if (lowerCase.equals("xls")) {
                                    i = 2;
                                    break;
                                }
                                break;
                            case 3088960:
                                if (lowerCase.equals("docx")) {
                                    i = 1;
                                    break;
                                }
                                break;
                            case 3447940:
                                if (lowerCase.equals("pptx")) {
                                    i = 5;
                                    break;
                                }
                                break;
                            case 3682393:
                                if (lowerCase.equals("xlsx")) {
                                    i = 3;
                                    break;
                                }
                                break;
                            default:
                                i = -1;
                                break;
                        }
                    } catch (Exception unused) {
                    }
                } catch (Exception unused2) {
                    strOptString = null;
                }
                switch (i) {
                    case 0:
                        str = "application/msword";
                        break;
                    case 1:
                        str = "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
                        break;
                    case 2:
                        str = "application/vnd.ms-excel";
                        break;
                    case 3:
                        str = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                        break;
                    case 4:
                        str = "application/vnd.ms-powerpoint";
                        break;
                    case 5:
                        str = "application/vnd.openxmlformats-officedocument.presentationml.presentation";
                        break;
                    case 6:
                        str = "application/pdf";
                        break;
                    default:
                        str = null;
                        break;
                }
                String strConvert2AbsFullPath = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strCheckPrivateDirAndCopy2Temp);
                if (new File(strConvert2AbsFullPath).isFile()) {
                    PlatformUtil.openFileBySystem(iAppObtainApp.getActivity(), strConvert2AbsFullPath, strOptString, str, new C2257d(iWebview, str3));
                    break;
                } else {
                    Deprecated_JSUtil.execCallback(iWebview, str3, DOMException.toJSON(-4, DOMException.MSG_FILE_NOT_EXIST), JSUtil.ERROR, true, false);
                    break;
                }
                break;
            case "openFile":
                String strCheckPrivateDirAndCopy2Temp2 = iAppObtainApp.checkPrivateDirAndCopy2Temp(strArr[0]);
                String str4 = strArr[2];
                try {
                    strOptString2 = new JSONObject(strArr[1]).optString("pname");
                    break;
                } catch (Exception e3) {
                    e3.printStackTrace();
                    strOptString2 = null;
                }
                String strConvert2AbsFullPath2 = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strCheckPrivateDirAndCopy2Temp2);
                if (new File(strConvert2AbsFullPath2).isFile()) {
                    PlatformUtil.openFileBySystem(iAppObtainApp.getActivity(), strConvert2AbsFullPath2, strOptString2, null, new C2256c(iWebview, str4));
                    break;
                } else {
                    Deprecated_JSUtil.execCallback(iWebview, str4, DOMException.toJSON(-4, DOMException.MSG_FILE_NOT_EXIST), JSUtil.ERROR, true, false);
                    break;
                }
                break;
            case "quit":
                this.f5868b.processEvent(IMgr.MgrType.WindowMgr, 20, iAppObtainApp);
                break;
            case "setBadgeNumber":
                m6145a(iWebview, strArr[0], (strArr.length <= 1 || PdrUtil.isEmpty(strArr[1])) ? "{}" : strArr[1]);
                break;
            case "getProperty":
                String strObtainAppId = strArr[0];
                if (PdrUtil.isEmpty(strObtainAppId)) {
                    strObtainAppId = iWebview.obtainFrameView().obtainApp().obtainAppId();
                }
                String str5 = strArr[1];
                String strValueOf2 = String.valueOf(this.f5868b.processEvent(IMgr.MgrType.AppMgr, 5, strObtainAppId));
                if (!PdrUtil.isEmpty(strValueOf2)) {
                    Deprecated_JSUtil.excCallbackSuccess(iWebview, str5, strValueOf2, true);
                    break;
                } else {
                    Deprecated_JSUtil.excCallbackError(iWebview, str5, null);
                    break;
                }
                break;
            case "restart":
                String strObtainAppId2 = iAppObtainApp.obtainAppId();
                iAppObtainApp.clearRuntimeArgs();
                this.f5868b.processEvent(IMgr.MgrType.AppMgr, 3, strObtainAppId2);
                break;
            case "showPrivacyDialog":
                String str6 = strArr[0];
                try {
                    jSONObject = new JSONObject(strArr[1]);
                    break;
                } catch (JSONException e4) {
                    e4.printStackTrace();
                    jSONObject = null;
                }
                PrivacyManager.getInstance().resetPrivacyLocalConfig(iWebview.getContext());
                if (jSONObject == null || jSONObject.optJSONObject(BindingXConstants.KEY_CONFIG) == null) {
                    PrivacyManager.getInstance().reInit(iWebview.getContext(), null);
                } else {
                    PrivacyManager.getInstance().reInit(iWebview.getContext(), JSON.parseObject(jSONObject.toString()));
                }
                Activity activity = (Activity) iWebview.getContext();
                PrivacyManager.getInstance().showPrivacyDialog(activity, new C2255b(iWebview, str6, activity), false, true);
                break;
            case "install":
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Runtime-install");
                String strConvert2AbsFullPath3 = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strArr[0]);
                m6146a(strConvert2AbsFullPath3, iAppObtainApp);
                new C2254a(strArr, strConvert2AbsFullPath3, iWebview).start();
                break;
        }
    }
}
