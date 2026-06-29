package io.dcloud.p036e.p037b;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Build;
import android.os.Process;
import android.text.TextUtils;
import android.util.Log;
import android.widget.CheckBox;
import com.dcloud.android.widget.dialog.DCloudAlertDialog;
import io.dcloud.PdrR;
import io.dcloud.WebAppActivity;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.ICore;
import io.dcloud.common.DHInterface.IDCloudWebviewClientListener;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.DHInterface.IWebviewStateListener;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.p029ui.webview.WebResUtil;
import io.dcloud.common.adapter.p029ui.webview.WebViewFactory;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.constant.DataInterface;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.constant.StringConst;
import io.dcloud.common.p033ui.PrivacyManager;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.CheckSignatureUtil;
import io.dcloud.common.util.DataUtil;
import io.dcloud.common.util.DialogUtil;
import io.dcloud.common.util.ErrorDialogUtil;
import io.dcloud.common.util.IOUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.ThreadPool;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.p036e.p038c.C2068g;
import io.dcloud.p036e.p038c.p039h.C2069a;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.e.b.a */
/* JADX INFO: loaded from: classes2.dex */
public final class C2055a extends AbsMgr implements IMgr.AppEvent {

    /* JADX INFO: renamed from: a */
    private static String f5276a;

    /* JADX INFO: renamed from: b */
    C2058d f5277b;

    /* JADX INFO: renamed from: c */
    ArrayList<String> f5278c;

    /* JADX INFO: renamed from: d */
    ArrayList<C2059e> f5279d;

    /* JADX INFO: renamed from: e */
    C2057c f5280e;

    /* JADX INFO: renamed from: f */
    Class[] f5281f;

    /* JADX INFO: renamed from: g */
    private AlertDialog f5282g;

    /* JADX INFO: renamed from: h */
    JSONObject f5283h;

    /* JADX INFO: renamed from: i */
    private AlertDialog f5284i;

    /* JADX INFO: renamed from: j */
    private AlertDialog f5285j;

    /* JADX INFO: renamed from: io.dcloud.e.b.a$a */
    class a implements ICallBack {
        a() {
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            String unused = C2055a.f5276a = String.valueOf(obj);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.a$b */
    class b implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Context f5287a;

        b(Context context) {
            this.f5287a = context;
        }

        /* JADX WARN: Removed duplicated region for block: B:9:0x0013  */
        @Override // java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void run() {
            String str;
            if (BaseInfo.SyncDebug) {
                str = (PlatformUtil.getResInputStream("uni-jsframework-dev.js") == null || SDK.isUniMPSDK()) ? "uni-jsframework.js" : "uni-jsframework-dev.js";
            }
            try {
                BaseInfo.setUniVersionV3(new JSONObject(new BufferedReader(new InputStreamReader(this.f5287a.getAssets().open(str))).readLine().substring(2)).optString("version"), this.f5287a);
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.a$c */
    class c implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Activity f5289a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5290b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ C2059e f5291c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ CheckBox f5292d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ String f5293e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ C2059e f5294f;

        /* JADX INFO: renamed from: g */
        final /* synthetic */ C2059e f5295g;

        /* JADX INFO: renamed from: h */
        final /* synthetic */ boolean f5296h;

        c(Activity activity, String str, C2059e c2059e, CheckBox checkBox, String str2, C2059e c2059e2, C2059e c2059e3, boolean z) {
            this.f5289a = activity;
            this.f5290b = str;
            this.f5291c = c2059e;
            this.f5292d = checkBox;
            this.f5293e = str2;
            this.f5294f = c2059e2;
            this.f5295g = c2059e3;
            this.f5296h = z;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            if (i != -2) {
                if (i != -3 && i == -1) {
                    if (this.f5292d.isChecked()) {
                        C1955SP.setBundleData(this.f5289a, "pdr", AbsoluteConst.TEST_RUN + this.f5290b, "__am=t");
                    }
                    C2055a.this.m5631a(this.f5289a, this.f5290b, this.f5293e, this.f5291c, this.f5294f, this.f5295g, this.f5296h);
                    C2055a.this.f5282g.dismiss();
                    return;
                }
                return;
            }
            C2055a.this.f5282g.dismiss();
            IActivityHandler iActivityHandler = DCloudAdapterUtil.getIActivityHandler(this.f5289a);
            if (iActivityHandler != null) {
                iActivityHandler.closeAppStreamSplash(this.f5290b);
                BaseInfo.setLoadingLaunchePage(false, "closeSplashScreen0");
                if (C2055a.this.f5280e.m5650e() == 0) {
                    this.f5289a.finish();
                    return;
                }
                C2059e c2059e = this.f5291c;
                if (c2059e != null) {
                    c2059e.m5713w();
                }
                Intent intent = new Intent("android.intent.action.MAIN");
                intent.addCategory("android.intent.category.HOME");
                this.f5289a.startActivity(intent);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.a$d */
    class d implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Activity f5298a;

        d(Activity activity) {
            this.f5298a = activity;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(Uri.parse("https://ask.dcloud.net.cn/article/35627"));
            this.f5298a.startActivity(intent);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.a$e */
    class e implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Activity f5300a;

        e(Activity activity) {
            this.f5300a = activity;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(Uri.parse("https://ask.dcloud.net.cn/article/35877"));
            this.f5300a.startActivity(intent);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.a$f */
    class f implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C2059e f5302a;

        f(C2059e c2059e) {
            this.f5302a = c2059e;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            if (AppRuntime.hasPrivacyForNotShown(this.f5302a.getActivity())) {
                return null;
            }
            ((AbsMgr) C2055a.this).mCore.onRestart(this.f5302a.getActivity());
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.a$g */
    class g implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C2059e f5304a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ boolean f5305b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5306c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ ICallBack f5307d;

        g(C2059e c2059e, boolean z, String str, ICallBack iCallBack) {
            this.f5304a = c2059e;
            this.f5305b = z;
            this.f5306c = str;
            this.f5307d = iCallBack;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            if (this.f5304a.m5690a(this.f5305b)) {
                this.f5307d.onCallBack(0, null);
            } else {
                Logger.m5247e(Logger.AppMgr_TAG, "reboot " + this.f5306c + " app failed !!!");
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.a$h */
    class h implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C2059e f5309a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5310b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5311c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ boolean f5312d;

        /* JADX INFO: renamed from: io.dcloud.e.b.a$h$a */
        class a implements ICallBack {
            a() {
            }

            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                h hVar = h.this;
                C2055a.this.m5621a(hVar.f5309a, hVar.f5310b, hVar.f5311c, hVar.f5312d);
                return null;
            }
        }

        h(C2059e c2059e, String str, String str2, boolean z) {
            this.f5309a = c2059e;
            this.f5310b = str;
            this.f5311c = str2;
            this.f5312d = z;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            if (!WebViewFactory.isOther() || WebViewFactory.isOtherInitialised() || WebViewFactory.isIsLoadOtherTimeOut()) {
                C2055a.this.m5621a(this.f5309a, this.f5310b, this.f5311c, this.f5312d);
                return null;
            }
            WebViewFactory.setOtherCallBack(new a());
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.a$i */
    class i implements Runnable {
        i() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                DHFile.deleteFile(StringConst.STREAMAPP_KEY_ROOTPATH + "splash_temp/");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public C2055a(ICore iCore) {
        super(iCore, Logger.AppMgr_TAG, IMgr.MgrType.AppMgr);
        this.f5277b = null;
        this.f5278c = new ArrayList<>(1);
        this.f5279d = new ArrayList<>(1);
        this.f5280e = null;
        this.f5281f = new Class[0];
        this.f5283h = null;
        if (iCore != null) {
            m5618a(iCore.obtainContext());
        }
        m5635c();
        m5632b();
        m5637d();
        m5617a();
        this.f5280e = new C2057c(this);
    }

    /* JADX INFO: renamed from: d */
    private void m5626d(C2059e c2059e) {
        Object objNewInstance = PlatformUtil.newInstance("android.app.ActivityManager$TaskDescription", new Class[]{String.class, Bitmap.class}, new Object[]{c2059e.obtainAppName(), BitmapFactory.decodeResource(getContext().getResources(), getContext().getApplicationInfo().icon)});
        PlatformUtil.invokeMethod(c2059e.getActivity(), "setTaskDescription", new Class[]{objNewInstance.getClass()}, objNewInstance);
    }

    /* JADX INFO: renamed from: c */
    C2059e m5634c(String str) {
        return m5627a((Activity) null, str);
    }

    /* JADX INFO: renamed from: e */
    void m5638e(C2059e c2059e) {
        this.f5280e.m5647b(c2059e.f5480o);
        m5633b(c2059e);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:174:0x043f  */
    @Override // io.dcloud.common.DHInterface.IMgr
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object processEvent(IMgr.MgrType mgrType, int i2, Object obj) {
        C2059e c2059eM5634c;
        Object objValueOf;
        Object objValueOf2;
        String strSubstring;
        WebAppActivity webAppActivity;
        byte bValueOf;
        Intent intentObtainWebAppIntent;
        String str;
        try {
        } catch (Throwable th) {
            th = th;
            c2059eM5634c = null;
        }
        if (checkMgrId(mgrType)) {
            boolean z = true;
            switch (i2) {
                case 0:
                    Object[] objArr = (Object[]) obj;
                    Activity activity = (Activity) objArr[0];
                    String strValueOf = String.valueOf(objArr[1]);
                    String strValueOf2 = String.valueOf(objArr[2]);
                    Log.i("ylyl", " AppMGr START_APP " + strValueOf);
                    Logger.m5247e("appMgr", "START_APP" + strValueOf);
                    C2059e c2059eM5627a = m5627a(activity, strValueOf);
                    boolean zIsEmpty = TextUtils.isEmpty(c2059eM5627a.f5431r0);
                    C2059e c2059eM5646b = this.f5280e.m5646b();
                    C2059e c2059eM5641a = this.f5280e.m5641a(activity, c2059eM5627a);
                    if (c2059eM5641a == null || c2059eM5641a != c2059eM5627a || c2059eM5627a.f5442v) {
                        if (c2059eM5627a.m5707q()) {
                            boolean z2 = c2059eM5641a == null;
                            String bundleData = C1955SP.getBundleData(activity, "pdr", AbsoluteConst.TEST_RUN + strValueOf);
                            if (!TextUtils.isEmpty(bundleData)) {
                                if (bundleData.equals("popped")) {
                                    C1955SP.removeBundleData(activity, "pdr", AbsoluteConst.TEST_RUN + strValueOf);
                                }
                                z2 = false;
                            }
                            boolean booleanExtra = !c2059eM5627a.f5442v ? activity.getIntent().getBooleanExtra(IntentConst.IS_START_FIRST_WEB, false) : false;
                            if (c2059eM5627a.m5704n() || !z2 || booleanExtra || c2059eM5627a.f5439u != 1) {
                                m5631a(activity, strValueOf, strValueOf2, c2059eM5646b, c2059eM5627a, c2059eM5641a, zIsEmpty);
                            } else {
                                AlertDialog alertDialog = this.f5282g;
                                if (alertDialog != null && alertDialog.isShowing()) {
                                    this.f5282g.dismiss();
                                }
                                DCloudAlertDialog dCloudAlertDialogInitDialogTheme = DialogUtil.initDialogTheme(activity, true);
                                this.f5282g = dCloudAlertDialogInitDialogTheme;
                                dCloudAlertDialogInitDialogTheme.setCanceledOnTouchOutside(false);
                                String string = activity.getString(C1853R.string.dcloud_common_app_test_tips);
                                CheckBox checkBox = new CheckBox(activity);
                                checkBox.setText(C1853R.string.dcloud_common_app_trust_tips);
                                checkBox.setTextColor(-65536);
                                this.f5282g.setMessage(string);
                                this.f5282g.setView(checkBox, DeviceInfo.getDeivceSuitablePixel(activity, 20), 0, 0, 0);
                                c cVar = new c(activity, strValueOf, c2059eM5646b, checkBox, strValueOf2, c2059eM5627a, c2059eM5641a, zIsEmpty);
                                this.f5282g.setButton(-2, activity.getResources().getString(R.string.cancel), cVar);
                                this.f5282g.setButton(-1, activity.getResources().getString(R.string.ok), cVar);
                                Logger.m5247e("yl", "test show ");
                                this.f5282g.show();
                            }
                        } else {
                            m5631a(activity, strValueOf, strValueOf2, c2059eM5646b, c2059eM5627a, c2059eM5641a, zIsEmpty);
                            if (c2059eM5627a.m5705o()) {
                                AlertDialog alertDialog2 = this.f5284i;
                                if (alertDialog2 != null && alertDialog2.isShowing()) {
                                    this.f5284i.dismiss();
                                }
                                AlertDialog alertDialogCreate = new AlertDialog.Builder(activity, PdrR.FEATURE_LOSS_STYLE).setTitle("HTML5+ Runtime").setIcon(R.drawable.ic_dialog_info).setMessage(StringUtil.format(activity.getString(C1853R.string.dcloud_common_app_tips1), c2059eM5627a.obtainConfigProperty(AbsoluteConst.APP_UNIAPP_VERSION), BaseInfo.uniVersionV3)).setPositiveButton(activity.getString(C1853R.string.dcloud_common_view_details), new d(activity)).setNegativeButton(activity.getString(C1853R.string.dcloud_common_ignore), (DialogInterface.OnClickListener) null).create();
                                this.f5284i = alertDialogCreate;
                                alertDialogCreate.setCanceledOnTouchOutside(false);
                                this.f5284i.show();
                            }
                            if (!PlatformUtil.checkClass("io.dcloud.feature.weex.WeexFeature") && BaseInfo.isUniAppAppid(c2059eM5627a) && BaseInfo.isWeexUniJs(c2059eM5627a)) {
                                AlertDialog alertDialog3 = this.f5285j;
                                if (alertDialog3 != null && alertDialog3.isShowing()) {
                                    this.f5285j.dismiss();
                                }
                                AlertDialog alertDialogCreate2 = new AlertDialog.Builder(activity, PdrR.FEATURE_LOSS_STYLE).setTitle("HTML5+ Runtime").setIcon(R.drawable.ic_dialog_info).setMessage(activity.getString(C1853R.string.dcloud_common_app_tips2)).setPositiveButton(activity.getString(C1853R.string.dcloud_common_view_details), new e(activity)).setNegativeButton(activity.getString(C1853R.string.dcloud_common_ignore), (DialogInterface.OnClickListener) null).create();
                                this.f5285j = alertDialogCreate2;
                                alertDialogCreate2.setCanceledOnTouchOutside(false);
                                this.f5285j.show();
                            }
                        }
                    }
                    return c2059eM5627a;
                case 1:
                    Object[] objArr2 = (Object[]) obj;
                    Object obj2 = objArr2[2];
                    C2059e c2059eM5615a = obj2 instanceof IApp ? (C2059e) obj2 : m5615a(String.valueOf(obj2), false);
                    boolean zM5645a = (BaseInfo.sRuntimeMode == null && c2059eM5615a == null && !C2059e.m5666a((ISysEventListener.SysEventType) objArr2[0])) ? false : this.f5280e.m5645a(c2059eM5615a, (ISysEventListener.SysEventType) objArr2[0], objArr2[1]);
                    if (zM5645a || c2059eM5615a == null || !((ISysEventListener.SysEventType) objArr2[0]).equals(ISysEventListener.SysEventType.onKeyUp)) {
                        z = zM5645a;
                        objValueOf2 = Boolean.valueOf(z);
                        encryptionInputStream = objValueOf2;
                    } else {
                        int iIntValue = ((Integer) ((Object[]) objArr2[1])[0]).intValue();
                        if (iIntValue == 4) {
                            processEvent(IMgr.MgrType.WindowMgr, 20, c2059eM5615a);
                        }
                        objValueOf2 = Boolean.valueOf(z);
                        encryptionInputStream = objValueOf2;
                    }
                    break;
                case 2:
                    String strValueOf3 = String.valueOf(obj);
                    if (!PdrUtil.isDeviceRootDir(strValueOf3)) {
                        C2059e c2059eM5634c2 = m5634c(this.f5280e.m5646b().f5480o);
                        if (!strValueOf3.startsWith(AbsoluteConst.MINI_SERVER_APP_WWW)) {
                            if (strValueOf3.startsWith(AbsoluteConst.MINI_SERVER_APP_DOC)) {
                                objValueOf2 = DHFile.getInputStream(DHFile.createFileHandler(c2059eM5634c2.obtainAppDocPath() + strValueOf3.substring(5)));
                                encryptionInputStream = objValueOf2;
                            }
                        } else if (c2059eM5634c2 != null) {
                            objValueOf2 = c2059eM5634c2.obtainResInStream(strValueOf3);
                            encryptionInputStream = objValueOf2;
                        }
                    } else {
                        int iIndexOf = strValueOf3.indexOf(BaseInfo.sBaseFsAppsPath);
                        if (iIndexOf >= 0) {
                            String strSubstring2 = strValueOf3.substring(iIndexOf + BaseInfo.sBaseFsAppsPath.length());
                            strSubstring = strSubstring2.substring(0, strSubstring2.indexOf("/"));
                        } else {
                            strSubstring = null;
                        }
                        encryptionInputStream = TextUtils.isEmpty(strSubstring) ? null : WebResUtil.getEncryptionInputStream(strValueOf3, m5634c(strSubstring));
                        if (encryptionInputStream == null) {
                            objValueOf2 = DHFile.getInputStream(DHFile.createFileHandler(strValueOf3));
                            encryptionInputStream = objValueOf2;
                        }
                    }
                    break;
                case 3:
                    String strValueOf4 = String.valueOf(obj);
                    C2059e c2059eM5646b2 = "snc:CID".equals(strValueOf4) ? this.f5280e.m5646b() : m5615a(strValueOf4, true);
                    if ((c2059eM5646b2.getActivity() instanceof WebAppActivity) && (webAppActivity = (WebAppActivity) c2059eM5646b2.getActivity()) != null && !webAppActivity.isFinishing() && PrivacyManager.getInstance().isPrivacyVersionChange(webAppActivity.getContext())) {
                        Intent launchIntentForPackage = webAppActivity.getApplication().getPackageManager().getLaunchIntentForPackage(webAppActivity.getApplication().getPackageName());
                        launchIntentForPackage.addFlags(67108864);
                        webAppActivity.getApplication().startActivity(launchIntentForPackage);
                        Process.killProcess(Process.myPid());
                    } else {
                        m5622a(c2059eM5646b2, strValueOf4, false);
                    }
                    break;
                case 4:
                    Object[] objArr3 = (Object[]) obj;
                    String strValueOf5 = String.valueOf(objArr3[0]);
                    JSONObject jSONObject = (JSONObject) objArr3[1];
                    IWebview iWebview = (IWebview) objArr3[2];
                    String string2 = JSONUtil.getString(jSONObject, "appid");
                    if (Boolean.parseBoolean(JSONUtil.getString(jSONObject, AbsoluteConst.INSTALL_OPTIONS_RECOGNISE)) && !TextUtils.isEmpty(strValueOf5)) {
                        Locale locale = Locale.ENGLISH;
                        if (!strValueOf5.toLowerCase(locale).endsWith(".wgtu") && !strValueOf5.toLowerCase(locale).endsWith(".wgt") && !CheckSignatureUtil.check(strValueOf5)) {
                            Object[] objArr4 = new Object[2];
                            objArr4[0] = Boolean.TRUE;
                            objArr4[1] = StringUtil.format(DOMException.JSON_ERROR_INFO, 10, iWebview.getContext().getString(C1853R.string.dcloud_common_app_check_failed));
                            return objArr4;
                        }
                    }
                    if (PdrUtil.isEmpty(string2)) {
                        string2 = iWebview.obtainFrameView().obtainApp().obtainAppId();
                    }
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    Logger.m5244d(Logger.AppMgr_TAG, "install begin _filePath = " + strValueOf5 + ";_mayBeAppid = " + string2);
                    C2059e c2059eM5630a = m5630a(strValueOf5, string2, jSONObject);
                    StringBuilder sb = new StringBuilder("install end useTime=");
                    sb.append(System.currentTimeMillis() - jCurrentTimeMillis);
                    Logger.m5244d(Logger.AppMgr_TAG, sb.toString());
                    objValueOf = new Object[]{Boolean.valueOf(c2059eM5630a.f5433s.f5485a), c2059eM5630a.f5433s.f5486b};
                    return objValueOf;
                case 5:
                    C2059e c2059eM5634c3 = m5634c(String.valueOf(obj));
                    if (c2059eM5634c3 != null) {
                        objValueOf2 = c2059eM5634c3.m5712v();
                        encryptionInputStream = objValueOf2;
                    }
                    break;
                case 6:
                    objValueOf2 = m5634c(String.valueOf(obj));
                    encryptionInputStream = objValueOf2;
                    break;
                case 7:
                    String str2 = (String) obj;
                    if (this.f5277b == null) {
                        this.f5277b = new C2058d(this);
                    }
                    this.f5277b.m5654a(str2);
                    Logger.m5244d(Logger.AppMgr_TAG, "data=" + str2);
                    break;
                case 8:
                    String[] strArr = (String[]) obj;
                    objValueOf2 = m5629a(strArr[0], strArr[1], strArr[2], Byte.parseByte(strArr[3]));
                    encryptionInputStream = objValueOf2;
                    break;
                case 9:
                    Object[] objArr5 = (Object[]) obj;
                    IApp iApp = (IApp) objArr5[0];
                    IWebviewStateListener iWebviewStateListener = (IWebviewStateListener) objArr5[1];
                    if (objArr5.length > 2) {
                        IDCloudWebviewClientListener iDCloudWebviewClientListener = (IDCloudWebviewClientListener) objArr5[2];
                        if (!PdrUtil.isEmpty(iDCloudWebviewClientListener)) {
                            objValueOf2 = ((C2059e) iApp).m5683a(iWebviewStateListener, iDCloudWebviewClientListener);
                        }
                    } else {
                        objValueOf2 = ((C2059e) iApp).m5682a(iWebviewStateListener);
                    }
                    encryptionInputStream = objValueOf2;
                    break;
                case 10:
                    C2059e c2059eM5615a2 = obj instanceof String ? m5615a(String.valueOf(obj), false) : obj instanceof C2059e ? (C2059e) obj : obj instanceof Map ? m5615a((String) ((Map) obj).get("appid"), false) : null;
                    if (c2059eM5615a2 != null) {
                        c2059eM5615a2.m5711u();
                    }
                    break;
                case 11:
                    if (this.f5280e.m5646b() != null) {
                        objValueOf = this.f5280e.m5646b().f5480o;
                        return objValueOf;
                    }
                    break;
                case 12:
                    C2059e c2059eM5615a3 = m5615a((String) obj, false);
                    if (c2059eM5615a3 != null) {
                        byte b2 = c2059eM5615a3.f5439u;
                        if (b2 == 3) {
                            byte b3 = c2059eM5615a3.m5706p() ? c2059eM5615a3.f5439u : (byte) 2;
                            c2059eM5615a3.f5439u = b3;
                            bValueOf = Byte.valueOf(b3);
                        } else {
                            bValueOf = Byte.valueOf(b2);
                        }
                    } else {
                        bValueOf = (byte) 1;
                    }
                    objValueOf = bValueOf;
                    return objValueOf;
                case 13:
                    C2059e c2059e = (C2059e) obj;
                    if (c2059e == null) {
                        return AbsoluteConst.FALSE;
                    }
                    objValueOf = Boolean.valueOf(c2059e.m5708r());
                    return objValueOf;
                case 14:
                    String strValueOf6 = String.valueOf(obj);
                    if (strValueOf6.endsWith("/")) {
                        strValueOf6 = strValueOf6.substring(0, strValueOf6.length() - 1);
                    }
                    String strSubstring3 = strValueOf6.substring(strValueOf6.lastIndexOf("/") + 1);
                    c2059eM5634c = m5625b(strSubstring3) ? m5634c(strSubstring3) : m5624b(strValueOf6, strSubstring3);
                    if (!c2059eM5634c.f5433s.f5485a) {
                        try {
                            m5636c(c2059eM5634c);
                            objValueOf = c2059eM5634c;
                            break;
                        } catch (Throwable th2) {
                            th = th2;
                            Logger.m5254w("AppMgr.processEvent", th);
                            objValueOf = c2059eM5634c;
                        }
                        return objValueOf;
                    }
                    break;
                case 16:
                    Object[] objArr6 = (Object[]) obj;
                    ((C2059e) ((IApp) objArr6[0])).m5687a((String) objArr6[1], 1);
                    break;
                case 19:
                    objValueOf2 = this.f5280e.m5648c();
                    encryptionInputStream = objValueOf2;
                    break;
                case 20:
                case 21:
                    if (obj instanceof String) {
                        str = (String) obj;
                        intentObtainWebAppIntent = null;
                    } else {
                        Object[] objArr7 = (Object[]) obj;
                        intentObtainWebAppIntent = (Intent) objArr7[1];
                        str = (String) objArr7[2];
                    }
                    C2059e c2059eM5642a = this.f5280e.m5642a(str);
                    encryptionInputStream = Boolean.TRUE;
                    if (c2059eM5642a == null) {
                        objValueOf2 = Boolean.FALSE;
                        encryptionInputStream = objValueOf2;
                    } else {
                        C2059e c2059eM5646b3 = this.f5280e.m5646b();
                        if (c2059eM5646b3 != c2059eM5642a) {
                            if (c2059eM5646b3 != null) {
                                c2059eM5646b3.m5713w();
                            }
                            if (intentObtainWebAppIntent != null) {
                                c2059eM5642a.setWebAppIntent(intentObtainWebAppIntent);
                            } else {
                                intentObtainWebAppIntent = c2059eM5642a.obtainWebAppIntent();
                            }
                            if (21 == i2) {
                                intentObtainWebAppIntent.putExtra(IntentConst.IS_WEBAPP_REPLY, true);
                            }
                            c2059eM5642a.getActivity().setIntent(intentObtainWebAppIntent);
                            Logger.m5244d(Logger.AppMgr_TAG, str + " will unactive change to active STREAM_START_APP");
                            if (c2059eM5642a.f5439u == 2) {
                                c2059eM5642a.m5695c();
                            }
                        }
                    }
                    break;
                case 24:
                    objValueOf2 = f5276a;
                    encryptionInputStream = objValueOf2;
                    break;
                case 27:
                    C2059e c2059eM5646b4 = this.f5280e.m5646b();
                    if (c2059eM5646b4 == null) {
                        Logger.m5247e(Logger.AppMgr_TAG, "not app!!!");
                    } else {
                        m5622a(c2059eM5646b4, (String) null, true);
                    }
                    break;
                case 28:
                    objValueOf2 = this.f5280e.m5646b() != null ? this.f5280e.m5646b() : m5615a((String) obj, false);
                    encryptionInputStream = objValueOf2;
                    break;
            }
        } else {
            encryptionInputStream = this.mCore.dispatchEvent(mgrType, i2, obj);
        }
        return encryptionInputStream;
    }

    /* JADX INFO: renamed from: b */
    void m5632b() {
        C2061g c2061g;
        HashMap<String, BaseInfo.BaseAppInfo> map = BaseInfo.mBaseAppInfoSet;
        if (map == null || map.isEmpty()) {
            return;
        }
        Set<String> setKeySet = BaseInfo.mBaseAppInfoSet.keySet();
        int size = setKeySet.size();
        String[] strArr = new String[size];
        setKeySet.toArray(strArr);
        for (int i2 = 0; i2 < size; i2++) {
            String str = strArr[i2];
            BaseInfo.BaseAppInfo baseAppInfo = BaseInfo.mBaseAppInfoSet.get(str);
            if (!BaseInfo.mUnInstalledAppInfoSet.containsKey(str) && !m5625b(str)) {
                C2059e c2059eM5624b = m5624b(BaseInfo.sBaseResAppsPath + str, str);
                if (c2059eM5624b != null && (c2061g = c2059eM5624b.f5433s) != null) {
                    if (c2061g.f5485a) {
                        Logger.m5247e("AppMgr", str + "  app error," + c2059eM5624b.f5433s);
                    } else {
                        c2059eM5624b.f5436t = baseAppInfo;
                        m5636c(c2059eM5624b);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: c */
    void m5636c(C2059e c2059e) {
        this.f5278c.add(c2059e.obtainAppId());
        this.f5279d.add(c2059e);
    }

    @Override // io.dcloud.common.DHInterface.AbsMgr
    public void dispose() {
        ArrayList<C2059e> arrayList = this.f5279d;
        if (arrayList != null) {
            Iterator<C2059e> it = arrayList.iterator();
            while (it.hasNext()) {
                it.next().m5699g();
            }
        }
        this.f5279d.clear();
        this.f5278c.clear();
        C2057c c2057c = this.f5280e;
        if (c2057c != null) {
            c2057c.m5643a();
        }
        this.f5280e = null;
        ThreadPool.self().addThreadTask(new i());
    }

    /* JADX INFO: renamed from: a */
    private void m5617a() {
        if (PdrUtil.isEmpty(f5276a)) {
            DataUtil.datToJsString(BaseInfo.sUniNViewServiceJsPath, new a());
        }
    }

    /* JADX INFO: renamed from: c */
    void m5635c() {
        C2061g c2061g;
        HashMap<String, BaseInfo.BaseAppInfo> map = BaseInfo.mInstalledAppInfoSet;
        if (map == null || map.isEmpty()) {
            return;
        }
        Set<String> setKeySet = BaseInfo.mInstalledAppInfoSet.keySet();
        int size = setKeySet.size();
        String[] strArr = new String[size];
        setKeySet.toArray(strArr);
        boolean z = false;
        for (int i2 = 0; i2 < size; i2++) {
            String str = strArr[i2];
            if (!BaseInfo.mUnInstalledAppInfoSet.containsKey(str) && !m5625b(str)) {
                C2059e c2059eM5624b = m5624b(BaseInfo.sCacheFsAppsPath + str, str);
                if (c2059eM5624b != null && (c2061g = c2059eM5624b.f5433s) != null && !c2061g.f5485a) {
                    c2059eM5624b.deleteAppTemp();
                    if (SDK.isUniMPSDK()) {
                        c2059eM5624b.f5415j0 = true;
                    } else {
                        c2059eM5624b.f5415j0 = false;
                    }
                    m5636c(c2059eM5624b);
                } else {
                    BaseInfo.mInstalledAppInfoSet.get(str).clearBundleData();
                    BaseInfo.mInstalledAppInfoSet.remove(str);
                    z = true;
                }
            }
        }
        if (z) {
            BaseInfo.saveInstalledAppInfo(getContext());
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5618a(Context context) {
        if (TextUtils.isEmpty(BaseInfo.uniVersionV3)) {
            ThreadPool.self().addThreadTask(new b(context), true);
        }
    }

    /* JADX INFO: renamed from: d */
    void m5637d() {
        File file = new File(BaseInfo.sURDFilePath);
        if (!file.exists()) {
            if (!file.getParentFile().exists()) {
                file.getParentFile().mkdirs();
            }
            DHFile.copyAssetsFile("data/dcloud_url.json", file.getAbsolutePath());
        }
        if (file.exists()) {
            try {
                this.f5283h = new JSONObject(new String(DHFile.readAll(file)));
            } catch (JSONException e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5622a(C2059e c2059e, String str, boolean z) {
        if (c2059e != null) {
            String strObtainConfigProperty = c2059e.obtainConfigProperty(IApp.ConfigProperty.CONFIG_UNIAPP_CONTROL);
            f fVar = new f(c2059e);
            if (!TextUtils.isEmpty(strObtainConfigProperty) && strObtainConfigProperty.equals(AbsoluteConst.UNI_V3)) {
                if (c2059e.getActivity() != null) {
                    BaseInfo.isFirstRun = false;
                    c2059e.showSplash();
                    AppRuntime.restartWeex(c2059e.getActivity().getApplication(), new g(c2059e, z, str, fVar), c2059e.f5480o);
                    return;
                }
                return;
            }
            if (!c2059e.m5690a(z)) {
                Logger.m5247e(Logger.AppMgr_TAG, "reboot " + str + " app failed !!!");
                return;
            }
            fVar.onCallBack(0, null);
            return;
        }
        Logger.m5247e(Logger.AppMgr_TAG, "not found " + str + " app!!!");
    }

    /* JADX INFO: renamed from: b */
    void m5633b(C2059e c2059e) {
        this.f5278c.remove(c2059e.f5480o);
        this.f5279d.remove(c2059e);
    }

    /* JADX INFO: renamed from: b */
    private boolean m5625b(String str) {
        return this.f5278c.contains(str);
    }

    /* JADX INFO: renamed from: b */
    private C2059e m5624b(String str, String str2) {
        return m5628a(str, str2);
    }

    /* JADX INFO: renamed from: a */
    private void m5620a(C2059e c2059e) {
        if (SDK.isUniMPSDK() && SDK.isEnableBackground) {
            m5626d(c2059e);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5631a(Activity activity, String str, String str2, C2059e c2059e, C2059e c2059e2, C2059e c2059e3, boolean z) {
        Log.i("ylyl", "startOneApp " + str);
        BaseInfo.sLastRunApp = str;
        BaseInfo.CmtInfo cmitInfo = BaseInfo.getCmitInfo(str);
        if (cmitInfo.needUpdate) {
            cmitInfo.templateVersion = c2059e2.f5347D;
            cmitInfo.rptCrs = c2059e2.f5369M;
            cmitInfo.rptJse = c2059e2.f5371N;
            cmitInfo.plusLauncher = BaseInfo.getLaunchType(c2059e2.obtainWebAppIntent());
            cmitInfo.sfd = DataInterface.getStreamappFrom(c2059e2.obtainWebAppIntent());
            cmitInfo.needUpdate = false;
        }
        if (!C2068g.m5768c()) {
            if (c2059e2.f5439u == 4) {
                ErrorDialogUtil.checkAppKeyErrorTips(activity);
                return;
            }
        } else if (!PdrUtil.checkIntl()) {
            C2069a.m5770a(activity, c2059e2);
            if (c2059e2.f5439u == 4) {
                return;
            }
        }
        if (c2059e2.f5439u == 3) {
            c2059e2.f5439u = c2059e2.m5706p() ? c2059e2.f5439u : (byte) 2;
        }
        if (c2059e != null && c2059e != c2059e2 && c2059e != c2059e3) {
            c2059e.m5713w();
        }
        byte b2 = c2059e2.f5439u;
        if (b2 == 1 || ((z && !c2059e2.f5445w) || ((c2059e2.f5448x && c2059e2.f5442v) || !z))) {
            Logger.m5244d(Logger.AppMgr_TAG, str + " will unrunning change to active");
            c2059e2.mo5685a(activity);
            processEvent(IMgr.MgrType.WindowMgr, 4, new Object[]{c2059e2, str});
            c2059e2.m5686a(new h(c2059e2, str, str2, z));
        } else if (b2 == 2) {
            Logger.m5244d(Logger.AppMgr_TAG, str + " will unactive change to active");
            c2059e2.m5695c();
        } else {
            Logger.m5244d(Logger.AppMgr_TAG, str + " is active");
        }
        if (SDK.isUniMPSDK() && Build.VERSION.SDK_INT >= 21) {
            m5620a(c2059e2);
        }
        if (c2059e3 == null || c2059e3 == c2059e2) {
            return;
        }
        c2059e3.m5711u();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5621a(C2059e c2059e, String str, String str2, boolean z) {
        if (this.f5280e == null) {
            return;
        }
        boolean zM5698f = z ? c2059e.m5698f(str2) : c2059e.m5700g(str2);
        if (!c2059e.f5445w && c2059e.f5442v) {
            c2059e.m5698f(str2);
        }
        if (zM5698f) {
            this.f5280e.m5644a(str, c2059e);
            return;
        }
        Logger.m5247e(Logger.AppMgr_TAG, str + " run failed!!!");
    }

    /* JADX INFO: renamed from: a */
    C2059e m5627a(Activity activity, String str) {
        return m5614a(activity, str, true);
    }

    /* JADX INFO: renamed from: a */
    private C2059e m5615a(String str, boolean z) {
        return m5614a((Activity) null, str, z);
    }

    /* JADX INFO: renamed from: a */
    private C2059e m5614a(Activity activity, String str, boolean z) {
        int iIndexOf;
        C2059e c2059e = (!this.f5278c.contains(str) || (iIndexOf = this.f5278c.indexOf(str)) < 0) ? null : this.f5279d.get(iIndexOf);
        if (c2059e == null && z) {
            c2059e = new C2059e(this, str, (byte) 0);
            c2059e.setAppDataPath(BaseInfo.sCacheFsAppsPath + str + DeviceInfo.sSeparatorChar + BaseInfo.REAL_PRIVATE_WWW_DIR);
            if (c2059e.f5466a == null) {
                c2059e.f5466a = activity;
            }
            if (activity != null) {
                c2059e.setWebAppIntent(activity.getIntent());
            }
            c2059e.m5694b(str, null);
            if (c2059e.f5433s.f5485a) {
                c2059e.f5480o = str;
            }
            m5636c(c2059e);
        } else if (c2059e != null && activity != null) {
            if (c2059e.f5466a == null) {
                c2059e.f5466a = activity;
            }
            if (c2059e.f5466a.getIntent() != null) {
                if (c2059e.manifestBeParsed()) {
                    c2059e.setWebAppIntent(c2059e.f5466a.getIntent());
                }
            } else {
                c2059e.f5466a.setIntent(c2059e.obtainWebAppIntent());
            }
            if (!c2059e.f5442v) {
                c2059e.m5694b(str, null);
            }
        }
        return c2059e;
    }

    /* JADX INFO: renamed from: a */
    C2059e m5629a(String str, String str2, String str3, byte b2) {
        C2059e c2059eM5615a = m5615a(str, false);
        if (c2059eM5615a == null) {
            c2059eM5615a = new C2059e(this, str, b2);
            c2059eM5615a.f5439u = (byte) 3;
            c2059eM5615a.f5480o = str;
            if (!PdrUtil.isEmpty(str2)) {
                c2059eM5615a.setAppDataPath(str2);
            }
            c2059eM5615a.f5419l0 = str3;
            m5636c(c2059eM5615a);
            this.f5280e.m5644a(str, c2059eM5615a);
        }
        return c2059eM5615a;
    }

    /* JADX INFO: renamed from: a */
    C2059e m5628a(String str, String str2) {
        return m5630a(str, str2, (JSONObject) null);
    }

    /* JADX INFO: renamed from: a */
    C2059e m5630a(String str, String str2, JSONObject jSONObject) {
        Exception e2;
        PackageInfo apkInfo;
        Class<?> cls;
        C2059e c2059eM5615a = m5615a(str2, false);
        if (c2059eM5615a != null) {
            try {
                c2059eM5615a.f5433s.m5714a();
            } catch (Exception e3) {
                e2 = e3;
                e2.printStackTrace();
                Logger.m5247e(Logger.AppMgr_TAG, "installWebApp " + str + " is Illegal path");
            }
        }
        if (!DHFile.isExist(str) && !PdrUtil.isDeviceRootDir(str)) {
            boolean zContains = str.substring(str.lastIndexOf(47)).contains(".wgt");
            resInputStream = zContains ? PlatformUtil.getResInputStream(str) : null;
            if (c2059eM5615a == null) {
                c2059eM5615a = new C2059e(this, str2, (byte) 1);
            }
            if (!zContains && resInputStream == null) {
                c2059eM5615a.setAppDataPath(str + DeviceInfo.sSeparatorChar + BaseInfo.REAL_PRIVATE_WWW_DIR);
                c2059eM5615a.m5694b(str2, jSONObject);
            } else {
                c2059eM5615a.m5692b(resInputStream);
            }
        } else {
            boolean zIsFile = new File(str).isFile();
            if (zIsFile) {
                if (zIsFile && str.toLowerCase(Locale.ENGLISH).endsWith(".wgtu")) {
                    if (c2059eM5615a == null) {
                        c2059eM5615a = new C2059e(this, str2, (byte) 0);
                    }
                    c2059eM5615a.m5689a(str, jSONObject);
                    C2061g c2061g = c2059eM5615a.f5433s;
                    c2061g.f5487c = false;
                    c2061g.f5488d = false;
                } else if (zIsFile && str.toLowerCase(Locale.ENGLISH).endsWith(".wgt")) {
                    boolean z = c2059eM5615a == null;
                    c2059eM5615a.f5433s.f5488d = true;
                    if (z) {
                        C2059e c2059e = new C2059e(this, str2, (byte) 0);
                        try {
                            c2059e.f5480o = str2;
                            c2059e.setAppDataPath(BaseInfo.sCacheFsAppsPath + str2 + DeviceInfo.sSeparatorChar + BaseInfo.REAL_PRIVATE_WWW_DIR);
                            c2059eM5615a = c2059e;
                        } catch (Exception e4) {
                            e2 = e4;
                            c2059eM5615a = c2059e;
                            e2.printStackTrace();
                            Logger.m5247e(Logger.AppMgr_TAG, "installWebApp " + str + " is Illegal path");
                        }
                    }
                    boolean zM5696c = c2059eM5615a.m5696c(str, jSONObject);
                    c2059eM5615a.f5433s.f5488d = false;
                    if (zM5696c && z) {
                        m5636c(c2059eM5615a);
                    }
                } else if (zIsFile && str.toLowerCase(Locale.ENGLISH).endsWith(StringConst.POINT_APP_EN)) {
                    try {
                        apkInfo = PlatformUtil.parseApkInfo(getContext(), str);
                    } catch (Exception e5) {
                        e5.printStackTrace();
                        c2059eM5615a.f5433s.f5486b = StringUtil.format(DOMException.JSON_ERROR_INFO, 10, e5.getMessage());
                        apkInfo = null;
                    }
                    try {
                        cls = Class.forName("io.dcloud.feature.pack.FileUtils");
                    } catch (Exception unused) {
                        cls = null;
                    }
                    if (apkInfo != null && cls != null) {
                        c2059eM5615a.f5433s.f5485a = false;
                        String str3 = apkInfo.versionName;
                        String str4 = apkInfo.packageName;
                        String string = getContext().getPackageManager().getApplicationLabel(apkInfo.applicationInfo).toString();
                        if (string == null) {
                            string = "";
                        }
                        c2059eM5615a.f5433s.f5486b = StringUtil.format("{pname:'%s',version:'%s',name:'%s'}", str4, str3, string);
                        try {
                            cls.getDeclaredMethod("addFileToSystem", Context.class, String.class, String.class).invoke(null, getContext(), getContext().getPackageName() + ".dc.fileprovider", str);
                        } catch (Exception unused2) {
                        }
                    } else {
                        c2059eM5615a.f5433s.f5485a = true;
                    }
                } else {
                    C2061g c2061g2 = c2059eM5615a.f5433s;
                    c2061g2.f5485a = true;
                    c2061g2.f5486b = StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(DOMException.CODE_RUNTIME_WGT_OR_WGTU_ERROR_MALFORMED), DOMException.MSG_RUNTIME_WGT_OR_WGTU_ERROR_MALFORMED);
                }
            } else {
                if (c2059eM5615a != null) {
                    c2059eM5615a.m5691b((byte) 0);
                } else {
                    c2059eM5615a = new C2059e(this, str2, (byte) 0);
                }
                c2059eM5615a.setAppDataPath(str + DeviceInfo.sSeparatorChar + BaseInfo.REAL_PRIVATE_WWW_DIR);
                c2059eM5615a.m5694b(str2, jSONObject);
            }
        }
        IOUtil.close(resInputStream);
        return c2059eM5615a;
    }
}
