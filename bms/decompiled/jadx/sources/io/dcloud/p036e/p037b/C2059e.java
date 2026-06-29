package io.dcloud.p036e.p037b;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Process;
import android.text.TextUtils;
import android.util.Log;
import com.taobao.weex.common.Constants;
import com.taobao.weex.common.WXConfig;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.C1849a;
import io.dcloud.WebAppActivity;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IBoot;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IConfusionMgr;
import io.dcloud.common.DHInterface.IDCloudWebviewClientListener;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IOnCreateSplashView;
import io.dcloud.common.DHInterface.IPdrModule;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebviewStateListener;
import io.dcloud.common.DHInterface.ReceiveSystemEventVoucher;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.p028io.UnicodeInputStream;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.p029ui.webview.WebViewFactory;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.MobilePhoneModel;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.core.permission.PermissionControler;
import io.dcloud.common.p033ui.PrivacyManager;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.AppStatus;
import io.dcloud.common.util.AppStatusBarManager;
import io.dcloud.common.util.AppStreamUtil;
import io.dcloud.common.util.Base64;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.CreateShortResultReceiver;
import io.dcloud.common.util.IOUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.LoadAppUtils;
import io.dcloud.common.util.Md5Utils;
import io.dcloud.common.util.NetworkTypeUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.TestUtil;
import io.dcloud.common.util.ThreadPool;
import io.dcloud.common.util.XmlUtil;
import io.dcloud.common.util.Zip4JUtil;
import io.dcloud.common.util.ZipUtils;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import io.dcloud.p036e.p038c.C2062a;
import io.dcloud.p036e.p038c.C2063b;
import io.dcloud.p036e.p038c.C2066e;
import io.dcloud.p036e.p038c.C2068g;
import io.dcloud.p036e.p038c.p039h.C2070b;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLDecoder;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.e.b.e */
/* JADX INFO: loaded from: classes2.dex */
class C2059e extends C2060f implements IApp, ISysEventListener {

    /* JADX INFO: renamed from: r */
    public static String f5337r = "webapp";

    /* JADX INFO: renamed from: B0 */
    ArrayList<String> f5342B0;

    /* JADX INFO: renamed from: R0 */
    private String f5380R0;

    /* JADX INFO: renamed from: f0 */
    private String f5407f0;

    /* JADX INFO: renamed from: g0 */
    private String f5409g0;

    /* JADX INFO: renamed from: h0 */
    private String f5411h0;

    /* JADX INFO: renamed from: i0 */
    private String f5413i0;

    /* JADX INFO: renamed from: s */
    C2061g f5433s;

    /* JADX INFO: renamed from: t1 */
    private IConfusionMgr f5438t1;

    /* JADX INFO: renamed from: u1 */
    private String f5441u1;

    /* JADX INFO: renamed from: y */
    C2055a f5451y;

    /* JADX INFO: renamed from: t */
    BaseInfo.BaseAppInfo f5436t = null;

    /* JADX INFO: renamed from: u */
    byte f5439u = 1;

    /* JADX INFO: renamed from: v */
    boolean f5442v = false;

    /* JADX INFO: renamed from: w */
    boolean f5445w = false;

    /* JADX INFO: renamed from: x */
    boolean f5448x = false;

    /* JADX INFO: renamed from: z */
    String f5454z = null;

    /* JADX INFO: renamed from: A */
    String f5338A = "";

    /* JADX INFO: renamed from: B */
    String f5341B = "";

    /* JADX INFO: renamed from: C */
    String f5344C = "";

    /* JADX INFO: renamed from: D */
    String f5347D = null;

    /* JADX INFO: renamed from: E */
    String f5350E = "";

    /* JADX INFO: renamed from: F */
    String f5353F = null;

    /* JADX INFO: renamed from: G */
    String f5356G = null;

    /* JADX INFO: renamed from: H */
    String f5359H = null;

    /* JADX INFO: renamed from: I */
    String f5361I = null;

    /* JADX INFO: renamed from: J */
    String f5363J = null;

    /* JADX INFO: renamed from: K */
    String f5365K = null;

    /* JADX INFO: renamed from: L */
    String f5367L = null;

    /* JADX INFO: renamed from: M */
    boolean f5369M = true;

    /* JADX INFO: renamed from: N */
    boolean f5371N = true;

    /* JADX INFO: renamed from: O */
    boolean f5373O = true;

    /* JADX INFO: renamed from: P */
    boolean f5375P = false;

    /* JADX INFO: renamed from: Q */
    boolean f5377Q = false;

    /* JADX INFO: renamed from: R */
    boolean f5379R = true;

    /* JADX INFO: renamed from: S */
    boolean f5381S = false;

    /* JADX INFO: renamed from: T */
    private String f5383T = null;

    /* JADX INFO: renamed from: U */
    boolean f5385U = false;

    /* JADX INFO: renamed from: V */
    private byte f5387V = 1;

    /* JADX INFO: renamed from: W */
    private boolean f5389W = false;

    /* JADX INFO: renamed from: X */
    private boolean f5391X = false;

    /* JADX INFO: renamed from: Y */
    private boolean f5393Y = true;

    /* JADX INFO: renamed from: Z */
    private boolean f5395Z = true;

    /* JADX INFO: renamed from: a0 */
    private int f5397a0 = ADSim.INTISPLSH;

    /* JADX INFO: renamed from: b0 */
    private int f5399b0 = 0;

    /* JADX INFO: renamed from: c0 */
    private int f5401c0 = 0;

    /* JADX INFO: renamed from: d0 */
    private String f5403d0 = null;

    /* JADX INFO: renamed from: e0 */
    private String f5405e0 = null;

    /* JADX INFO: renamed from: j0 */
    boolean f5415j0 = false;

    /* JADX INFO: renamed from: k0 */
    private String f5417k0 = null;

    /* JADX INFO: renamed from: l0 */
    String f5419l0 = null;

    /* JADX INFO: renamed from: m0 */
    String f5421m0 = null;

    /* JADX INFO: renamed from: n0 */
    String f5423n0 = null;

    /* JADX INFO: renamed from: o0 */
    boolean f5425o0 = false;

    /* JADX INFO: renamed from: p0 */
    String f5427p0 = "accept";

    /* JADX INFO: renamed from: q0 */
    String f5429q0 = "file:///android_asset/data/dcloud_error.html";

    /* JADX INFO: renamed from: r0 */
    String f5431r0 = null;

    /* JADX INFO: renamed from: s0 */
    private String f5434s0 = null;

    /* JADX INFO: renamed from: t0 */
    String f5437t0 = null;

    /* JADX INFO: renamed from: u0 */
    private String f5440u0 = "-1";

    /* JADX INFO: renamed from: v0 */
    private JSONObject f5443v0 = null;

    /* JADX INFO: renamed from: w0 */
    private String f5446w0 = "";

    /* JADX INFO: renamed from: x0 */
    private boolean f5449x0 = true;

    /* JADX INFO: renamed from: y0 */
    private boolean f5452y0 = false;

    /* JADX INFO: renamed from: z0 */
    private String f5455z0 = AbsoluteConst.UNI_V3;

    /* JADX INFO: renamed from: A0 */
    private String f5339A0 = "fast";

    /* JADX INFO: renamed from: C0 */
    HashMap<ISysEventListener.SysEventType, ArrayList<ISysEventListener>> f5345C0 = null;

    /* JADX INFO: renamed from: D0 */
    JSONObject f5348D0 = null;

    /* JADX INFO: renamed from: E0 */
    JSONObject f5351E0 = null;

    /* JADX INFO: renamed from: F0 */
    JSONObject f5354F0 = null;

    /* JADX INFO: renamed from: G0 */
    JSONObject f5357G0 = null;

    /* JADX INFO: renamed from: H0 */
    JSONObject f5360H0 = null;

    /* JADX INFO: renamed from: I0 */
    JSONObject f5362I0 = null;

    /* JADX INFO: renamed from: J0 */
    JSONObject f5364J0 = null;

    /* JADX INFO: renamed from: K0 */
    JSONObject f5366K0 = null;

    /* JADX INFO: renamed from: L0 */
    JSONObject f5368L0 = null;

    /* JADX INFO: renamed from: M0 */
    String f5370M0 = null;

    /* JADX INFO: renamed from: N0 */
    String f5372N0 = null;

    /* JADX INFO: renamed from: O0 */
    Intent f5374O0 = null;

    /* JADX INFO: renamed from: P0 */
    IApp.IAppStatusListener f5376P0 = null;

    /* JADX INFO: renamed from: Q0 */
    String f5378Q0 = null;

    /* JADX INFO: renamed from: S0 */
    private String f5382S0 = "none";

    /* JADX INFO: renamed from: T0 */
    boolean f5384T0 = false;

    /* JADX INFO: renamed from: U0 */
    private boolean f5386U0 = false;

    /* JADX INFO: renamed from: V0 */
    private boolean f5388V0 = false;

    /* JADX INFO: renamed from: W0 */
    private String f5390W0 = "default";

    /* JADX INFO: renamed from: X0 */
    private String f5392X0 = null;

    /* JADX INFO: renamed from: Y0 */
    private String f5394Y0 = null;

    /* JADX INFO: renamed from: Z0 */
    private String f5396Z0 = null;

    /* JADX INFO: renamed from: a1 */
    private String f5398a1 = "";

    /* JADX INFO: renamed from: b1 */
    protected boolean f5400b1 = false;

    /* JADX INFO: renamed from: c1 */
    private boolean f5402c1 = false;

    /* JADX INFO: renamed from: d1 */
    private boolean f5404d1 = false;

    /* JADX INFO: renamed from: e1 */
    private String f5406e1 = null;

    /* JADX INFO: renamed from: f1 */
    private String f5408f1 = null;

    /* JADX INFO: renamed from: g1 */
    private boolean f5410g1 = false;

    /* JADX INFO: renamed from: h1 */
    long f5412h1 = 0;

    /* JADX INFO: renamed from: i1 */
    boolean f5414i1 = true;

    /* JADX INFO: renamed from: j1 */
    boolean f5416j1 = false;

    /* JADX INFO: renamed from: k1 */
    boolean f5418k1 = false;

    /* JADX INFO: renamed from: l1 */
    ArrayList<String> f5420l1 = new ArrayList<>();

    /* JADX INFO: renamed from: m1 */
    ArrayList<String> f5422m1 = new ArrayList<>();

    /* JADX INFO: renamed from: n1 */
    String f5424n1 = null;

    /* JADX INFO: renamed from: o1 */
    String f5426o1 = null;

    /* JADX INFO: renamed from: p1 */
    private String f5428p1 = "";

    /* JADX INFO: renamed from: q1 */
    private boolean f5430q1 = false;

    /* JADX INFO: renamed from: r1 */
    private String f5432r1 = null;

    /* JADX INFO: renamed from: s1 */
    private int f5435s1 = 1;

    /* JADX INFO: renamed from: v1 */
    IWebviewStateListener f5444v1 = null;

    /* JADX INFO: renamed from: w1 */
    boolean f5447w1 = false;

    /* JADX INFO: renamed from: x1 */
    JSONObject f5450x1 = null;

    /* JADX INFO: renamed from: y1 */
    private boolean f5453y1 = false;

    /* JADX INFO: renamed from: z1 */
    private String f5456z1 = "none";

    /* JADX INFO: renamed from: A1 */
    private String f5340A1 = AbsoluteConst.INSTALL_OPTIONS_FORCE;

    /* JADX INFO: renamed from: B1 */
    private String f5343B1 = null;

    /* JADX INFO: renamed from: C1 */
    private String f5346C1 = null;

    /* JADX INFO: renamed from: D1 */
    boolean f5349D1 = true;

    /* JADX INFO: renamed from: E1 */
    HashMap<String, Integer> f5352E1 = null;

    /* JADX INFO: renamed from: F1 */
    String f5355F1 = null;

    /* JADX INFO: renamed from: G1 */
    boolean f5358G1 = false;

    /* JADX INFO: renamed from: io.dcloud.e.b.e$a */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                DHFile.deleteFile(BaseInfo.sBaseWap2AppTemplatePath + "wap2app_temp/");
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.e$b */
    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                DHFile.deleteFile(BaseInfo.sBaseWap2AppTemplatePath + "wap2app_temp/");
                DHFile.deleteFile(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template.zip");
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.e$c */
    class c implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ ICallBack f5459a;

        /* JADX INFO: renamed from: io.dcloud.e.b.e$c$a */
        class a implements MessageHandler.IMessages {
            a() {
            }

            @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
            public void execute(Object obj) {
                c.this.f5459a.onCallBack(0, null);
            }
        }

        c(ICallBack iCallBack) {
            this.f5459a = iCallBack;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str = BaseInfo.sCacheFsAppsPath + C2059e.this.f5480o + DeviceInfo.sSeparatorChar + BaseInfo.APP_WWW_FS_DIR;
            long jCurrentTimeMillis = System.currentTimeMillis();
            Logger.m5244d(C2059e.f5337r, C2059e.this.f5480o + " copy resoure begin!!!");
            DHFile.delete(str);
            DHFile.copyDir(C2059e.this.f5417k0, str);
            long jCurrentTimeMillis2 = System.currentTimeMillis();
            Logger.m5244d(C2059e.f5337r, C2059e.this.f5480o + " copy resoure end!!! useTime=" + (jCurrentTimeMillis2 - jCurrentTimeMillis));
            C2059e.this.f5387V = (byte) 0;
            C2059e.this.setAppDataPath(str);
            C2059e c2059e = C2059e.this;
            BaseInfo.BaseAppInfo baseAppInfo = c2059e.f5436t;
            if (baseAppInfo != null) {
                baseAppInfo.saveToBundleData(c2059e.getActivity());
            }
            MessageHandler.sendMessage(new a(), null);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.e$d */
    class d implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f5462a;

        d(String str) {
            this.f5462a = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            TestUtil.PointTime.commitTid(C2059e.this.getActivity(), this.f5462a, null, C2059e.this.f5372N0, 1);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.e$e */
    class e implements Runnable {
        e() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                DHFile.deleteFile(C2059e.this.obtainAppTempPath());
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.b.e$f */
    static /* synthetic */ class f {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f5465a;

        static {
            int[] iArr = new int[IApp.ConfigProperty.ThridInfo.values().length];
            f5465a = iArr;
            try {
                iArr[IApp.ConfigProperty.ThridInfo.OverrideUrlJsonData.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f5465a[IApp.ConfigProperty.ThridInfo.OverrideResourceJsonData.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f5465a[IApp.ConfigProperty.ThridInfo.SecondWebviewJsonData.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f5465a[IApp.ConfigProperty.ThridInfo.LaunchWebviewJsonData.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f5465a[IApp.ConfigProperty.ThridInfo.TitleNViewJsonData.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f5465a[IApp.ConfigProperty.ThridInfo.SitemapJsonData.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f5465a[IApp.ConfigProperty.ThridInfo.URDJsonData.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f5465a[IApp.ConfigProperty.ThridInfo.DirectPageJsonData.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f5465a[IApp.ConfigProperty.ThridInfo.Tabbar.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
        }
    }

    C2059e(C2055a c2055a, String str, byte b2) {
        this.f5433s = null;
        this.f5451y = null;
        this.f5342B0 = null;
        this.f5451y = c2055a;
        this.f5480o = str;
        m5691b(b2);
        this.f5438t1 = C2063b.m5732c();
        this.f5433s = new C2061g();
        this.f5342B0 = new ArrayList<>(2);
        this.f5482q = AppRuntime.isUniApp(str);
    }

    /* JADX INFO: renamed from: d */
    private void m5674d() {
    }

    /* JADX INFO: renamed from: e */
    private boolean m5676e(String str) {
        return false;
    }

    /* JADX INFO: renamed from: f */
    private void m5677f() {
        try {
            int iRename = DHFile.rename(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/", BaseInfo.sBaseWap2AppTemplatePath + "wap2app_temp/");
            DHFile.copyDir("data/wap2app", BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/");
            if (iRename == 1) {
                ThreadPool.self().addThreadTask(new a());
            }
        } catch (IOException e2) {
            e2.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: h */
    private JSONObject m5678h() {
        JSONObject jSONObjectM5662a = null;
        try {
            InputStream inputStreamObtainResInStream = obtainResInStream("_www/__template.json");
            if (inputStreamObtainResInStream == null) {
                return null;
            }
            jSONObjectM5662a = m5662a(inputStreamObtainResInStream);
            IOUtil.close(inputStreamObtainResInStream);
            return jSONObjectM5662a;
        } catch (Exception e2) {
            e2.printStackTrace();
            return jSONObjectM5662a;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:39:0x015a A[Catch: Exception -> 0x0186, TRY_LEAVE, TryCatch #2 {Exception -> 0x0186, blocks: (B:3:0x0007, B:6:0x000f, B:8:0x002b, B:10:0x006c, B:12:0x0073, B:15:0x008c, B:17:0x00dd, B:24:0x00f7, B:31:0x012b, B:33:0x0133, B:35:0x013b, B:37:0x0143, B:39:0x015a, B:25:0x00fc, B:26:0x0108, B:23:0x00ed, B:27:0x0109, B:29:0x0125, B:16:0x00b3, B:22:0x00ea), top: B:47:0x0007, inners: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:49:? A[RETURN, SYNTHETIC] */
    /* JADX INFO: renamed from: i */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private JSONObject m5679i() {
        ThreadPool threadPoolSelf;
        b bVar;
        JSONObject jSONObject = null;
        try {
            boolean z = true;
            boolean z2 = false;
            if (BaseInfo.sCoverApkRuning) {
                if (new File(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/__template.json").exists()) {
                    InputStream inputStream = PlatformUtil.getInputStream(BaseInfo.sBaseConfigTemplatePath);
                    JSONObject jSONObjectM5662a = m5662a(inputStream);
                    String strOptString = jSONObjectM5662a.optString("version");
                    IOUtil.close(inputStream);
                    InputStream inputStream2 = DHFile.getInputStream(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/__template.json");
                    JSONObject jSONObjectM5662a2 = m5662a(inputStream2);
                    String strOptString2 = jSONObjectM5662a2.optString("version");
                    IOUtil.close(inputStream2);
                    BaseInfo.mWap2appTemplateFiles.clear();
                    BaseInfo.mW2AE.clear();
                    if (BaseInfo.BaseAppInfo.compareVersion(strOptString, strOptString2)) {
                        m5677f();
                        jSONObject = jSONObjectM5662a;
                        z2 = true;
                    } else {
                        jSONObject = jSONObjectM5662a2;
                    }
                }
            }
            if (!DHFile.isExist(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template.zip")) {
                if (!new File(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/__template.json").exists()) {
                    m5677f();
                }
                if (DHFile.isExist(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/__template.json")) {
                    return jSONObject;
                }
                InputStream inputStream3 = DHFile.getInputStream(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/__template.json");
                JSONObject jSONObjectM5662a3 = m5662a(inputStream3);
                IOUtil.close(inputStream3);
                BaseInfo.mWap2appTemplateFiles.clear();
                BaseInfo.mW2AE.clear();
                this.f5438t1.removeData("__w2a__template__");
                return jSONObjectM5662a3;
            }
            DHFile.rename(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/", BaseInfo.sBaseWap2AppTemplatePath + "wap2app_temp/");
            try {
                try {
                    ZipUtils.upZipFile(new File(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template.zip"), BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/");
                    threadPoolSelf = ThreadPool.self();
                    bVar = new b();
                } catch (IOException e2) {
                    e2.printStackTrace();
                    threadPoolSelf = ThreadPool.self();
                    bVar = new b();
                    z = z2;
                }
                threadPoolSelf.addThreadTask(bVar);
                z2 = z;
            } catch (Throwable th) {
                ThreadPool.self().addThreadTask(new b());
                throw th;
            }
            if (!z2 && !TextUtils.isEmpty(BaseInfo.sWap2AppTemplateVersion) && BaseInfo.mWap2appTemplateFiles.size() != 0 && this.f5438t1.getData("__w2a__template__") != null) {
                return jSONObject;
            }
            if (DHFile.isExist(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/__template.json")) {
            }
        } catch (Exception e3) {
            e3.printStackTrace();
            return jSONObject;
        }
    }

    /* JADX INFO: renamed from: l */
    private void m5680l() {
        String[] strArrSplit;
        this.f5352E1 = new HashMap<>();
        String string = C1955SP.getOrCreateBundle(getActivity(), this.f5480o + "_1").getString("Authorize", null);
        this.f5355F1 = string;
        if (string == null || (strArrSplit = string.split("&")) == null || strArrSplit.length <= 0) {
            return;
        }
        for (String str : strArrSplit) {
            if (!TextUtils.isEmpty(str)) {
                String[] strArrSplit2 = str.split("=");
                this.f5352E1.put(strArrSplit2[0], Integer.valueOf(Integer.parseInt(strArrSplit2[1])));
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x005b  */
    /* JADX INFO: renamed from: x */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m5681x() {
        boolean z;
        if (BaseInfo.isWap2AppAppid(this.f5480o)) {
            JSONObject jSONObjectM5679i = m5679i();
            String strOptString = jSONObjectM5679i == null ? BaseInfo.sWap2AppTemplateVersion : jSONObjectM5679i.optString("version");
            try {
                JSONObject jSONObjectM5678h = m5678h();
                if (jSONObjectM5678h != null) {
                    String strOptString2 = jSONObjectM5678h.optString("version");
                    if (TextUtils.isEmpty(strOptString2) || !BaseInfo.BaseAppInfo.compareVersion(strOptString2, strOptString)) {
                        z = false;
                    } else {
                        DHFile.deleteFile(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/");
                        BaseInfo.mWap2appTemplateFiles.clear();
                        BaseInfo.mW2AE.clear();
                        strOptString = strOptString2;
                        jSONObjectM5679i = jSONObjectM5678h;
                        z = true;
                    }
                }
                if (BaseInfo.mWap2appTemplateFiles.size() == 0) {
                    if (jSONObjectM5679i == null || !jSONObjectM5679i.has("files")) {
                        String[] list = new File(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/").list();
                        if (list != null) {
                            for (String str : list) {
                                BaseInfo.mWap2appTemplateFiles.add(str);
                            }
                        }
                    } else {
                        JSONArray jSONArrayOptJSONArray = jSONObjectM5679i.optJSONArray("files");
                        int length = jSONArrayOptJSONArray.length();
                        boolean z2 = obtainRunningAppMode() == 1;
                        for (int i = 0; i < length; i++) {
                            String strOptString3 = jSONArrayOptJSONArray.optString(i);
                            BaseInfo.mWap2appTemplateFiles.add(strOptString3);
                            if (z) {
                                if (z2) {
                                    DHFile.copyAssetsFile(BaseInfo.sBaseResAppsPath + this.f5480o + "/www/" + strOptString3, BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/" + strOptString3);
                                } else {
                                    DHFile.copyFile(BaseInfo.sCacheFsAppsPath + this.f5480o + "/www/" + strOptString3, BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/" + strOptString3, true, false);
                                }
                            }
                        }
                        if (z && !BaseInfo.mWap2appTemplateFiles.contains("__template.json")) {
                            if (z2) {
                                DHFile.copyAssetsFile(BaseInfo.sBaseResAppsPath + this.f5480o + "/www/__template.json", BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/__template.json");
                            } else {
                                DHFile.copyFile(BaseInfo.sCacheFsAppsPath + this.f5480o + "/www/__template.json", BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/__template.json", true, false);
                            }
                        }
                    }
                }
                if ((z || this.f5438t1.getData("__w2a__template__") == null) && jSONObjectM5679i != null && jSONObjectM5679i.has(IApp.ConfigProperty.CONFIG_CONFUSION)) {
                    byte[] bArrDecode2bytes = Base64.decode2bytes(jSONObjectM5679i.optString(IApp.ConfigProperty.CONFIG_CONFUSION));
                    Context activity = getActivity();
                    if (activity == null) {
                        activity = DeviceInfo.sApplicationContext;
                    }
                    String strHandleEncryption = this.f5438t1.handleEncryption(activity, bArrDecode2bytes);
                    if (PdrUtil.isEmpty(strHandleEncryption)) {
                        strHandleEncryption = "{}";
                    }
                    this.f5438t1.removeData("__w2a__template__");
                    this.f5438t1.recordEncryptionResources("__w2a__template__", new JSONObject(strHandleEncryption));
                }
                BaseInfo.sTemplateModifyTime = new File(BaseInfo.sBaseWap2AppTemplatePath + "wap2app__template/__template.json").lastModified();
                BaseInfo.sWap2AppTemplateVersion = strOptString;
                this.f5347D = strOptString;
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void addAllFeaturePermission() {
        PermissionControler.registerRootPermission(this.f5480o);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void addFeaturePermission(String str) {
        this.f5342B0.add(str.toLowerCase(Locale.ENGLISH));
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void applyMani() {
        try {
            m5688a(DHFile.getInputStream(DHFile.createFileHandler(m5684a(BaseInfo.sConfigXML))), this.f5480o, null);
        } catch (IOException e2) {
            e2.printStackTrace();
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void applySmartUpdate() {
        m5690a(false);
    }

    /* JADX INFO: renamed from: b */
    void m5691b(byte b2) {
        this.f5387V = b2;
    }

    /* JADX INFO: renamed from: b */
    void m5692b(InputStream inputStream) {
    }

    /* JADX INFO: renamed from: b */
    boolean m5694b(String str, JSONObject jSONObject) {
        boolean z;
        HashMap<String, BaseInfo.BaseAppInfo> map;
        InputStream inputStream = null;
        boolean zM5688a = false;
        try {
            try {
                this.f5480o = str;
                this.f5438t1.removeData(str);
                m5702k();
                if (this.f5387V == 0 || !((map = BaseInfo.mBaseAppInfoSet) == null || map.containsKey(this.f5480o))) {
                    inputStream = DHFile.getInputStream(DHFile.createFileHandler(m5684a(BaseInfo.sConfigXML)));
                    if (inputStream == null && (inputStream = PlatformUtil.getResInputStream(m5684a(BaseInfo.sConfigXML))) != null) {
                        this.f5387V = (byte) 1;
                    }
                } else if (this.f5387V == 1) {
                    inputStream = PlatformUtil.getResInputStream(m5684a(BaseInfo.sConfigXML));
                }
                if (BaseInfo.isWap2AppAppid(this.f5480o)) {
                    m5681x();
                    z = false;
                } else {
                    z = true;
                }
            } catch (Exception e2) {
                Logger.m5254w("parseConfig", e2);
            }
            if (inputStream == null) {
                if (BaseInfo.isWap2AppAppid(this.f5480o) && !TextUtils.isEmpty(this.f5424n1)) {
                    return true;
                }
                if (m5707q() && !TextUtils.isEmpty(this.f5431r0)) {
                    return true;
                }
                C2061g c2061g = this.f5433s;
                c2061g.f5485a = true;
                if (c2061g.f5487c) {
                    c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGTU_WWW_MANIFEST_NOT_EXIST, DOMException.MSG_RUNTIME_WGTU_WWW_MANIFEST_NOT_EXIST);
                } else {
                    c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGT_MANIFEST_NOT_EXIST, DOMException.MSG_RUNTIME_WGT_MANIFEST_NOT_EXIST);
                }
                return false;
            }
            zM5688a = m5688a(inputStream, str, jSONObject);
            if (z) {
                m5681x();
            }
            C2061g c2061g2 = this.f5433s;
            if (c2061g2 != null && c2061g2.f5485a) {
                Logger.m5251i("WebApp", "InstallError---msg=" + this.f5433s.f5486b);
            }
            IActivityHandler iActivityHandler = DCloudAdapterUtil.getIActivityHandler(getActivity());
            if (iActivityHandler != null) {
                iActivityHandler.updateSplash(this.f5437t0);
            }
            this.f5442v = true;
            return zM5688a;
        } finally {
            IOUtil.close((InputStream) null);
        }
    }

    /* JADX INFO: renamed from: c */
    void m5695c() {
        Activity activity = this.f5466a;
        if (activity != null && (activity instanceof WebAppActivity)) {
            ((WebAppActivity) activity).onAppActive(this.f5480o);
            ((WebAppActivity) this.f5466a).onAppActive(this);
        }
        diyStatusBarState();
        setStatus((byte) 3);
        this.f5467b.onAppActive(this);
        callSysEventListener(ISysEventListener.SysEventType.onWebAppForeground, IntentConst.obtainArgs(obtainWebAppIntent(), this.f5480o));
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean checkIsCustomPath() {
        return this.f5425o0;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean checkPrivateDir(String str) {
        return str.startsWith(obtainAppDataPath()) || str.startsWith(BaseInfo.REL_PRIVATE_WWW_DIR);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String checkPrivateDirAndCopy2Temp(String str) {
        if (obtainRunningAppMode() == 1 && checkPrivateDir(str)) {
            String str2 = "/" + BaseInfo.APP_WWW_FS_DIR;
            String strSubstring = str.substring(str.indexOf(str2) + str2.length());
            String str3 = this.f5417k0 + strSubstring;
            str = obtainAppTempPath() + strSubstring;
            if (!DHFile.exists(str)) {
                DHFile.copyAssetsFile(str3, str);
            }
        }
        return str;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean checkSchemeWhite(String str) {
        if (!m5707q()) {
            return true;
        }
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        for (String str2 : this.f5422m1) {
            if (!TextUtils.equals(str2, "*")) {
                if (str.startsWith(str2 + ":")) {
                }
            }
            return true;
        }
        return false;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean checkWhiteUrl(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return this.f5420l1.contains("*") || this.f5420l1.contains(str);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void clearRuntimeArgs() {
        this.f5350E = "";
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String convert2AbsFullPath(String str, String str2) {
        boolean z = true;
        try {
            if (!PdrUtil.isEmpty(str2)) {
                if (this.f5387V == 1 && PlatformUtil.isResFileExists(str2)) {
                    return str2;
                }
                if (DHFile.isExist(str2)) {
                    return str2;
                }
            }
        } catch (IOException e2) {
            e2.printStackTrace();
        }
        if (PdrUtil.isEmpty(str2)) {
            return str2;
        }
        int iIndexOf = str2.indexOf(Operators.CONDITION_IF_STRING);
        if (iIndexOf > 0) {
            str2 = str2.substring(0, iIndexOf);
        }
        if (str2.startsWith("_documents/")) {
            return BaseInfo.sDocumentFullPath + str2.substring(11);
        }
        if (str2.startsWith(BaseInfo.REL_PUBLIC_DOCUMENTS_DIR)) {
            return BaseInfo.sDocumentFullPath + str2.substring(10);
        }
        if (str2.startsWith(AbsoluteConst.MINI_SERVER_APP_DOC)) {
            return obtainAppDocPath() + str2.substring(5);
        }
        if (str2.startsWith(BaseInfo.REL_PRIVATE_DOC_DIR)) {
            return obtainAppDocPath() + str2.substring(4);
        }
        if (str2.startsWith("_downloads/")) {
            return BaseInfo.sDownloadFullPath + str2.substring(11);
        }
        if (str2.startsWith(BaseInfo.REL_PUBLIC_DOWNLOADS_DIR)) {
            return BaseInfo.sDownloadFullPath + str2.substring(10);
        }
        if (str2.startsWith(AbsoluteConst.MINI_SERVER_APP_WWW)) {
            byte b2 = this.f5387V;
            if (b2 != 1) {
                if (b2 != 0) {
                    return str2;
                }
                return this.f5417k0 + str2.substring(5);
            }
            return BaseInfo.sBaseResAppsPath + this.f5480o + "/" + BaseInfo.APP_WWW_FS_DIR + str2.substring(5);
        }
        if (str2.startsWith(BaseInfo.REL_PRIVATE_WWW_DIR)) {
            byte b3 = this.f5387V;
            if (b3 != 1) {
                if (b3 != 0) {
                    return str2;
                }
                return this.f5417k0 + str2.substring(4);
            }
            return BaseInfo.sBaseResAppsPath + this.f5480o + "/" + BaseInfo.APP_WWW_FS_DIR + str2.substring(4);
        }
        if (str2.startsWith(DeviceInfo.FILE_PROTOCOL)) {
            return str2.substring(7);
        }
        if (str2.startsWith("content://") || str2.startsWith(DeviceInfo.sDeviceRootDir)) {
            return str2;
        }
        if (str2.startsWith("http://localhost")) {
            String strSubstring = str2.substring(16);
            return convert2AbsFullPath(null, strSubstring.substring(strSubstring.indexOf("/") + 1));
        }
        if (!str2.startsWith("/") && str != null) {
            z = false;
        } else if (str2.startsWith("/")) {
            str2 = str2.substring(1);
        }
        if (str != null) {
            if (str.startsWith(SDK.ANDROID_ASSET)) {
                str = str.substring(22);
            } else if (str.startsWith(DeviceInfo.FILE_PROTOCOL)) {
                str = str.substring(7);
            }
        }
        if (str != null && !z) {
            return PdrUtil.standardizedURL(str, str2);
        }
        if (!z) {
            return str2;
        }
        String strObtainAppDataPath = obtainAppDataPath();
        if (str != null && !PdrUtil.isEquals(str, strObtainAppDataPath) && str.contains("/www/")) {
            strObtainAppDataPath = str.substring(0, str.indexOf("/www/") + 5);
        }
        return strObtainAppDataPath + m5670b(str2);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String convert2LocalFullPath(String str, String str2) throws Throwable {
        String strConvert2AbsFullPath = convert2AbsFullPath(str, str2);
        byte b2 = this.f5387V;
        if (b2 != 1 && !DeviceInfo.isPrivateDirectory) {
            return strConvert2AbsFullPath;
        }
        InputStream resInputStream = b2 == 1 ? PlatformUtil.getResInputStream(strConvert2AbsFullPath) : PlatformUtil.getInputStream(strConvert2AbsFullPath);
        if (resInputStream != null) {
            strConvert2AbsFullPath = obtainAppTempPath() + System.currentTimeMillis();
            try {
                DHFile.writeFile(resInputStream, strConvert2AbsFullPath);
                resInputStream.close();
            } catch (IOException e2) {
                e2.printStackTrace();
            }
        }
        return strConvert2AbsFullPath;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String convert2RelPath(String str) {
        try {
            int length = obtainAppDataPath().length();
            int length2 = obtainAppDocPath().length();
            int length3 = BaseInfo.sDocumentFullPath.length();
            int length4 = BaseInfo.sDownloadFullPath.length();
            if (str.startsWith(obtainAppDataPath())) {
                str = BaseInfo.REL_PRIVATE_WWW_DIR + str.substring(length - 1);
            } else {
                int i = length - 1;
                if (str.startsWith(obtainAppDataPath().substring(0, i))) {
                    str = BaseInfo.REL_PRIVATE_WWW_DIR + str.substring(i, str.length());
                } else if (str.startsWith(obtainAppDocPath())) {
                    str = BaseInfo.REL_PRIVATE_DOC_DIR + str.substring(length2 - 1);
                } else {
                    int i2 = length2 - 1;
                    if (str.startsWith(obtainAppDocPath().substring(0, i2))) {
                        str = BaseInfo.REL_PRIVATE_DOC_DIR + str.substring(i2);
                    } else if (str.startsWith(BaseInfo.sDocumentFullPath)) {
                        str = BaseInfo.REL_PUBLIC_DOCUMENTS_DIR + str.substring(length3 - 1);
                    } else {
                        int i3 = length3 - 1;
                        if (str.startsWith(BaseInfo.sDocumentFullPath.substring(0, i3))) {
                            str = BaseInfo.REL_PUBLIC_DOCUMENTS_DIR + str.substring(i3);
                        } else if (str.startsWith(BaseInfo.sDownloadFullPath)) {
                            str = BaseInfo.REL_PUBLIC_DOWNLOADS_DIR + str.substring(length4 - 1);
                        } else {
                            int i4 = length4 - 1;
                            if (str.startsWith(BaseInfo.sDownloadFullPath.substring(0, i4))) {
                                str = BaseInfo.REL_PUBLIC_DOWNLOADS_DIR + str.substring(i4);
                            }
                        }
                    }
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return str;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String convert2WebviewFullPath(String str, String str2) {
        boolean z;
        if (PdrUtil.isEmpty(str2)) {
            return str2;
        }
        if (this.f5385U) {
            if (str2.startsWith(DeviceInfo.HTTP_PROTOCOL)) {
                return str2;
            }
            return this.f5434s0 + str2;
        }
        if (str2.startsWith(DeviceInfo.FILE_PROTOCOL) || str2.startsWith(DeviceInfo.HTTP_PROTOCOL) || str2.startsWith(DeviceInfo.HTTPS_PROTOCOL)) {
            return str2;
        }
        try {
            if (DHFile.isExist(str2)) {
                return "file:///" + m5670b(str2);
            }
        } catch (IOException e2) {
            e2.printStackTrace();
        }
        if (str2.startsWith(DeviceInfo.sDeviceRootDir)) {
            return DeviceInfo.FILE_PROTOCOL + str2;
        }
        if (str2.startsWith("/")) {
            z = true;
            str2 = str2.substring(1);
        } else {
            z = false;
        }
        if (str2.startsWith(BaseInfo.REL_PRIVATE_WWW_DIR)) {
            return obtainWebviewBaseUrl() + m5670b(str2.substring(4));
        }
        if (str2.startsWith(BaseInfo.REL_PUBLIC_DOCUMENTS_DIR)) {
            return DeviceInfo.FILE_PROTOCOL + BaseInfo.sDocumentFullPath + m5670b(str2.substring(10));
        }
        if (str2.startsWith(BaseInfo.REL_PRIVATE_DOC_DIR)) {
            return DeviceInfo.FILE_PROTOCOL + obtainAppDocPath() + m5670b(str2.substring(4));
        }
        if (str2.startsWith(BaseInfo.REL_PUBLIC_DOWNLOADS_DIR)) {
            return DeviceInfo.FILE_PROTOCOL + BaseInfo.sDownloadFullPath + m5670b(str2.substring(10));
        }
        if (str != null && !z) {
            return PdrUtil.standardizedURL(str, str2);
        }
        String strObtainWebviewBaseUrl = obtainWebviewBaseUrl();
        if (str != null && !PdrUtil.isEquals(str, strObtainWebviewBaseUrl) && str.contains("/www/")) {
            strObtainWebviewBaseUrl = str.substring(0, str.indexOf("/www/") + 5);
        }
        return strObtainWebviewBaseUrl + m5670b(str2);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void deleteAppTemp() {
        ThreadPool.self().addThreadTask(new e(), true);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void diyStatusBarState() {
        AppStatusBarManager appStatusBarManager = this.f5478m;
        if (appStatusBarManager == null) {
            return;
        }
        if (this.f5474i) {
            appStatusBarManager.setFullScreen(getActivity(), this.f5474i);
        } else {
            if (appStatusBarManager.checkImmersedStatusBar(getActivity(), this.f5400b1)) {
                BaseInfo.isImmersive = true;
                this.f5478m.setImmersive(getActivity(), true);
            } else {
                BaseInfo.isImmersive = false;
                this.f5478m.setImmersive(getActivity(), false);
            }
            if (Build.VERSION.SDK_INT >= 21 && getActivity() != null) {
                if (PdrUtil.isEmpty(this.f5392X0)) {
                    this.f5478m.setStatusBarColor(getActivity(), BaseInfo.mDeStatusBarBackground);
                } else {
                    this.f5478m.setStatusBarColor(getActivity(), this.f5392X0.startsWith("#") ? PdrUtil.stringToColor(this.f5392X0) : 0);
                }
            }
            this.f5478m.setStatusBarMode(getActivity(), this.f5398a1);
        }
        if (this.f5478m.isFullScreenOrImmersive()) {
            updateScreenInfo(2);
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String forceShortCut() {
        return this.f5340A1;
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
    /* JADX INFO: renamed from: g */
    boolean m5700g(String str) {
        setRuntimeArgs(str);
        setStatus((byte) 3);
        Object objProcessEvent = this.f5451y.processEvent(IMgr.MgrType.WindowMgr, 41, new Object[]{this, convert2WebviewFullPath(null, this.f5431r0), Boolean.valueOf(this.f5384T0)});
        if (objProcessEvent == null) {
            return true;
        }
        return Boolean.parseBoolean(String.valueOf(objProcessEvent));
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public IConfusionMgr getConfusionMgr() {
        return this.f5438t1;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String getDirectPage() {
        return this.f5424n1;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public IApp.IAppStatusListener getIAppStatusListener() {
        return this.f5376P0;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String getOriginalDirectPage() {
        return this.f5426o1;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String getPathByType(byte b2) {
        if (b2 == 0) {
            return obtainAppDataPath();
        }
        if (b2 == 1) {
            return obtainAppDocPath();
        }
        if (b2 == 2) {
            return BaseInfo.sDocumentFullPath;
        }
        if (b2 == 3) {
            return BaseInfo.sDownloadFullPath;
        }
        if (b2 != -1) {
            return null;
        }
        return BaseInfo.sBaseResAppsPath + this.f5480o + "/" + BaseInfo.APP_WWW_FS_DIR;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String getPopGesture() {
        return this.f5382S0;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public int getQuitModel() {
        return this.f5435s1;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String getSystemInfo() {
        try {
            if (DeviceInfo.sSystemInfo == null) {
                return null;
            }
            JSONObject jSONObject = new JSONObject(DeviceInfo.sSystemInfo.toString());
            jSONObject.put("uniCompileVersion", this.f5440u0);
            jSONObject.put("uniRuntimeVersion", BaseInfo.uniVersionV3);
            jSONObject.put("browserName", WebViewFactory.isOther() ? "x5webview" : "chrome");
            jSONObject.put("appId", BaseInfo.sCurrentAppOriginalAppid);
            jSONObject.put(WXConfig.appName, this.f5437t0);
            if (SDK.isUniMP) {
                jSONObject.put(WXConfig.appVersion, this.f5338A);
                jSONObject.put("appVersionCode", this.f5341B);
            } else {
                jSONObject.put(WXConfig.appVersion, m5669b(getActivity()));
                jSONObject.put("appVersionCode", m5659a((Context) getActivity()));
            }
            jSONObject.put("appWgtVersion", this.f5338A);
            return jSONObject.toString();
        } catch (Exception unused) {
            return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean isOnAppRunningMode() {
        return this.f5387V == 1;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean isUniApp() {
        return this.f5482q;
    }

    /* JADX INFO: renamed from: j */
    public float m5701j() {
        return (PermissionControler.checkPermission(this.f5480o, IFeature.F_DEVICE.toLowerCase(Locale.ENGLISH)) && getActivity() != null && NetworkTypeUtil.getNetworkType(getActivity()) == 4) ? 1000.0f : 0.0f;
    }

    /* JADX INFO: renamed from: k */
    void m5702k() {
        if (PdrUtil.isEmpty(this.f5417k0) || !DeviceInfo.startsWithSdcard(this.f5417k0)) {
            setAppDataPath(BaseInfo.sCacheFsAppsPath + this.f5480o + "/" + BaseInfo.REAL_PRIVATE_WWW_DIR);
        }
        if (PdrUtil.isEmpty(this.f5343B1) || !DeviceInfo.startsWithSdcard(this.f5343B1)) {
            setAppDocPath(BaseInfo.sBaseFsAppsPath + this.f5480o + "/" + BaseInfo.REAL_PRIVATE_DOC_DIR);
        }
        if (PdrUtil.isEmpty(this.f5346C1) || !DeviceInfo.startsWithSdcard(this.f5346C1)) {
            this.f5346C1 = BaseInfo.sCacheFsAppsPath + this.f5480o + "/" + BaseInfo.APP_WEB_CHACHE;
        }
    }

    /* JADX INFO: renamed from: m */
    void m5703m() {
        File file = new File(m5673c(this.f5480o));
        if (file.exists()) {
            try {
                JSONObject jSONObject = new JSONObject(IOUtil.toString(new FileInputStream(file)));
                this.f5450x1 = jSONObject;
                this.f5344C = jSONObject.optString("version");
                return;
            } catch (Exception e2) {
                e2.printStackTrace();
                return;
            }
        }
        byte[] fileContent = PlatformUtil.getFileContent("data/sitemap/" + this.f5480o + ".json", 0);
        if (fileContent != null) {
            DHFile.writeFile(fileContent, 0, m5673c(this.f5480o));
            m5703m();
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean manifestBeParsed() {
        return this.f5442v || SDK.IntegratedMode.WEBVIEW == BaseInfo.sRuntimeMode;
    }

    /* JADX INFO: renamed from: n */
    public boolean m5704n() {
        if (m5707q() && this.f5442v) {
            return this.f5375P;
        }
        return true;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean needRefreshApp() {
        return this.f5418k1;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean needReload() {
        return this.f5416j1;
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x001d  */
    /* JADX INFO: renamed from: o */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean m5705o() {
        String strOptString = "";
        if (!PdrUtil.isEmpty(BaseInfo.uniVersionV3)) {
            strOptString = BaseInfo.uniVersionV3;
        } else if (BaseInfo.SyncDebug) {
            String str = (PlatformUtil.getResInputStream("uni-jsframework-dev.js") == null || SDK.isUniMPSDK()) ? "uni-jsframework.js" : "uni-jsframework-dev.js";
            try {
                strOptString = new JSONObject(new BufferedReader(new InputStreamReader(getActivity().getAssets().open(str))).readLine().substring(2)).optString("version");
                BaseInfo.setUniVersionV3(strOptString, getActivity());
            } catch (IOException | JSONException unused) {
            }
        }
        return ((!PdrUtil.isEmpty(this.f5446w0) && this.f5446w0.contains(strOptString) && !this.f5449x0) || this.f5452y0 || !this.f5442v || this.f5440u0.equals("-1") || this.f5440u0.trim().equals(strOptString) || PdrUtil.isEmpty(strOptString) || !this.f5482q) ? false : true;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAdaptationJs() {
        if (this.f5383T == null && !PdrUtil.isEmpty(this.f5365K)) {
            byte[] fileContent = PlatformUtil.getFileContent(m5684a(this.f5365K), obtainRunningAppMode() == 1 ? 0 : 2);
            if (fileContent != null) {
                this.f5383T = new String(fileContent);
            } else {
                this.f5383T = "";
            }
        }
        return this.f5383T;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppDataPath() {
        String str = this.f5417k0;
        if (str != null) {
            return str;
        }
        return this.f5480o + "/www/";
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppDocPath() {
        return this.f5343B1;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppId() {
        return this.f5480o;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppInfo() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("appid", this.f5480o);
            jSONObject.put("versionName", this.f5338A);
            jSONObject.put("name", this.f5437t0);
            jSONObject.put("versionCode", this.f5341B);
        } catch (JSONException e2) {
            e2.printStackTrace();
        }
        return jSONObject.toString();
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppLog() {
        return BaseInfo.sBaseFsAppsPath + this.f5480o + "/log/";
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppName() {
        return this.f5437t0;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public byte obtainAppStatus() {
        return this.f5439u;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppTempPath() {
        return BaseInfo.sBaseFsAppsPath + this.f5480o + "/temp/";
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppVersionCode() {
        return this.f5341B;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppVersionName() {
        return this.f5338A;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAppWebCachePath() {
        return this.f5346C1;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainAuthority(String str) {
        String str2 = BaseInfo.sGlobalAuthority;
        if ((str2 != null && TextUtils.equals("*", str2)) || !m5707q() || TextUtils.isEmpty(str) || m5676e(this.f5480o)) {
            return IApp.AUTHORITY_AUTHORIZED;
        }
        JSONObject jSONObject = this.f5362I0;
        if (jSONObject == null) {
            return IApp.AUTHORITY_UNDETERMINED;
        }
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            if (str.equalsIgnoreCase(next)) {
                return this.f5362I0.optString(next, IApp.AUTHORITY_UNDETERMINED);
            }
        }
        return IApp.AUTHORITY_UNDETERMINED;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainConfigProperty(String str) {
        String strValueOf;
        if (PdrUtil.isEquals(str, "adid")) {
            strValueOf = this.f5372N0;
        } else if (PdrUtil.isEquals(str, "launchError")) {
            strValueOf = this.f5370M0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_AUTOCLOSE)) {
            strValueOf = String.valueOf(this.f5393Y);
        } else if (PdrUtil.isEquals(str, "timeout")) {
            strValueOf = String.valueOf(this.f5397a0);
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_DELAY)) {
            strValueOf = String.valueOf(this.f5399b0);
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_SPLASHSCREEN)) {
            strValueOf = String.valueOf(this.f5389W);
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_WAITING)) {
            strValueOf = String.valueOf(this.f5391X);
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_H5PLUS)) {
            strValueOf = String.valueOf(this.f5379R);
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_funSetUA)) {
            strValueOf = String.valueOf(this.f5381S);
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_USER_AGENT)) {
            strValueOf = this.f5367L;
        } else if (PdrUtil.isEquals(str, "error")) {
            strValueOf = this.f5429q0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_FULLSCREEN)) {
            strValueOf = String.valueOf(this.f5474i);
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_UNTRUSTEDCA)) {
            strValueOf = this.f5427p0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_LOADED_TIME)) {
            strValueOf = this.f5378Q0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_RAM_CACHE_MODE)) {
            strValueOf = this.f5380R0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_JSERROR)) {
            strValueOf = this.f5371N + "";
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_CRASH)) {
            strValueOf = this.f5369M + "";
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_USE_ENCRYPTION)) {
            strValueOf = this.f5386U0 + "";
        } else if (PdrUtil.isEquals(str, "w2a_delay")) {
            strValueOf = String.valueOf(this.f5401c0);
        } else if (PdrUtil.isEquals(str, "w2a_autoclose")) {
            strValueOf = String.valueOf(this.f5395Z);
        } else if (PdrUtil.isEquals(str, "wap2app_running_mode")) {
            strValueOf = this.f5373O + "";
        } else if (PdrUtil.isEquals(str, "injection")) {
            strValueOf = this.f5414i1 + "";
        } else if (PdrUtil.isEquals(str, "event")) {
            strValueOf = this.f5403d0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_TARGET)) {
            strValueOf = this.f5405e0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_LPLUSERQUIRE)) {
            strValueOf = this.f5407f0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_SPLUSERQUIRE)) {
            strValueOf = this.f5409g0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_LGEOLOCATION)) {
            strValueOf = this.f5411h0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_SGEOLOCATION)) {
            strValueOf = this.f5413i0;
        } else if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_BC)) {
            strValueOf = this.f5392X0 + "";
        } else if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_MODE)) {
            strValueOf = this.f5398a1;
        } else if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_IMMERSED)) {
            strValueOf = this.f5400b1 + "";
        } else if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_LAUNCH_ISSTATUS)) {
            strValueOf = String.valueOf(this.f5402c1);
        } else if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_LAUNCH_STATUSBAR_COLOR)) {
            strValueOf = this.f5406e1;
        } else if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_SECOND_ISATATUS)) {
            strValueOf = String.valueOf(this.f5404d1);
        } else if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_SECOND_STATUSBAR_COLOR)) {
            strValueOf = this.f5408f1;
        } else if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_MAP_COORD_TYPE)) {
            strValueOf = this.f5428p1;
        } else if (PdrUtil.isEquals(str, AbsoluteConst.UNIAPP_WEEX_JS_SERVICE)) {
            strValueOf = String.valueOf(this.f5410g1);
        } else if (PdrUtil.isEquals(str, AbsoluteConst.APP_UNIAPP_VERSION)) {
            strValueOf = this.f5440u0;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_UNIAPP_CONTROL)) {
            strValueOf = this.f5482q ? this.f5455z0 : "h5+";
        } else {
            if (PdrUtil.isEquals(str, IApp.ConfigProperty.UNI_NVUE_DATA)) {
                JSONObject jSONObject = this.f5443v0;
                if (jSONObject == null) {
                    return null;
                }
                return jSONObject.toString();
            }
            if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_CONCATENATE)) {
                return this.f5377Q + "";
            }
            if (PdrUtil.isEquals(str, AbsoluteConst.NVUE_LAUNCH_MODE)) {
                return this.f5339A0;
            }
            if (PdrUtil.isEquals(str, AbsoluteConst.JSON_KEY_DEBUG_REFRESH)) {
                return this.f5432r1;
            }
            if (PdrUtil.isEquals(str, IApp.ConfigProperty.UNI_RESTART_TO_DIRECT)) {
                return String.valueOf(this.f5430q1);
            }
            if (PdrUtil.isEquals(str, AbsoluteConst.APP_IS_UNIAPP)) {
                return String.valueOf(this.f5482q);
            }
            if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_USE_V3_ENCRYPTION)) {
                return String.valueOf(this.f5388V0);
            }
            if (PdrUtil.isEquals(str, IntentConst.UNIMP_RUN_EXTRA_INFO)) {
                return this.f5441u1;
            }
            strValueOf = null;
        }
        return strValueOf;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public IWebviewStateListener obtainLaunchPageStateListener() {
        return this.f5444v1;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public Object obtainMgrData(IMgr.MgrType mgrType, int i, Object[] objArr) {
        return this.f5451y.processEvent(mgrType, i, objArr);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainOriginalAppId() {
        return this.f5454z;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public InputStream obtainResInStream(String str, String str2) {
        String strConvert2AbsFullPath = convert2AbsFullPath(str, str2);
        byte b2 = this.f5387V;
        if (b2 == 1) {
            if (!PdrUtil.isDeviceRootDir(strConvert2AbsFullPath)) {
                return PlatformUtil.getResInputStream(strConvert2AbsFullPath);
            }
            try {
                return DHFile.getInputStream(DHFile.createFileHandler(strConvert2AbsFullPath));
            } catch (IOException e2) {
                Logger.m5254w("WebApp.obtainResInStream", e2);
            }
        } else if (b2 == 0) {
            try {
                return DHFile.getInputStream(DHFile.createFileHandler(strConvert2AbsFullPath));
            } catch (IOException e3) {
                Logger.m5254w("WebApp.obtainResInStream", e3);
            }
        }
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public byte obtainRunningAppMode() {
        return this.f5387V;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainRuntimeArgs(boolean z) {
        return z ? JSONObject.quote(this.f5350E) : this.f5350E;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public AppStatusBarManager obtainStatusBarMgr() {
        return this.f5478m;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public JSONObject obtainThridInfo(IApp.ConfigProperty.ThridInfo thridInfo) {
        switch (f.f5465a[thridInfo.ordinal()]) {
            case 1:
                return this.f5348D0;
            case 2:
                return this.f5354F0;
            case 3:
                return this.f5357G0;
            case 4:
                return this.f5360H0;
            case 5:
                return this.f5364J0;
            case 6:
                m5703m();
                return this.f5450x1;
            case 7:
                return this.f5451y.f5283h;
            case 8:
                return this.f5366K0;
            case 9:
                return this.f5351E0;
            default:
                return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainVersionSitemap() {
        return this.f5344C;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public Intent obtainWebAppIntent() {
        return this.f5374O0;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String obtainWebviewBaseUrl() {
        return m5660a(this.f5387V);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void onSplashClosed() {
        diyStatusBarState();
    }

    /* JADX INFO: renamed from: p */
    public boolean m5706p() {
        return this.f5439u == 3;
    }

    /* JADX INFO: renamed from: q */
    public boolean m5707q() {
        Intent intentObtainWebAppIntent = obtainWebAppIntent();
        if (intentObtainWebAppIntent != null) {
            boolean z = this.f5358G1;
            this.f5358G1 = intentObtainWebAppIntent.getBooleanExtra(IntentConst.IS_STREAM_APP, z) | z;
        }
        return this.f5358G1;
    }

    /* JADX INFO: renamed from: r */
    public boolean m5708r() {
        Logger.m5244d(Logger.AppMgr_TAG, this.f5480o + " onStop");
        IApp.IAppStatusListener iAppStatusListener = this.f5376P0;
        if (iAppStatusListener != null) {
            return iAppStatusListener.onStop();
        }
        return true;
    }

    /* JADX INFO: renamed from: s */
    public void m5709s() {
        this.f5420l1.clear();
        this.f5422m1.clear();
        Activity activity = this.f5466a;
        if (activity != null && (activity instanceof WebAppActivity)) {
            ((WebAppActivity) activity).onAppStop(this.f5480o);
        }
        Logger.m5244d(Logger.AppMgr_TAG, "webapp.onStoped");
        BaseInfo.s_Runing_App_Count--;
        callSysEventListener(ISysEventListener.SysEventType.onWebAppStop, this);
        m5674d();
        PermissionUtil.removeTempPermission(this.f5466a, this.f5480o);
        m5671b();
        deleteAppTemp();
        PermissionControler.unregisterRootPermission(this.f5480o);
        this.f5451y.m5638e(this);
        if (getIAppStatusListener() != null) {
            getIAppStatusListener().onStoped(false, null);
        }
        this.f5451y.processEvent(IMgr.MgrType.WindowMgr, 25, this);
        PrivacyManager.getInstance().unRegisterPrivacyAgreeAllListener();
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setAppDocPath(String str) {
        this.f5343B1 = PdrUtil.appendByDeviceRootDir(str);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setConfigProperty(String str, String str2) {
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_AUTOCLOSE)) {
            this.f5393Y = PdrUtil.parseBoolean(str2, this.f5393Y, false);
            return;
        }
        if (PdrUtil.isEquals(str, "commit")) {
            m5663a();
            return;
        }
        if (PdrUtil.isEquals(str, "timeout")) {
            this.f5397a0 = PdrUtil.parseInt(str2, this.f5397a0);
            return;
        }
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_DELAY)) {
            this.f5399b0 = PdrUtil.parseInt(str2, this.f5399b0);
            return;
        }
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_SPLASHSCREEN)) {
            this.f5389W = PdrUtil.parseBoolean(str2, this.f5389W, false);
            return;
        }
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_WAITING)) {
            this.f5391X = PdrUtil.parseBoolean(str2, this.f5391X, false);
            return;
        }
        if (PdrUtil.isEquals(str, "name")) {
            this.f5437t0 = str2;
            return;
        }
        if (PdrUtil.isEquals(str, "name")) {
            this.f5356G = str2;
            return;
        }
        if (PdrUtil.isEquals(str, "email")) {
            this.f5359H = str2;
            return;
        }
        if (PdrUtil.isEquals(str, "url")) {
            this.f5363J = str2;
            return;
        }
        if (PdrUtil.isEquals(str, "name")) {
            this.f5338A = str2;
            BaseInfo.sLastAppVersionName = str2;
            return;
        }
        if (PdrUtil.isEquals(str, "code")) {
            this.f5341B = str2;
            return;
        }
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_RUNMODE_LIBERATE)) {
            this.f5415j0 = PdrUtil.parseBoolean(str2, this.f5389W, false);
            return;
        }
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_H5PLUS)) {
            this.f5379R = PdrUtil.parseBoolean(str2, true, false);
            return;
        }
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_funSetUA)) {
            this.f5381S = PdrUtil.parseBoolean(str2, true, false);
            return;
        }
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_USER_AGENT)) {
            this.f5367L = str2;
            return;
        }
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_FULLSCREEN)) {
            this.f5474i = PdrUtil.parseBoolean(str2, this.f5474i, false);
            return;
        }
        if (PdrUtil.isEquals(str, "webcache_path")) {
            this.f5346C1 = str2;
            return;
        }
        if (PdrUtil.isEquals(str, "wap2app_running_mode")) {
            this.f5373O = PdrUtil.parseBoolean(str2, false, false);
            return;
        }
        if (PdrUtil.isEquals(str, IApp.ConfigProperty.CONFIG_LOADED_TIME)) {
            this.f5378Q0 = str2;
            return;
        }
        if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_BC)) {
            this.f5392X0 = str2;
            return;
        }
        if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_MODE)) {
            this.f5398a1 = str2;
            return;
        }
        if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_IMMERSED)) {
            this.f5400b1 = Boolean.valueOf(str2).booleanValue();
            return;
        }
        if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_LAUNCH_ISSTATUS)) {
            this.f5402c1 = Boolean.valueOf(str2).booleanValue();
            return;
        }
        if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_LAUNCH_STATUSBAR_COLOR)) {
            this.f5406e1 = str2;
            return;
        }
        if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_SECOND_ISATATUS)) {
            this.f5404d1 = Boolean.valueOf(str2).booleanValue();
            return;
        }
        if (PdrUtil.isEquals(str, AbsoluteConst.JSONKEY_STATUSBAR_SECOND_STATUSBAR_COLOR)) {
            this.f5408f1 = str2;
            return;
        }
        if (PdrUtil.isEquals(str, AbsoluteConst.UNIAPP_WEEX_JS_SERVICE)) {
            this.f5410g1 = Boolean.valueOf(str2).booleanValue();
            return;
        }
        if (PdrUtil.isEquals(str, AbsoluteConst.JSON_KEY_DEBUG_REFRESH)) {
            this.f5432r1 = str2;
        } else if (PdrUtil.isEquals(str, IApp.ConfigProperty.UNI_RESTART_TO_DIRECT)) {
            this.f5430q1 = Boolean.valueOf(str2).booleanValue();
        } else if (PdrUtil.isEquals(str, IntentConst.UNIMP_RUN_EXTRA_INFO)) {
            this.f5441u1 = str2;
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setDirectPage(String str) {
        this.f5424n1 = str;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setHideNavBarState(boolean z) {
        this.f5481p = z;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setIAppStatusListener(IApp.IAppStatusListener iAppStatusListener) {
        this.f5376P0 = iAppStatusListener;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setLaunchPageStateListener(IWebviewStateListener iWebviewStateListener) {
        this.f5444v1 = iWebviewStateListener;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setNeedRefreshApp(boolean z) {
        this.f5418k1 = z;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setQuitModel(int i) {
        this.f5435s1 = i;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setRuntimeArgs(String str) {
        if (PdrUtil.isEmpty(str)) {
            return;
        }
        this.f5350E = str;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setWebAppActivity(Activity activity) {
        this.f5466a = activity;
        mo5685a(activity);
    }

    /* JADX WARN: Removed duplicated region for block: B:44:0x0117 A[Catch: Exception -> 0x01b7, MalformedURLException -> 0x01bc, TryCatch #4 {MalformedURLException -> 0x01bc, Exception -> 0x01b7, blocks: (B:14:0x0057, B:16:0x0062, B:19:0x006a, B:21:0x0070, B:24:0x0077, B:27:0x00a6, B:29:0x00a9, B:31:0x00b7, B:42:0x0110, B:41:0x010d, B:46:0x011a, B:48:0x012d, B:50:0x0133, B:51:0x013b, B:52:0x0142, B:54:0x0152, B:56:0x0163, B:58:0x0171, B:59:0x0173, B:60:0x0175, B:62:0x017d, B:64:0x0185, B:66:0x018e, B:68:0x0196, B:69:0x019e, B:70:0x01ae, B:73:0x01b3, B:44:0x0117, B:34:0x00c0, B:38:0x00ed, B:35:0x00d7, B:37:0x00da), top: B:93:0x0057, inners: #0, #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:52:0x0142 A[Catch: JSONException -> 0x01b2, Exception -> 0x01b7, MalformedURLException -> 0x01bc, TryCatch #0 {JSONException -> 0x01b2, blocks: (B:48:0x012d, B:50:0x0133, B:51:0x013b, B:52:0x0142, B:54:0x0152, B:56:0x0163, B:58:0x0171, B:59:0x0173, B:60:0x0175, B:62:0x017d, B:64:0x0185, B:66:0x018e, B:68:0x0196, B:69:0x019e, B:70:0x01ae), top: B:90:0x012d, outer: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:54:0x0152 A[Catch: JSONException -> 0x01b2, Exception -> 0x01b7, MalformedURLException -> 0x01bc, TryCatch #0 {JSONException -> 0x01b2, blocks: (B:48:0x012d, B:50:0x0133, B:51:0x013b, B:52:0x0142, B:54:0x0152, B:56:0x0163, B:58:0x0171, B:59:0x0173, B:60:0x0175, B:62:0x017d, B:64:0x0185, B:66:0x018e, B:68:0x0196, B:69:0x019e, B:70:0x01ae), top: B:90:0x012d, outer: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:70:0x01ae A[Catch: JSONException -> 0x01b2, Exception -> 0x01b7, MalformedURLException -> 0x01bc, TRY_LEAVE, TryCatch #0 {JSONException -> 0x01b2, blocks: (B:48:0x012d, B:50:0x0133, B:51:0x013b, B:52:0x0142, B:54:0x0152, B:56:0x0163, B:58:0x0171, B:59:0x0173, B:60:0x0175, B:62:0x017d, B:64:0x0185, B:66:0x018e, B:68:0x0196, B:69:0x019e, B:70:0x01ae), top: B:90:0x012d, outer: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:90:0x012d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // io.dcloud.common.DHInterface.IApp
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void setWebAppIntent(Intent intent) {
        String str;
        JSONObject jSONObjectM5697d;
        JSONObject jSONObjectOptJSONObject;
        char c2 = 1;
        boolean booleanExtra = intent.getBooleanExtra(IntentConst.EXE_NEW_INTENT, true);
        if (booleanExtra || this.f5374O0 == null) {
            this.f5374O0 = new Intent(intent);
            if (TextUtils.isEmpty(this.f5437t0)) {
                this.f5437t0 = this.f5374O0.getStringExtra(IntentConst.NAME);
            }
            String stringExtra = this.f5374O0.getStringExtra(IntentConst.FIRST_WEB_URL);
            if (!TextUtils.equals(this.f5431r0, "__no__")) {
                this.f5431r0 = stringExtra;
            }
            String stringExtra2 = this.f5374O0.getStringExtra(IntentConst.DIRECT_PAGE);
            if (!TextUtils.isEmpty(stringExtra2)) {
                try {
                    URL url = new URL(stringExtra2);
                    String query = url.getQuery();
                    if (query != null) {
                        if (query.contains("webviewParameter") || query.contains("__html5plusWebviewParameter")) {
                            String str2 = query.contains("webviewParameter") ? "webviewParameter" : "__html5plusWebviewParameter";
                            this.f5424n1 = url.getProtocol() + "://" + url.getHost() + url.getPath();
                            String[] strArrSplit = query.split("&");
                            if (strArrSplit != null) {
                                int i = 0;
                                boolean z = true;
                                String strDecode = null;
                                while (i < strArrSplit.length) {
                                    String[] strArrSplit2 = strArrSplit[i].split("=");
                                    if (str2.equals(strArrSplit2[0])) {
                                        strDecode = URLDecoder.decode(strArrSplit2[c2]);
                                    } else {
                                        if (z) {
                                            try {
                                                this.f5424n1 += Operators.CONDITION_IF_STRING;
                                                z = false;
                                            } catch (Exception e2) {
                                                e2.printStackTrace();
                                            }
                                        } else if (i < strArrSplit.length) {
                                            this.f5424n1 += "&";
                                        }
                                        this.f5424n1 += strArrSplit2[0] + "=" + strArrSplit2[1];
                                    }
                                    i++;
                                    c2 = 1;
                                }
                                str = strDecode;
                            }
                            String str3 = this.f5424n1;
                            this.f5426o1 = str3;
                            this.f5374O0.putExtra(IntentConst.DIRECT_PAGE, str3);
                            jSONObjectM5697d = m5697d(this.f5424n1);
                            this.f5366K0 = jSONObjectM5697d;
                            if (jSONObjectM5697d != null) {
                                try {
                                    if (TextUtils.isEmpty(str)) {
                                        this.f5366K0 = new JSONObject();
                                    } else {
                                        this.f5366K0 = new JSONObject(str);
                                    }
                                    if (this.f5480o.equals(this.f5366K0.optString("webviewid"))) {
                                        m5675e();
                                    } else {
                                        if (!new File(m5684a(BaseInfo.sConfigXML)).exists()) {
                                            String strOptString = this.f5366K0.optString(IApp.ConfigProperty.CONFIG_LAUNCH_PATH);
                                            if (TextUtils.isEmpty(strOptString)) {
                                                strOptString = this.f5424n1;
                                            }
                                            this.f5421m0 = strOptString;
                                        }
                                        if (this.f5366K0.has(AbsoluteConst.JSONKEY_STATUSBAR) && (jSONObjectOptJSONObject = this.f5366K0.optJSONObject(AbsoluteConst.JSONKEY_STATUSBAR)) != null && jSONObjectOptJSONObject.optBoolean(AbsoluteConst.JSONKEY_STATUSBAR_IMMERSED, true)) {
                                            this.f5402c1 = true;
                                            if (jSONObjectOptJSONObject.has("background")) {
                                                this.f5406e1 = jSONObjectOptJSONObject.optString("background", this.f5392X0);
                                            }
                                        }
                                        this.f5374O0.removeExtra(IntentConst.DIRECT_PAGE);
                                        this.f5364J0 = this.f5366K0.optJSONObject("titleNView");
                                    }
                                } catch (JSONException e3) {
                                    e3.printStackTrace();
                                }
                            } else if (this.f5480o.equals(this.f5366K0.optString("webviewid"))) {
                            }
                        } else {
                            this.f5424n1 = stringExtra2;
                        }
                        str = null;
                        String str32 = this.f5424n1;
                        this.f5426o1 = str32;
                        this.f5374O0.putExtra(IntentConst.DIRECT_PAGE, str32);
                        jSONObjectM5697d = m5697d(this.f5424n1);
                        this.f5366K0 = jSONObjectM5697d;
                        if (jSONObjectM5697d != null) {
                        }
                    }
                } catch (MalformedURLException e4) {
                    e4.printStackTrace();
                } catch (Exception e5) {
                    e5.printStackTrace();
                }
            }
        }
        if (m5707q() && BaseInfo.isWap2AppAppid(this.f5480o) && !booleanExtra && intent.getBooleanExtra(IntentConst.WEBAPP_ACTIVITY_JUST_DOWNLOAD, false) && this.f5349D1) {
            this.f5451y.processEvent(IMgr.MgrType.WindowMgr, 50, this);
            this.f5349D1 = false;
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String shortcutQuit() {
        return this.f5456z1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.dcloud.common.DHInterface.IApp
    public void showSplash() {
        Activity activity = getActivity();
        if (activity instanceof IOnCreateSplashView) {
            activity.setIntent(this.f5374O0);
            ((IOnCreateSplashView) activity).onCreateSplash(activity);
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean startFromShortCut() {
        return this.f5453y1;
    }

    /* JADX INFO: renamed from: t */
    void m5710t() {
        PermissionControler.registerPermission(this.f5480o, this.f5342B0);
    }

    public String toString() {
        return this.f5437t0 + Operators.SUB + this.f5480o + Operators.SUB + super.toString();
    }

    /* JADX INFO: renamed from: u */
    public void m5711u() {
        m5693b(false);
        setStatus((byte) 1);
        AppStatus.setAppStatus(this.f5480o, 0);
        this.f5451y.processEvent(IMgr.MgrType.FeatureMgr, 3, this.f5480o);
        Logger.m5244d(Logger.AppMgr_TAG, this.f5480o + " will active change to unrunning");
        this.f5451y.processEvent(null, 0, this);
        WebViewFactory.sUsePermissionWebviews.clear();
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void updateDirectPage(String str) {
        if (TextUtils.isEmpty(str)) {
            str = this.f5424n1;
        }
        JSONObject jSONObjectM5697d = m5697d(str);
        if (jSONObjectM5697d != null) {
            this.f5366K0 = jSONObjectM5697d;
            if (jSONObjectM5697d != null) {
                m5675e();
                this.f5451y.processEvent(IMgr.MgrType.WindowMgr, 48, this);
            }
        }
    }

    /* JADX INFO: renamed from: v */
    public String m5712v() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("appid", this.f5480o);
            jSONObject.put("version", this.f5338A);
            jSONObject.put("name", this.f5437t0);
            jSONObject.put("versionCode", this.f5341B);
            jSONObject.put("description", this.f5353F);
            jSONObject.put("author", this.f5356G);
            jSONObject.put("email", this.f5359H);
            jSONObject.put(IApp.ConfigProperty.CONFIG_LICENSE, this.f5361I);
            jSONObject.put("licensehref", this.f5363J);
            jSONObject.put(IApp.ConfigProperty.CONFIG_FEATURES, new JSONArray((Collection) this.f5342B0));
        } catch (JSONException e2) {
            e2.printStackTrace();
        }
        return jSONObject.toString();
    }

    /* JADX INFO: renamed from: w */
    void m5713w() {
        m5693b(true);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public boolean callSysEventListener(ISysEventListener.SysEventType sysEventType, Object obj) {
        HashMap<ISysEventListener.SysEventType, ArrayList<ISysEventListener>> map = this.f5345C0;
        boolean zOnExecute = false;
        if (map == null) {
            return false;
        }
        ArrayList<ISysEventListener> arrayList = map.get(sysEventType);
        ArrayList<ISysEventListener> arrayList2 = this.f5345C0.get(ISysEventListener.SysEventType.AllSystemEvent);
        ArrayList arrayList3 = new ArrayList();
        if (arrayList != null) {
            arrayList3.addAll(arrayList);
        }
        if (arrayList2 != null) {
            arrayList3.addAll(arrayList2);
        }
        for (int size = arrayList3.size() - 1; size >= 0; size--) {
            ISysEventListener iSysEventListener = (ISysEventListener) arrayList3.get(size);
            if (m5667a(iSysEventListener, sysEventType) && (zOnExecute || iSysEventListener.onExecute(sysEventType, obj)) && !m5666a(sysEventType)) {
                break;
            }
        }
        return zOnExecute;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void checkOrLoadlaunchWebview() {
        C2055a c2055a = this.f5451y;
        if (c2055a != null) {
            AdaFrameView adaFrameView = (AdaFrameView) c2055a.processEvent(IMgr.MgrType.WindowMgr, 46, obtainAppId());
            Logger.m5244d("Direct_page", "checkOrLoadlaunchWebview " + manifestBeParsed() + ";adaFrameView=" + adaFrameView);
            this.f5447w1 = manifestBeParsed() ^ true;
            if (adaFrameView == null || !manifestBeParsed()) {
                return;
            }
            adaFrameView.obtainWebView().checkIfNeedLoadOriginalUrl();
        }
    }

    /* JADX INFO: renamed from: d */
    JSONObject m5697d(String str) {
        if (this.f5450x1 == null) {
            m5703m();
        }
        if (this.f5450x1 == null || TextUtils.isEmpty(str)) {
            return null;
        }
        return PdrUtil.getSitemapParameters(this.f5450x1, obtainAppId(), str);
    }

    @Override // io.dcloud.common.DHInterface.ISysEventListener
    public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
        byte b2 = this.f5439u;
        if (b2 == 3) {
            return callSysEventListener(sysEventType, obj);
        }
        if (b2 == 1 && (sysEventType == ISysEventListener.SysEventType.onWebAppStop || sysEventType == ISysEventListener.SysEventType.onStop)) {
            m5709s();
        }
        return false;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void registerSysEventListener(ISysEventListener iSysEventListener, ISysEventListener.SysEventType sysEventType) {
        if (this.f5345C0 == null) {
            this.f5345C0 = new HashMap<>(1);
        }
        ArrayList<ISysEventListener> arrayList = this.f5345C0.get(sysEventType);
        if (arrayList == null) {
            arrayList = new ArrayList<>();
            this.f5345C0.put(sysEventType, arrayList);
        }
        arrayList.add(iSysEventListener);
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setAppDataPath(String str) {
        if (this.f5387V == 1) {
            if (str.startsWith(BaseInfo.sBaseResAppsPath)) {
                this.f5417k0 = str;
                return;
            }
            this.f5417k0 = BaseInfo.sBaseResAppsPath + this.f5480o + "/" + BaseInfo.APP_WWW_FS_DIR;
            return;
        }
        if (new File(str).exists()) {
            this.f5417k0 = str;
            return;
        }
        if (str.startsWith(DeviceInfo.sCacheRootDir)) {
            this.f5417k0 = str;
            return;
        }
        this.f5417k0 = DeviceInfo.sCacheRootDir + "/" + str;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void unregisterSysEventListener(ISysEventListener iSysEventListener, ISysEventListener.SysEventType sysEventType) {
        ArrayList<ISysEventListener> arrayList;
        HashMap<ISysEventListener.SysEventType, ArrayList<ISysEventListener>> map = this.f5345C0;
        if (map == null || (arrayList = map.get(sysEventType)) == null) {
            return;
        }
        arrayList.remove(iSysEventListener);
        if (arrayList.isEmpty()) {
            this.f5345C0.remove(sysEventType);
        }
    }

    /* JADX INFO: renamed from: e */
    private void m5675e() {
        JSONObject jSONObject = this.f5366K0;
        if (jSONObject != null) {
            try {
                String strOptString = jSONObject.optString("webviewid");
                if (TextUtils.isEmpty(strOptString)) {
                    this.f5366K0.put("webviewid", IntentConst.DIRECT_PAGE);
                }
                if (this.f5480o.equals(strOptString)) {
                    this.f5364J0 = this.f5366K0.optJSONObject("titleNView");
                    return;
                }
                JSONObject jSONObjectOptJSONObject = this.f5366K0.has("titleNView") ? this.f5366K0.optJSONObject("titleNView") : null;
                if (jSONObjectOptJSONObject == null) {
                    jSONObjectOptJSONObject = new JSONObject();
                    this.f5366K0.put("titleNView", jSONObjectOptJSONObject);
                }
                jSONObjectOptJSONObject.put("autoBackButton", true);
                if (jSONObjectOptJSONObject.has("homeButton")) {
                    return;
                }
                jSONObjectOptJSONObject.put("homeButton", true);
            } catch (JSONException e2) {
                e2.printStackTrace();
            }
        }
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public void setStatus(byte b2) {
        this.f5439u = b2;
        if (b2 == 3) {
            this.f5412h1 = System.currentTimeMillis();
        }
    }

    /* JADX INFO: renamed from: g */
    public void m5699g() {
        ArrayList<String> arrayList = this.f5342B0;
        if (arrayList != null) {
            arrayList.clear();
            this.f5342B0 = null;
        }
        HashMap<ISysEventListener.SysEventType, ArrayList<ISysEventListener>> map = this.f5345C0;
        if (map != null) {
            map.clear();
            this.f5345C0 = null;
        }
        this.f5438t1.removeData(this.f5480o);
        this.f5451y = null;
        this.f5436t = null;
        this.f5410g1 = false;
    }

    /* JADX WARN: Removed duplicated region for block: B:289:0x0656  */
    /* JADX WARN: Removed duplicated region for block: B:296:0x06a3  */
    /* JADX WARN: Removed duplicated region for block: B:300:0x06c5  */
    /* JADX WARN: Removed duplicated region for block: B:301:0x06dd  */
    /* JADX WARN: Removed duplicated region for block: B:305:0x06f5  */
    /* JADX WARN: Removed duplicated region for block: B:312:0x0742  */
    /* JADX WARN: Removed duplicated region for block: B:315:0x0768  */
    /* JADX WARN: Removed duplicated region for block: B:316:0x0784  */
    /* JADX WARN: Removed duplicated region for block: B:357:0x08ab  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    boolean m5688a(InputStream inputStream, String str, JSONObject jSONObject) {
        String strHandleEncryption;
        boolean z;
        boolean z2;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        boolean z3;
        boolean z4;
        String str7;
        String str8;
        Context context;
        JSONObject jSONObject2;
        String str9;
        String str10;
        JSONObject jSONObject3;
        JSONObject jSONObject4;
        JSONObject jSONObject5;
        boolean z5;
        boolean z6;
        JSONObject jSONObject6;
        String strOptString;
        JSONObject jSONObject7;
        String str11;
        boolean zIsEquals;
        JSONObject jSONObject8;
        boolean z7;
        boolean z8;
        String string;
        String str12;
        String str13;
        String str14;
        boolean z9;
        boolean z10;
        int i;
        int i2;
        boolean z11;
        boolean z12;
        JSONObject jSONObjectOptJSONObject;
        String str15;
        boolean z13;
        String str16;
        boolean z14;
        boolean z15;
        boolean z16;
        boolean z17;
        boolean z18;
        boolean z19;
        JSONArray jSONArrayNames;
        boolean z20;
        boolean z21;
        JSONObject jSONObject9;
        boolean z22;
        boolean z23;
        boolean z24;
        int i3;
        int i4;
        StringBuilder sb;
        int iM5701j;
        JSONObject jSONObject10;
        JSONArray jSONArray;
        JSONArray jSONArray2;
        JSONObject jSONObject11;
        JSONObject jSONObject12;
        String strOptString2;
        String str17;
        JSONObject jSONObject13;
        Context context2;
        InputStream unicodeInputStream = inputStream;
        String str18 = str;
        this.f5416j1 = false;
        C2061g c2061g = this.f5433s;
        boolean z25 = c2061g != null && c2061g.f5488d;
        this.f5422m1.addAll(AppStreamUtil.AppStreamSchemeWhiteDefaultList);
        Context activity = getActivity();
        if (activity == null) {
            activity = DeviceInfo.sApplicationContext;
        }
        if (unicodeInputStream != null) {
            try {
                if (!this.f5482q) {
                    unicodeInputStream = new UnicodeInputStream(unicodeInputStream, Charset.defaultCharset().name());
                }
                byte[] bytes = IOUtil.getBytes(unicodeInputStream);
                strHandleEncryption = this.f5438t1.handleEncryption(activity, bytes);
                if (strHandleEncryption != null) {
                    this.f5386U0 = true;
                } else {
                    this.f5386U0 = false;
                    strHandleEncryption = new String(bytes);
                }
            } catch (IOException e2) {
                e2.printStackTrace();
                Logger.m5246e("parseConfig error=" + e2.getMessage());
                strHandleEncryption = "";
            }
        } else {
            strHandleEncryption = "";
        }
        if (this.f5386U0 && z25 && BaseInfo.SyncDebug && !BaseInfo.isBase(activity) && z25) {
            c2061g.f5485a = true;
            c2061g.f5486b = DOMException.toJSON(DOMException.CODE_BASE_DEBUG_WGT_INSTALL_ERROR_MALFORMED, DOMException.MSG_BASE_DEBUG_WGT_INSTALL_NOT_CONFUSION);
            return false;
        }
        try {
            JSONObject jSONObject14 = new JSONObject(strHandleEncryption);
            JSONObject jSONObject15 = JSONUtil.getJSONObject(jSONObject14, "version");
            String string2 = JSONUtil.getString(jSONObject15, "name");
            String string3 = JSONUtil.getString(jSONObject15, "code");
            BaseInfo.sLastAppVersionName = string2;
            String str19 = this.f5427p0;
            String appSignatureSHA1 = LoadAppUtils.getAppSignatureSHA1(activity);
            if (z25) {
                z = jSONObject != null ? Boolean.parseBoolean(JSONUtil.getString(jSONObject, AbsoluteConst.INSTALL_OPTIONS_FORCE)) : false;
                if (!z && !TextUtils.isEmpty(this.f5338A) && !BaseInfo.BaseAppInfo.compareVersion(string2, this.f5338A)) {
                    if (c2061g.f5487c) {
                        c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGTU_WWW_MANIFEST_VERSION_NOT_MATCH, DOMException.MSG_RUNTIME_WGTU_WWW_MANIFEST_VERSION_NOT_MATCH);
                    } else {
                        c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGT_MANIFEST_VERSION_NOT_MATCH, DOMException.MSG_RUNTIME_WGT_MANIFEST_VERSION_NOT_MATCH);
                    }
                    c2061g.f5485a = true;
                    return false;
                }
            } else {
                z = false;
            }
            String string4 = JSONUtil.getString(jSONObject14, "id");
            BaseInfo.sCurrentAppOriginalAppid = string4;
            if (BaseInfo.ISDEBUG && (context2 = DeviceInfo.sApplicationContext) != null && BaseInfo.isBase(context2)) {
                z2 = true;
            } else {
                z2 = PdrUtil.isEquals(str18, string4) && PdrUtil.isEquals(this.f5480o, string4);
                if (!z2) {
                    c2061g.f5485a = true;
                    if (c2061g.f5487c) {
                        c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGTU_WWW_MANIFEST_ERROR_MALFORMED, DOMException.MSG_RUNTIME_WGTU_WWW_MANIFEST_APPID_NOT_MATCH);
                    } else {
                        c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGT_MANIFEST_APPID_NOT_MATCH, DOMException.MSG_RUNTIME_WGT_MANIFEST_APPID_NOT_MATCH);
                    }
                    Log.e("Appmgr", "appid config is wrong pExpectAppid=" + str18 + ";appid=" + string4);
                    return false;
                }
                str18 = string4;
            }
            String string5 = JSONUtil.getString(jSONObject14, "name");
            boolean z26 = z2;
            if (C2068g.m5768c()) {
                str2 = string5;
                str3 = string4;
                str4 = str19;
            } else {
                StringBuilder sb2 = new StringBuilder();
                sb2.append(appSignatureSHA1);
                str4 = str19;
                str2 = string5;
                str3 = string4;
                sb2.append(getConfusionMgr().decodeString(getConfusionMgr().getS5DS(), true, 60));
                appSignatureSHA1 = sb2.toString();
            }
            String str20 = appSignatureSHA1;
            String string6 = JSONUtil.getString(jSONObject14, "description");
            JSONObject jSONObject16 = JSONUtil.getJSONObject(jSONObject14, IApp.ConfigProperty.CONFIG_DEVELOPER);
            String string7 = JSONUtil.getString(jSONObject16, "name");
            String string8 = JSONUtil.getString(jSONObject16, "email");
            JSONUtil.getString(jSONObject16, "url");
            JSONObject jSONObject17 = JSONUtil.getJSONObject(jSONObject14, IApp.ConfigProperty.CONFIG_LICENSE);
            String string9 = JSONUtil.getString(jSONObject17, "url");
            JSONUtil.getString(jSONObject17, "description");
            String string10 = JSONUtil.getString(jSONObject14, IApp.ConfigProperty.CONFIG_LAUNCH_PATH);
            String string11 = JSONUtil.getString(jSONObject14, IApp.ConfigProperty.CONFIG_LAUNCH_PATH_W2A);
            boolean z27 = this.f5416j1 || !(TextUtils.isEmpty(this.f5419l0) || TextUtils.equals(string10, this.f5419l0));
            this.f5416j1 = z27;
            this.f5416j1 = z27 || !(TextUtils.isEmpty(this.f5423n0) || TextUtils.equals(string11, this.f5423n0));
            String string12 = JSONUtil.getString(jSONObject14, IApp.ConfigProperty.CONFIG_BASEURL);
            boolean z28 = !PdrUtil.isEmpty(this.f5434s0);
            JSONObject jSONObject18 = JSONUtil.getJSONObject(jSONObject14, IApp.ConfigProperty.CONFIG_PLUS);
            if (jSONObject18.has(IApp.ConfigProperty.CONFIG_CONFUSION)) {
                str6 = string10;
                JSONObject jSONObject19 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_CONFUSION);
                if (jSONObject19 == null) {
                    str5 = string6;
                    if (jSONObject18.optString(IApp.ConfigProperty.CONFIG_CONFUSION).startsWith("BQ81KwABAA")) {
                        this.f5386U0 = true;
                        this.f5388V0 = true;
                    }
                    if (this.f5438t1.recordEncryptionV3Resources(this.f5480o, jSONObject18.optString(IApp.ConfigProperty.CONFIG_CONFUSION))) {
                        this.f5386U0 = true;
                        this.f5388V0 = true;
                    }
                } else {
                    str5 = string6;
                    if (this.f5386U0) {
                        this.f5438t1.recordEncryptionResources(this.f5480o, jSONObject19);
                    }
                }
            } else {
                str5 = string6;
                str6 = string10;
            }
            PermissionUtil.isCheckPermissionDisabled = JSONUtil.getBoolean(jSONObject18, "checkPermissionDenied");
            JSONObject jSONObject20 = JSONUtil.getJSONObject(jSONObject18, AbsoluteConst.UNI_TABBAR_KEY);
            JSONObject jSONObject21 = JSONUtil.getJSONObject(jSONObject18, AbsoluteConst.JSONKEY_STATUSBAR);
            String strOptString3 = "none";
            if (jSONObject21 != null) {
                if (jSONObject21.has("background")) {
                    str7 = string2;
                    String strOptString4 = jSONObject21.optString("background");
                    if (!PdrUtil.isEmpty(strOptString4)) {
                        this.f5392X0 = strOptString4;
                    }
                } else {
                    str7 = string2;
                }
                if (jSONObject21.has("style")) {
                    z3 = z;
                    this.f5398a1 = jSONObject21.optString("style", this.f5398a1);
                } else {
                    z3 = z;
                }
                if (jSONObject21.has(AbsoluteConst.JSONKEY_STATUSBAR_IMMERSED)) {
                    String strOptString5 = jSONObject21.optString(AbsoluteConst.JSONKEY_STATUSBAR_IMMERSED);
                    this.f5479n = strOptString5;
                    z4 = z25;
                    if (strOptString5.equals("supportedDevice") || this.f5479n.equals("suggestedDevice")) {
                        this.f5400b1 = true;
                    } else if (this.f5479n.equals("none")) {
                        this.f5400b1 = false;
                    } else {
                        this.f5400b1 = jSONObject21.optBoolean(AbsoluteConst.JSONKEY_STATUSBAR_IMMERSED, this.f5400b1);
                    }
                } else {
                    z4 = z25;
                }
            } else {
                z3 = z;
                z4 = z25;
                str7 = string2;
            }
            JSONObject jSONObject22 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_LAUNCHWEBVIEW);
            String strOptString6 = null;
            if (jSONObject22 != null) {
                JSONObject jSONObject23 = JSONUtil.getJSONObject(jSONObject22, IApp.ConfigProperty.CONFIG_OVERRIDEURL);
                JSONArray jSONArray3 = JSONUtil.getJSONArray(jSONObject22, IApp.ConfigProperty.CONFIG_OVERRIDE_RESOURCE);
                str8 = str20;
                if (jSONArray3 != null) {
                    jSONObject11 = new JSONObject();
                    context = activity;
                    try {
                        jSONObject11.put(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT, jSONArray3);
                    } catch (JSONException e3) {
                        e3.printStackTrace();
                    }
                } else {
                    context = activity;
                    jSONObject11 = null;
                }
                boolean zOptBoolean = jSONObject22.optBoolean("injection", this.f5414i1);
                String strOptString7 = jSONObject22.optString("plusrequire", "normal");
                if (jSONObject22.has("titleNView")) {
                    jSONObject12 = JSONUtil.getJSONObject(jSONObject22, "titleNView");
                } else {
                    jSONObject12 = jSONObject22.has("navigationbar") ? JSONUtil.getJSONObject(jSONObject22, "navigationbar") : null;
                }
                if (jSONObject22.has("replacewebapi")) {
                    jSONObject5 = jSONObject12;
                    JSONObject jSONObjectOptJSONObject2 = jSONObject22.optJSONObject("replacewebapi");
                    if (jSONObjectOptJSONObject2 != null && jSONObjectOptJSONObject2.has("geolocation")) {
                        strOptString2 = jSONObjectOptJSONObject2.optString("geolocation", "none");
                        str17 = strOptString2;
                    }
                    str17 = "none";
                } else {
                    jSONObject5 = jSONObject12;
                    if (jSONObject22.has("geolocation")) {
                        strOptString2 = jSONObject22.optString("geolocation", "none");
                        str17 = strOptString2;
                    }
                    str17 = "none";
                }
                if (this.f5400b1 && jSONObject22.has(AbsoluteConst.JSONKEY_STATUSBAR)) {
                    JSONObject jSONObject24 = jSONObject11;
                    this.f5402c1 = true;
                    JSONObject jSONObjectOptJSONObject3 = jSONObject22.optJSONObject(AbsoluteConst.JSONKEY_STATUSBAR);
                    if (jSONObjectOptJSONObject3 == null || !jSONObjectOptJSONObject3.has("background")) {
                        jSONObject13 = jSONObject24;
                    } else {
                        jSONObject13 = jSONObject24;
                        this.f5406e1 = jSONObjectOptJSONObject3.optString("background", this.f5392X0);
                    }
                } else {
                    jSONObject13 = jSONObject11;
                }
                jSONObject3 = jSONObject23;
                z5 = zOptBoolean;
                str9 = str17;
                jSONObject2 = jSONObject22;
                str10 = strOptString7;
                jSONObject4 = jSONObject13;
            } else {
                str8 = str20;
                context = activity;
                jSONObject2 = jSONObject22;
                str9 = "none";
                str10 = "normal";
                jSONObject3 = null;
                jSONObject4 = null;
                jSONObject5 = null;
                z5 = true;
            }
            if (jSONObject18.has("appWhitelist")) {
                JSONArray jSONArrayOptJSONArray = jSONObject18.optJSONArray("appWhitelist");
                z6 = z5;
                jSONObject6 = jSONObject4;
                int i5 = 0;
                while (i5 < jSONArrayOptJSONArray.length()) {
                    String strOptString8 = jSONArrayOptJSONArray.optString(i5);
                    if (TextUtils.isEmpty(strOptString8)) {
                        jSONArray2 = jSONArrayOptJSONArray;
                    } else {
                        jSONArray2 = jSONArrayOptJSONArray;
                        if (!this.f5420l1.contains(strOptString8)) {
                            this.f5420l1.add(strOptString8);
                        }
                    }
                    i5++;
                    jSONArrayOptJSONArray = jSONArray2;
                }
            } else {
                z6 = z5;
                jSONObject6 = jSONObject4;
            }
            if (jSONObject18.has("schemeWhitelist")) {
                JSONArray jSONArrayOptJSONArray2 = jSONObject18.optJSONArray("schemeWhitelist");
                int i6 = 0;
                while (i6 < jSONArrayOptJSONArray2.length()) {
                    String strOptString9 = jSONArrayOptJSONArray2.optString(i6);
                    if (TextUtils.isEmpty(strOptString9)) {
                        jSONArray = jSONArrayOptJSONArray2;
                    } else {
                        jSONArray = jSONArrayOptJSONArray2;
                        if (!this.f5422m1.contains(strOptString9)) {
                            this.f5422m1.add(strOptString9);
                        }
                    }
                    i6++;
                    jSONArrayOptJSONArray2 = jSONArray;
                }
            }
            JSONObject jSONObject25 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_SECONDWEBVIEW);
            if (jSONObject25 != null) {
                strOptString = jSONObject25.optString("plusrequire", "normal");
                if (jSONObject25.has("replacewebapi")) {
                    JSONObject jSONObjectOptJSONObject4 = jSONObject25.optJSONObject("replacewebapi");
                    if (jSONObjectOptJSONObject4 != null && jSONObjectOptJSONObject4.has("geolocation")) {
                        strOptString3 = jSONObjectOptJSONObject4.optString("geolocation", "none");
                    }
                } else if (jSONObject25.has("geolocation")) {
                    strOptString3 = jSONObject25.optString("geolocation", "none");
                }
                if (this.f5400b1 && jSONObject25.has(AbsoluteConst.JSONKEY_STATUSBAR)) {
                    this.f5404d1 = true;
                    JSONObject jSONObjectOptJSONObject5 = jSONObject25.optJSONObject(AbsoluteConst.JSONKEY_STATUSBAR);
                    if (jSONObjectOptJSONObject5 != null && jSONObjectOptJSONObject5.has("background")) {
                        this.f5408f1 = jSONObjectOptJSONObject5.optString("background", this.f5392X0);
                    }
                }
            } else {
                strOptString = "normal";
            }
            if (BaseInfo.isBase(this.f5451y.getContext())) {
                this.f5380R0 = JSONUtil.getString(jSONObject18, IApp.ConfigProperty.CONFIG_RAM_CACHE_MODE);
            }
            this.f5384T0 = jSONObject18.optBoolean(AbsoluteConst.JSON_KEY_HARDWARE_ACCELERATED, MobilePhoneModel.checkPhoneBanAcceleration(Build.BRAND) || (BaseInfo.isWap2AppAppid(this.f5480o) && m5707q()));
            this.f5382S0 = jSONObject18.optString("popGesture", this.f5382S0);
            JSONObject jSONObject26 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_CACHE);
            if (jSONObject26 != null) {
                String string13 = JSONUtil.getString(jSONObject26, "mode");
                if (TextUtils.isEmpty(string13)) {
                    string13 = this.f5390W0;
                }
                this.f5390W0 = string13;
            }
            JSONObject jSONObject27 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_CERS);
            boolean z29 = PdrUtil.parseBoolean(JSONUtil.getString(jSONObject27, IApp.ConfigProperty.CONFIG_CRASH), this.f5369M, false);
            boolean z30 = PdrUtil.parseBoolean(JSONUtil.getString(jSONObject27, IApp.ConfigProperty.CONFIG_JSERROR), this.f5371N, false);
            JSONObject jSONObjectOptJSONObject6 = jSONObject18.optJSONObject("compatible");
            String str21 = strOptString3;
            if (jSONObjectOptJSONObject6 != null && jSONObject18.has("uni-app")) {
                JSONObject jSONObjectOptJSONObject7 = jSONObject18.optJSONObject("uni-app");
                if (!m5668a(jSONObjectOptJSONObject7, c2061g)) {
                    return false;
                }
                str11 = strOptString;
                this.f5482q = true;
                this.f5455z0 = AbsoluteConst.UNI_V3;
                jSONObject7 = jSONObject25;
                this.f5452y0 = jSONObjectOptJSONObject6.optBoolean("ignoreVersion", false);
                String strOptString10 = jSONObjectOptJSONObject6.optString("compilerVersion");
                this.f5446w0 = jSONObjectOptJSONObject6.optString("runtimeVersion");
                this.f5440u0 = jSONObjectOptJSONObject7.optString("compilerVersion");
                this.f5339A0 = jSONObjectOptJSONObject7.optString(AbsoluteConst.NVUE_LAUNCH_MODE, "normal");
                if (!PdrUtil.isEmpty(strOptString10) && strOptString10.trim().equals(this.f5440u0)) {
                    this.f5449x0 = false;
                }
            } else {
                jSONObject7 = jSONObject25;
                str11 = strOptString;
                if (jSONObject18.has("uni-app")) {
                    JSONObject jSONObjectOptJSONObject8 = jSONObject18.optJSONObject("uni-app");
                    if (!m5668a(jSONObjectOptJSONObject8, c2061g)) {
                        return false;
                    }
                    this.f5482q = true;
                    this.f5440u0 = jSONObjectOptJSONObject8.optString("compilerVersion");
                    this.f5455z0 = AbsoluteConst.UNI_V3;
                    this.f5443v0 = jSONObjectOptJSONObject8.optJSONObject("nvue");
                    this.f5339A0 = jSONObjectOptJSONObject8.optString(AbsoluteConst.NVUE_LAUNCH_MODE, "normal");
                } else {
                    this.f5482q = false;
                }
            }
            if (SDK.isUniMPSDK()) {
                zIsEquals = true;
            } else {
                String string14 = JSONUtil.getString(jSONObject18, IApp.ConfigProperty.CONFIG_RUNMODE);
                if (TextUtils.isEmpty(string14) && this.f5482q) {
                    string14 = IApp.ConfigProperty.CONFIG_RUNMODE_LIBERATE;
                }
                zIsEquals = PdrUtil.isEquals(string14, IApp.ConfigProperty.CONFIG_RUNMODE_LIBERATE);
            }
            JSONObject jSONObject28 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_USER_AGENT);
            String string15 = JSONUtil.getString(jSONObject28, "value");
            boolean z31 = PdrUtil.parseBoolean(JSONUtil.getString(jSONObject28, IApp.ConfigProperty.CONFIG_CONCATENATE), this.f5377Q, false);
            JSONObject jSONObject29 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_USER_AGENT_ANDROID);
            String string16 = JSONUtil.getString(jSONObject29, "value");
            boolean z32 = PdrUtil.parseBoolean(JSONUtil.getString(jSONObject29, IApp.ConfigProperty.CONFIG_CONCATENATE), z31, false);
            String str22 = !PdrUtil.isEmpty(string16) ? string16 : string15;
            JSONObject jSONObject30 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_SPLASHSCREEN);
            if (jSONObject30 != null) {
                SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(getActivity(), "pdr");
                StringBuilder sb3 = new StringBuilder();
                jSONObject8 = jSONObject3;
                sb3.append(this.f5480o);
                sb3.append(C1955SP.UPDATE_SPLASH_AUTOCLOSE);
                if (orCreateBundle.contains(sb3.toString())) {
                    z22 = orCreateBundle.getBoolean(this.f5480o + C1955SP.UPDATE_SPLASH_AUTOCLOSE, true);
                } else if (!JSONUtil.isNull(jSONObject30, IApp.ConfigProperty.CONFIG_AUTOCLOSE)) {
                    z22 = Boolean.parseBoolean(String.valueOf(JSONUtil.getString(jSONObject30, IApp.ConfigProperty.CONFIG_AUTOCLOSE)));
                } else {
                    z22 = false;
                    z23 = true;
                    if (z23) {
                        z8 = z32;
                        z24 = z23;
                    } else {
                        z24 = z23;
                        StringBuilder sb4 = new StringBuilder();
                        z8 = z32;
                        sb4.append(this.f5480o);
                        sb4.append(C1955SP.UPDATE_SPLASH_DELAY);
                        if (orCreateBundle.contains(sb4.toString())) {
                            i3 = orCreateBundle.getInt(this.f5480o + C1955SP.UPDATE_SPLASH_DELAY, 0);
                        } else if (!JSONUtil.isNull(jSONObject30, IApp.ConfigProperty.CONFIG_DELAY)) {
                            i3 = PdrUtil.parseInt(JSONUtil.getString(jSONObject30, IApp.ConfigProperty.CONFIG_DELAY), this.f5399b0);
                        }
                        i4 = i3;
                        sb = new StringBuilder();
                        z7 = zIsEquals;
                        sb.append(this.f5480o);
                        sb.append(C1955SP.UPDATE_SPLASH_AUTOCLOSE_W2A);
                        if (orCreateBundle.contains(sb.toString())) {
                            z22 = orCreateBundle.getBoolean(this.f5480o + C1955SP.UPDATE_SPLASH_AUTOCLOSE_W2A, z22);
                        } else if (!JSONUtil.isNull(jSONObject30, IApp.ConfigProperty.CONFIG_AUTOCLOSE_W2A)) {
                            z22 = Boolean.parseBoolean(String.valueOf(JSONUtil.getString(jSONObject30, IApp.ConfigProperty.CONFIG_AUTOCLOSE_W2A)));
                        }
                        if (z22) {
                            if (orCreateBundle.contains(this.f5480o + C1955SP.UPDATE_SPLASH_DELAY_W2A)) {
                                i3 = orCreateBundle.getInt(this.f5480o + C1955SP.UPDATE_SPLASH_DELAY_W2A, i3);
                            } else if (!JSONUtil.isNull(jSONObject30, IApp.ConfigProperty.CONFIG_DELAY_W2A)) {
                                i3 = PdrUtil.parseInt(JSONUtil.getString(jSONObject30, IApp.ConfigProperty.CONFIG_DELAY_W2A), this.f5401c0);
                            }
                            iM5701j = (int) (i3 + m5701j());
                        } else {
                            iM5701j = i3;
                        }
                        boolean z33 = PdrUtil.parseBoolean(JSONUtil.getString(jSONObject30, IApp.ConfigProperty.CONFIG_WAITING), this.f5391X, false);
                        string = JSONUtil.getString(jSONObject30, "event");
                        boolean z34 = z22;
                        String strOptString11 = jSONObject30.optString(IApp.ConfigProperty.CONFIG_TARGET, "default");
                        jSONObject10 = JSONUtil.getJSONObject(jSONObject30, "ads");
                        if (jSONObject10 != null) {
                            String strOptString12 = jSONObject10.optString("background", "#ffffff");
                            String strOptString13 = jSONObject10.optString("image", "");
                            z12 = z33;
                            i2 = i4;
                            z10 = true;
                            str13 = strOptString12;
                            z11 = z24;
                            str12 = strOptString13;
                            i = iM5701j;
                            z9 = z34;
                            str14 = strOptString11;
                        } else {
                            i = iM5701j;
                            z12 = z33;
                            z11 = z24;
                            i2 = i4;
                            z9 = z34;
                            z10 = true;
                            str14 = strOptString11;
                            str12 = null;
                            str13 = null;
                        }
                    }
                    i3 = 0;
                    i4 = 0;
                    sb = new StringBuilder();
                    z7 = zIsEquals;
                    sb.append(this.f5480o);
                    sb.append(C1955SP.UPDATE_SPLASH_AUTOCLOSE_W2A);
                    if (orCreateBundle.contains(sb.toString())) {
                    }
                    if (z22) {
                    }
                    boolean z332 = PdrUtil.parseBoolean(JSONUtil.getString(jSONObject30, IApp.ConfigProperty.CONFIG_WAITING), this.f5391X, false);
                    string = JSONUtil.getString(jSONObject30, "event");
                    boolean z342 = z22;
                    String strOptString112 = jSONObject30.optString(IApp.ConfigProperty.CONFIG_TARGET, "default");
                    jSONObject10 = JSONUtil.getJSONObject(jSONObject30, "ads");
                    if (jSONObject10 != null) {
                    }
                }
                z23 = z22;
                if (z23) {
                }
                i3 = 0;
                i4 = 0;
                sb = new StringBuilder();
                z7 = zIsEquals;
                sb.append(this.f5480o);
                sb.append(C1955SP.UPDATE_SPLASH_AUTOCLOSE_W2A);
                if (orCreateBundle.contains(sb.toString())) {
                }
                if (z22) {
                }
                boolean z3322 = PdrUtil.parseBoolean(JSONUtil.getString(jSONObject30, IApp.ConfigProperty.CONFIG_WAITING), this.f5391X, false);
                string = JSONUtil.getString(jSONObject30, "event");
                boolean z3422 = z22;
                String strOptString1122 = jSONObject30.optString(IApp.ConfigProperty.CONFIG_TARGET, "default");
                jSONObject10 = JSONUtil.getJSONObject(jSONObject30, "ads");
                if (jSONObject10 != null) {
                }
            } else {
                jSONObject8 = jSONObject3;
                z7 = zIsEquals;
                z8 = z32;
                string = null;
                str12 = null;
                str13 = null;
                str14 = null;
                z9 = false;
                z10 = false;
                i = 0;
                i2 = 0;
                z11 = true;
                z12 = false;
            }
            JSONObject jSONObject31 = JSONUtil.getJSONObject(jSONObject18, "error");
            String string17 = (jSONObject31 == null || JSONUtil.isNull(jSONObject31, "url")) ? "file:///android_asset/data/dcloud_error.html" : JSONUtil.getString(jSONObject31, "url");
            JSONObject jSONObject32 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_SSL);
            String str23 = string;
            String string18 = (jSONObject32 == null || JSONUtil.isNull(jSONObject32, IApp.ConfigProperty.CONFIG_UNTRUSTEDCA)) ? str4 : JSONUtil.getString(jSONObject32, IApp.ConfigProperty.CONFIG_UNTRUSTEDCA);
            JSONObject jSONObject33 = JSONUtil.getJSONObject(jSONObject18, IApp.ConfigProperty.CONFIG_STREAM);
            int i7 = i;
            boolean zIsWap2AppAppid = BaseInfo.isWap2AppAppid(this.f5480o);
            this.f5375P = zIsWap2AppAppid;
            int i8 = i2;
            if (jSONObject33 != null) {
                this.f5375P = jSONObject33.optBoolean(IApp.ConfigProperty.CONFIG_COMPETENT, zIsWap2AppAppid);
                this.f5340A1 = jSONObject33.optString(IApp.ConfigProperty.CONFIG_SHORTCUT);
                this.f5456z1 = jSONObject33.optString("shortcutQuit");
                jSONObjectOptJSONObject = jSONObject33.optJSONObject(IApp.ConfigProperty.CONFIG_AUTHORITY);
            } else {
                jSONObjectOptJSONObject = null;
            }
            if (!this.f5375P) {
                BaseInfo.createAppTestFile(str18);
            } else {
                BaseInfo.removeTestFile(str18);
            }
            String str24 = f5337r;
            StringBuilder sb5 = new StringBuilder();
            JSONObject jSONObject34 = jSONObjectOptJSONObject;
            sb5.append(this.f5480o);
            sb5.append(" app competent=");
            sb5.append(this.f5375P);
            Logger.m5251i(str24, sb5.toString());
            if (this.f5482q || C2068g.m5768c()) {
                str15 = string18;
                z13 = z26;
            } else {
                String metaValue = AndroidResources.getMetaValue(getConfusionMgr().decryptStr("lkdg}lWixxcmq"));
                if (C2068g.m5767b()) {
                    if (C2070b.m5783c(context, str18)) {
                        str15 = string18;
                        z13 = true;
                        if (!z13) {
                            setStatus((byte) 4);
                            return false;
                        }
                    }
                    str15 = string18;
                    z13 = false;
                    if (!z13) {
                    }
                } else {
                    Context context3 = context;
                    if (TextUtils.isEmpty(metaValue)) {
                        str15 = string18;
                    } else {
                        StringBuilder sb6 = new StringBuilder();
                        sb6.append(str18);
                        str15 = string18;
                        sb6.append(context3.getPackageName().toLowerCase(Locale.ENGLISH));
                        String strMd5 = Md5Utils.md5(sb6.toString() + str8);
                        if (!TextUtils.isEmpty(strMd5) && metaValue.equalsIgnoreCase(strMd5)) {
                            z13 = true;
                        }
                        if (!z13) {
                        }
                    }
                    z13 = false;
                    if (!z13) {
                    }
                }
            }
            JSONObject jSONObject35 = JSONUtil.getJSONObject(jSONObject18, "ads");
            String string19 = JSONUtil.getString(jSONObject18, "adid");
            JSONObject jSONObject36 = JSONUtil.getJSONObject(jSONObject18, "wap2app");
            boolean z35 = z13;
            if (jSONObject36 != null) {
                str16 = string19;
                strOptString6 = jSONObject36.optString("launchError", "tip");
            } else {
                str16 = string19;
            }
            String str25 = strOptString6;
            Intent intent = this.f5374O0;
            if (intent != null && intent.hasExtra(IntentConst.UNIMP_DIRECT_DATA)) {
                this.f5430q1 = true;
                this.f5432r1 = this.f5374O0.getStringExtra(IntentConst.UNIMP_DIRECT_DATA);
                this.f5374O0.removeExtra(IntentConst.UNIMP_DIRECT_DATA);
            }
            this.f5441u1 = IntentConst.obtainIntentStringExtra(this.f5374O0, IntentConst.UNIMP_RUN_EXTRA_INFO, true);
            if (jSONObject18.has("arguments")) {
                setRuntimeArgs(JSONUtil.getString(jSONObject18, "arguments"));
            } else {
                Intent intent2 = this.f5374O0;
                if (intent2 != null && intent2.hasExtra(IntentConst.UNIMP_RUN_ARGUMENTS)) {
                    setRuntimeArgs(this.f5374O0.getStringExtra(IntentConst.UNIMP_RUN_ARGUMENTS));
                }
            }
            boolean z36 = PdrUtil.parseBoolean(JSONUtil.getString(jSONObject14, IApp.ConfigProperty.CONFIG_FULLSCREEN), this.f5474i, false);
            Logger.m5251i(f5337r, this.f5480o + " app fullScreen=" + z36);
            ArrayList<String> arrayList = new ArrayList<>();
            boolean zM5707q = m5707q();
            JSONObject jSONObject37 = JSONUtil.getJSONObject(jSONObject14, "permissions");
            if (jSONObject37 == null || (jSONArrayNames = jSONObject37.names()) == null) {
                z14 = z9;
                z15 = z10;
                z16 = z36;
                z17 = z11;
                z18 = z12;
                z19 = z35;
            } else {
                z16 = z36;
                StringBuffer stringBuffer = new StringBuffer();
                boolean z37 = z35;
                z14 = z9;
                z18 = z12;
                int i9 = 0;
                while (i9 < jSONArrayNames.length()) {
                    JSONArray jSONArray4 = jSONArrayNames;
                    String lowerCase = JSONUtil.getString(jSONArrayNames, i9).toLowerCase(Locale.ENGLISH);
                    arrayList.add(lowerCase);
                    if (lowerCase.equals("push")) {
                        z21 = z11;
                        z20 = z10;
                        PlatformUtil.APS_COVER = PdrUtil.parseBoolean(JSONUtil.getString(JSONUtil.getJSONObject(jSONObject37, lowerCase), IApp.ConfigProperty.CONFIG_COVER), PlatformUtil.APS_COVER, false);
                    } else {
                        z20 = z10;
                        z21 = z11;
                        if (lowerCase.equals("webview")) {
                            arrayList.add(AbsoluteConst.F_UI);
                        } else if (lowerCase.equals(AbsoluteConst.F_UI)) {
                            arrayList.add("webview");
                            arrayList.add("nativeui");
                            arrayList.add("navigator");
                        } else if (lowerCase.equals("maps") && (jSONObject9 = JSONUtil.getJSONObject(jSONObject37, IFeature.F_MAPS)) != null && jSONObject9.has(AbsoluteConst.JSONKEY_MAP_COORD_TYPE)) {
                            this.f5428p1 = JSONUtil.getString(jSONObject9, AbsoluteConst.JSONKEY_MAP_COORD_TYPE);
                        }
                    }
                    if (z4 && !z3 && !zM5707q && !PermissionControler.checkSafePermission(str18, lowerCase)) {
                        ArrayList<String> arrayList2 = this.f5342B0;
                        if (arrayList2 != null && arrayList2.size() > 0) {
                            if (!this.f5342B0.contains(lowerCase)) {
                                if (stringBuffer.length() > 0) {
                                    stringBuffer.append(",");
                                }
                                stringBuffer.append(lowerCase);
                                z37 = false;
                            }
                        } else if (!((Boolean) this.f5451y.processEvent(IMgr.MgrType.FeatureMgr, 9, lowerCase)).booleanValue()) {
                            if (stringBuffer.length() > 0) {
                                stringBuffer.append(",");
                            }
                            stringBuffer.append(lowerCase);
                            z37 = false;
                        }
                    }
                    i9++;
                    jSONArrayNames = jSONArray4;
                    z11 = z21;
                    z10 = z20;
                }
                z15 = z10;
                z17 = z11;
                if (!z37 && z4) {
                    c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_5PRUNTIME_LACK_MODULE, StringUtil.format(DOMException.MSG_RUNTIME_5PRUNTIME_LACK_MODULE, stringBuffer));
                    c2061g.f5485a = true;
                    return false;
                }
                z19 = z37;
            }
            if (z19) {
                BaseInfo.BaseAppInfo baseAppInfo = this.f5436t;
                if (baseAppInfo != null) {
                    baseAppInfo.mAppVer = this.f5338A;
                }
                this.f5338A = str7;
                this.f5341B = string3;
                this.f5342B0 = arrayList;
                this.f5480o = str18;
                this.f5454z = str3;
                this.f5437t0 = str2;
                this.f5369M = z29;
                this.f5371N = z30;
                this.f5353F = str5;
                this.f5356G = string7;
                this.f5359H = string8;
                this.f5363J = string9;
                this.f5419l0 = str6;
                this.f5423n0 = string11;
                this.f5434s0 = string12;
                this.f5367L = str22;
                this.f5429q0 = string17;
                this.f5389W = z15;
                this.f5393Y = z17;
                this.f5395Z = z14;
                this.f5415j0 = z7;
                this.f5391X = z18;
                this.f5377Q = z8;
                this.f5474i = z16;
                this.f5385U = z28;
                String str26 = str15;
                this.f5427p0 = str26;
                BaseInfo.untrustedca = str26;
                this.f5399b0 = i8;
                this.f5401c0 = i7;
                this.f5403d0 = str23;
                this.f5405e0 = str14;
                this.f5348D0 = jSONObject8;
                this.f5354F0 = jSONObject6;
                this.f5414i1 = z6;
                this.f5357G0 = jSONObject7;
                this.f5360H0 = jSONObject2;
                this.f5364J0 = jSONObject5;
                this.f5362I0 = jSONObject34;
                this.f5368L0 = jSONObject35;
                this.f5372N0 = str16;
                this.f5407f0 = str10;
                this.f5409g0 = str11;
                this.f5411h0 = str9;
                this.f5413i0 = str21;
                this.f5394Y0 = str13;
                this.f5396Z0 = str12;
                this.f5370M0 = str25;
                this.f5351E0 = jSONObject20;
                m5680l();
                c2061g.f5486b = m5712v();
            }
            c2061g.f5485a = !z19;
            return z19;
        } catch (Exception e4) {
            e4.printStackTrace();
            c2061g.f5485a = true;
            if (c2061g.f5487c) {
                c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGTU_WWW_MANIFEST_ERROR_MALFORMED, DOMException.MSG_RUNTIME_WGTU_WWW_MANIFEST_ERROR_MALFORMED);
                return false;
            }
            c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGT_MANIFEST_ERROR_MALFORMED, DOMException.MSG_RUNTIME_WGT_MANIFEST_ERROR_MALFORMED);
            return false;
        }
    }

    /* JADX INFO: renamed from: c */
    private static PackageInfo m5672c(Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 16384);
        } catch (Exception e2) {
            e2.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: c */
    boolean m5696c(String str, JSONObject jSONObject) {
        String str2;
        String strObtainAppDataPath = obtainAppDataPath();
        StringBuilder sb = new StringBuilder();
        boolean zM5694b = false;
        sb.append(strObtainAppDataPath.substring(0, strObtainAppDataPath.length() - 1));
        sb.append("_backup");
        String string = sb.toString();
        byte b2 = this.f5387V;
        try {
            if (b2 == 1) {
                str2 = BaseInfo.sCacheFsAppsPath + this.f5480o + File.separatorChar + BaseInfo.APP_WWW_FS_DIR;
                try {
                    DHFile.deleteFile(str2);
                    string = str2.substring(0, str2.length() - 1) + "_backup";
                } catch (Exception e2) {
                    e = e2;
                    e.printStackTrace();
                    C2061g c2061g = this.f5433s;
                    c2061g.f5485a = true;
                    c2061g.f5486b = StringUtil.format(DOMException.JSON_ERROR_INFO, 10, e.getMessage());
                }
            } else {
                if (b2 == 0) {
                    new File(strObtainAppDataPath).renameTo(new File(string));
                }
                str2 = strObtainAppDataPath;
            }
            File file = new File(str);
            if (Zip4JUtil.isEncryptedZip(file)) {
                Zip4JUtil.upZipFileWithPassword(file, str2, jSONObject.getString(Constants.Value.PASSWORD));
            } else {
                ZipUtils.upZipFile(file, str2);
            }
            m5691b((byte) 0);
            setAppDataPath(str2);
            zM5694b = m5694b(this.f5480o, jSONObject);
        } catch (Exception e3) {
            e = e3;
            str2 = strObtainAppDataPath;
        }
        if (!zM5694b) {
            Logger.m5247e(Logger.AppMgr_TAG, "unZipWebApp failed pFilePath=" + str);
            m5691b(b2);
            setAppDataPath(strObtainAppDataPath);
            try {
                DHFile.deleteFile(str2);
            } catch (IOException e4) {
                e4.printStackTrace();
            }
            if (b2 == 0) {
                new File(string).renameTo(new File(str2));
            }
        } else {
            if (b2 == 0) {
                try {
                    DHFile.deleteFile(string);
                } catch (IOException e5) {
                    e5.printStackTrace();
                }
            }
            BaseInfo.BaseAppInfo baseAppInfo = new BaseInfo.BaseAppInfo(this.f5480o, this.f5338A);
            this.f5436t = baseAppInfo;
            baseAppInfo.saveToBundleData(getActivity());
        }
        return zM5694b;
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public InputStream obtainResInStream(String str) {
        return obtainResInStream(null, str);
    }

    /* JADX INFO: renamed from: f */
    boolean m5698f(String str) {
        if (!this.f5442v && this.f5448x) {
            return false;
        }
        Logger.m5246e("Webapp start " + this.f5480o);
        Activity activity = this.f5466a;
        if (activity != null && (activity instanceof WebAppActivity)) {
            ((WebAppActivity) activity).onAppStart(this.f5480o);
            ((WebAppActivity) this.f5466a).onAppStart(this);
        }
        BaseInfo.s_Runing_App_Count++;
        this.f5445w = true;
        this.f5448x = !this.f5442v;
        setRuntimeArgs(str);
        return m5664a(5);
    }

    /* JADX INFO: renamed from: c */
    private String m5673c(String str) {
        return BaseInfo.sBaseFsSitMapPath + str + "/_sitemap.json";
    }

    @Override // io.dcloud.common.DHInterface.IApp
    public String convert2AbsFullPath(String str) {
        return convert2AbsFullPath(null, str);
    }

    /* JADX INFO: renamed from: b */
    private static String m5670b(String str) {
        return (str == null || str.length() <= 0 || str.charAt(0) != '/') ? str : m5670b(str.substring(1));
    }

    /* JADX INFO: renamed from: b */
    void m5693b(boolean z) {
        this.f5467b.onAppUnActive(this);
        if (z) {
            callSysEventListener(ISysEventListener.SysEventType.onWebAppPause, this);
            callSysEventListener(ISysEventListener.SysEventType.onWebAppBackground, this);
        }
        IApp.IAppStatusListener iAppStatusListener = this.f5376P0;
        if (iAppStatusListener != null) {
            iAppStatusListener.onPause(this, null);
        }
        setStatus((byte) 2);
    }

    /* JADX INFO: renamed from: b */
    private void m5671b() {
        if (m5707q() || !C2070b.m5782c(getActivity())) {
            return;
        }
        ThreadPool.self().addThreadTask(new d(obtainAppId()));
    }

    /* JADX INFO: renamed from: b */
    public static String m5669b(Context context) {
        return m5672c(context).versionName;
    }

    /* JADX INFO: renamed from: a */
    private JSONObject m5662a(InputStream inputStream) {
        try {
            if (!this.f5482q) {
                inputStream = new UnicodeInputStream(inputStream, Charset.defaultCharset().name());
            }
            return new JSONObject(new String(IOUtil.getBytes(inputStream)));
        } catch (Exception e2) {
            e2.printStackTrace();
            return null;
        }
    }

    @Override // io.dcloud.p036e.p037b.C2060f
    /* JADX INFO: renamed from: a */
    void mo5685a(Activity activity) {
        super.mo5685a(activity);
        AppStatusBarManager appStatusBarManager = this.f5478m;
        if (appStatusBarManager != null) {
            appStatusBarManager.checkImmersedStatusBar(activity, this.f5400b1);
            this.f5478m.isFullScreen = isFullScreen();
        }
        this.f5477l.mJsonViewOption = JSONUtil.createJSONObject("{}");
        this.f5471f = PdrUtil.parseInt(C1955SP.getBundleData(getActivity(), BaseInfo.PDR, "StatusBarHeight"), 0);
        updateScreenInfo(4);
        this.f5453y1 = false;
        IActivityHandler iActivityHandler = DCloudAdapterUtil.getIActivityHandler(getActivity());
        if (!m5707q() && iActivityHandler != null) {
            HashMap map = new HashMap();
            map.put(CreateShortResultReceiver.KEY_VERSIONNAME, this.f5338A);
            map.put("appid", this.f5480o);
            map.put("name", this.f5437t0);
            map.put("adid", this.f5372N0);
            map.put("bg", this.f5394Y0);
            map.put(WXBasicComponentType.IMG, convert2AbsFullPath(this.f5396Z0));
            C1849a.m5117a(getActivity(), this.f5480o, "save", map);
        }
        Intent intent = activity.getIntent();
        if (intent != null) {
            Bundle extras = intent.getExtras();
            if (extras != null && extras.containsKey(IntentConst.FROM_SHORT_CUT_STRAT) && extras.getBoolean(IntentConst.FROM_SHORT_CUT_STRAT)) {
                this.f5453y1 = true;
            }
            if (extras != null && extras.containsKey(IntentConst.WEBAPP_ACTIVITY_CREATE_SHORTCUT)) {
                this.f5340A1 = extras.getString(IntentConst.WEBAPP_ACTIVITY_CREATE_SHORTCUT);
            }
            if (extras != null && extras.containsKey("shortcutQuit")) {
                this.f5456z1 = extras.getString("shortcutQuit");
            }
            if (extras != null && extras.containsKey(IntentConst.START_FORCE_SHORT_QUIT)) {
                this.f5456z1 = extras.getString(IntentConst.START_FORCE_SHORT_QUIT);
            }
            if (intent.hasExtra(IntentConst.START_FORCE_SHORT)) {
                this.f5340A1 = intent.getStringExtra(IntentConst.START_FORCE_SHORT);
            }
            if (TextUtils.isEmpty(this.f5340A1)) {
                String launchType = BaseInfo.getLaunchType(intent);
                this.f5340A1 = AbsoluteConst.INSTALL_OPTIONS_FORCE;
                if (launchType.equals("scheme")) {
                    this.f5340A1 = "query";
                    return;
                }
                if (this.f5375P) {
                    this.f5340A1 = AbsoluteConst.INSTALL_OPTIONS_FORCE;
                    return;
                }
                String string = C1955SP.getOrCreateBundle(activity, "pdr").getString(AbsoluteConst.TEST_RUN + this.f5480o, null);
                if (TextUtils.isEmpty(string) || !string.equals("__am=t")) {
                    this.f5340A1 = "none";
                } else {
                    this.f5340A1 = AbsoluteConst.INSTALL_OPTIONS_FORCE;
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    String m5684a(String str) {
        return this.f5417k0 + str;
    }

    /* JADX INFO: renamed from: a */
    void m5686a(ICallBack iCallBack) {
        if ((BaseInfo.ISDEBUG || this.f5415j0) && this.f5387V == 1) {
            ThreadPool.self().addThreadTask(new c(iCallBack), true);
        } else {
            iCallBack.onCallBack(0, null);
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    /* JADX INFO: renamed from: a */
    private boolean m5664a(int i) {
        PermissionUtil.sUseStreamAppPermissionDialogCount = 0;
        WebViewFactory.sUsePermissionWebviews.clear();
        PermissionUtil.removeTempPermission(this.f5466a, this.f5480o);
        Logger.m5247e(f5337r, "start0 mAppid===" + this.f5480o);
        BaseInfo.sCurrentAppOriginalAppid = this.f5454z;
        BaseInfo.putStartupTimeData(this.f5480o, String.valueOf(System.currentTimeMillis()));
        BaseInfo.sProcessId = Process.myPid();
        String str = f5337r;
        StringBuilder sb = new StringBuilder();
        sb.append(this.f5480o);
        sb.append(this.f5387V == 1 ? " APP_RUNNING_MODE" : " FS_RUNNING_MODE");
        Logger.m5251i(str, sb.toString());
        m5710t();
        setStatus((byte) 3);
        IApp.IAppStatusListener iAppStatusListener = this.f5376P0;
        if (iAppStatusListener != null) {
            iAppStatusListener.onStart();
        }
        Logger.m5251i(f5337r, "mLaunchPath=" + this.f5419l0);
        Logger.m5251i("download_manager", "webapp start task begin success appid=" + this.f5480o + " mLaunchPath=" + this.f5419l0);
        String str2 = TestUtil.START_STREAM_APP;
        StringBuilder sb2 = new StringBuilder("webapp start appid=");
        sb2.append(this.f5480o);
        TestUtil.print(str2, sb2.toString());
        BaseInfo.setLoadingLaunchePage(true, "start0");
        String stringExtra = getActivity().getIntent().getStringExtra(IntentConst.WEBAPP_ACTIVITY_LAUNCH_PATH);
        if (stringExtra != null && !"".equals(stringExtra.trim())) {
            getActivity().getIntent().removeExtra(IntentConst.WEBAPP_ACTIVITY_LAUNCH_PATH);
            if (!"about:blank".equals(stringExtra)) {
                stringExtra = convert2WebviewFullPath(null, stringExtra);
            }
            this.f5425o0 = true;
        } else if (BaseInfo.isWap2AppAppid(this.f5480o) && !TextUtils.isEmpty(this.f5423n0)) {
            stringExtra = convert2WebviewFullPath(null, this.f5423n0);
        } else {
            stringExtra = convert2WebviewFullPath(null, this.f5419l0);
        }
        if (m5665a((IApp) this) && !new File(m5684a(BaseInfo.sConfigXML)).exists()) {
            stringExtra = TextUtils.isEmpty(this.f5421m0) ? this.f5426o1 : this.f5421m0;
        }
        Uri data = getActivity().getIntent().getData();
        if (data != null && data.toString().endsWith(".html")) {
            stringExtra = data.toString();
        }
        if (this.f5430q1) {
            stringExtra = convert2WebviewFullPath(null, "__uniappview.html");
        }
        Object objProcessEvent = this.f5451y.processEvent(IMgr.MgrType.WindowMgr, i, new Object[]{this, stringExtra, Boolean.valueOf(this.f5384T0), this.f5390W0});
        if (objProcessEvent == null) {
            return true;
        }
        return Boolean.parseBoolean(String.valueOf(objProcessEvent));
    }

    /* JADX INFO: renamed from: a */
    private boolean m5665a(IApp iApp) {
        return (TextUtils.isEmpty(iApp.getOriginalDirectPage()) || iApp.obtainWebAppIntent().hasExtra(IntentConst.DIRECT_PAGE)) ? false : true;
    }

    /* JADX INFO: renamed from: a */
    boolean m5690a(boolean z) {
        if (z) {
            this.f5432r1 = null;
            this.f5451y.processEvent(IMgr.MgrType.WindowMgr, 76, this);
        }
        setAppDataPath(BaseInfo.sCacheFsAppsPath + this.f5480o + DeviceInfo.sSeparatorChar + BaseInfo.REAL_PRIVATE_WWW_DIR);
        boolean zM5694b = m5694b(this.f5480o, null);
        if (!zM5694b) {
            return zM5694b;
        }
        setConfigProperty(IApp.ConfigProperty.CONFIG_funSetUA, String.valueOf(false));
        PermissionUtil.clearUseRejectedCache();
        showSplash();
        this.f5451y.processEvent(IMgr.MgrType.FeatureMgr, 3, this.f5480o);
        callSysEventListener(ISysEventListener.SysEventType.onWebAppReStart, null);
        this.f5410g1 = false;
        TestUtil.record(AbsoluteConst.RUN_5AP_TIME_KEY);
        return m5664a(10);
    }

    /* JADX INFO: renamed from: a */
    private void m5663a() {
        IPdrModule iPdrModuleM5762a;
        if (this.f5482q) {
            return;
        }
        if (!SDK.isUniMPSDK()) {
            C2062a.m5724f().m5725a(this.f5466a);
        }
        if (m5707q() || (iPdrModuleM5762a = C2066e.m5761a().m5762a("commit")) == null) {
            return;
        }
        Object[] objArr = new Object[3];
        objArr[0] = this;
        objArr[1] = this.f5372N0;
        JSONObject jSONObject = this.f5451y.f5283h;
        objArr[2] = jSONObject != null ? jSONObject.optString("version") : "0.1";
        iPdrModuleM5762a.execute("start_up", objArr);
    }

    /* JADX INFO: renamed from: a */
    public static int m5659a(Context context) {
        return m5672c(context).versionCode;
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
    /* JADX INFO: renamed from: a */
    IFrameView m5682a(IWebviewStateListener iWebviewStateListener) {
        m5710t();
        return (IFrameView) this.f5451y.processEvent(IMgr.MgrType.WindowMgr, 17, new Object[]{this, convert2WebviewFullPath(null, this.f5419l0), iWebviewStateListener});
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
    /* JADX INFO: renamed from: a */
    IFrameView m5683a(IWebviewStateListener iWebviewStateListener, IDCloudWebviewClientListener iDCloudWebviewClientListener) {
        m5710t();
        return (IFrameView) this.f5451y.processEvent(IMgr.MgrType.WindowMgr, 17, new Object[]{this, convert2WebviewFullPath(null, this.f5419l0), iWebviewStateListener, iDCloudWebviewClientListener});
    }

    /* JADX INFO: renamed from: a */
    private boolean m5667a(ISysEventListener iSysEventListener, ISysEventListener.SysEventType sysEventType) {
        if (!(iSysEventListener instanceof IBoot) || PdrUtil.parseBoolean(String.valueOf(this.f5451y.processEvent(null, 1, iSysEventListener)), false, false)) {
            return true;
        }
        return !(sysEventType == ISysEventListener.SysEventType.onStart || sysEventType == ISysEventListener.SysEventType.onStop || sysEventType == ISysEventListener.SysEventType.onPause || sysEventType == ISysEventListener.SysEventType.onResume) || (iSysEventListener instanceof ReceiveSystemEventVoucher);
    }

    /* JADX INFO: renamed from: a */
    public static boolean m5666a(ISysEventListener.SysEventType sysEventType) {
        return (sysEventType == ISysEventListener.SysEventType.onKeyDown || sysEventType == ISysEventListener.SysEventType.onKeyUp || sysEventType == ISysEventListener.SysEventType.onKeyLongPress) ? false : true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:106:0x01dd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:117:0x023e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0207 A[Catch: Exception -> 0x028e, LOOP:0: B:71:0x0205->B:72:0x0207, LOOP_END, TryCatch #0 {Exception -> 0x028e, blocks: (B:60:0x01dd, B:62:0x01e4, B:66:0x01f2, B:68:0x01fa, B:70:0x0200, B:72:0x0207, B:73:0x0228, B:75:0x022e, B:77:0x023e, B:79:0x0243, B:80:0x025a, B:82:0x0261, B:83:0x0264, B:85:0x027e, B:64:0x01ec), top: B:106:0x01dd, inners: #12 }] */
    /* JADX WARN: Removed duplicated region for block: B:75:0x022e A[Catch: Exception -> 0x028e, TRY_LEAVE, TryCatch #0 {Exception -> 0x028e, blocks: (B:60:0x01dd, B:62:0x01e4, B:66:0x01f2, B:68:0x01fa, B:70:0x0200, B:72:0x0207, B:73:0x0228, B:75:0x022e, B:77:0x023e, B:79:0x0243, B:80:0x025a, B:82:0x0261, B:83:0x0264, B:85:0x027e, B:64:0x01ec), top: B:106:0x01dd, inners: #12 }] */
    /* JADX WARN: Removed duplicated region for block: B:95:0x02ab  */
    /* JADX WARN: Type inference failed for: r7v22 */
    /* JADX WARN: Type inference failed for: r7v23, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r7v27, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r7v5, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r7v6 */
    /* JADX WARN: Type inference failed for: r7v7, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r8v11 */
    /* JADX WARN: Type inference failed for: r8v5 */
    /* JADX WARN: Type inference failed for: r8v6, types: [java.io.InputStream] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    boolean m5689a(String str, JSONObject jSONObject) {
        String str2;
        boolean zM5688a;
        boolean z;
        ArrayList<XmlUtil.DHNode> elements;
        int size;
        int i;
        String str3;
        XmlUtil.DHNode element;
        C2061g c2061g = this.f5433s;
        c2061g.f5487c = true;
        c2061g.f5488d = true;
        String str4 = BaseInfo.sCacheFsAppsPath + this.f5480o + DeviceInfo.sSeparatorChar + BaseInfo.APP_WWW_FS_DIR;
        String str5 = str4.substring(0, str4.length() - 1) + "_unzip" + File.separatorChar;
        String str6 = str4.substring(0, str4.length() - 1) + "_backup" + File.separatorChar;
        String str7 = str4.substring(0, str4.length() - 1) + "_backup1" + File.separatorChar;
        ?? file = new File(str);
        XmlUtil.DHNode dHNode = null;
        String str8 = null;
        ?? r8 = 0;
        try {
        } catch (IOException e2) {
            e = e2;
            file = 0;
            str2 = null;
        }
        try {
            try {
                try {
                    try {
                        DHFile.delete(str5);
                        ZipUtils.upZipFile(file, str5);
                        try {
                            file = DHFile.getInputStream(DHFile.createFileHandler(str5 + BaseInfo.WGTU_UPDATE_XML));
                        } catch (Exception e3) {
                            e = e3;
                            file = 0;
                        }
                    } catch (IOException e4) {
                        e = e4;
                        str2 = null;
                    }
                    try {
                        if (file == 0) {
                            this.f5433s.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGTU_UPDATE_NOT_EXIST, DOMException.MSG_RUNTIME_WGTU_UPDATE_NOT_EXIST);
                            this.f5433s.f5485a = true;
                            IOUtil.close((InputStream) file);
                            return false;
                        }
                        XmlUtil.DHNode dHNodeXML_Parser = XmlUtil.XML_Parser(file);
                        if (dHNodeXML_Parser != null) {
                            String attributeValue = XmlUtil.getAttributeValue(dHNodeXML_Parser, "appid");
                            String attributeValue2 = XmlUtil.getAttributeValue(XmlUtil.getElement(dHNodeXML_Parser, AbsoluteConst.XML_BASIS), "version");
                            if (!BaseInfo.ISDEBUG && !this.f5480o.equalsIgnoreCase(attributeValue)) {
                                this.f5433s.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGTU_UPDATE_APPID_NOT_MATCH, DOMException.MSG_RUNTIME_WGTU_UPDATE_APPID_NOT_MATCH);
                            } else {
                                if (!this.f5338A.equals(attributeValue2) && !jSONObject.optBoolean(AbsoluteConst.INSTALL_OPTIONS_FORCE)) {
                                    this.f5433s.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGTU_UPDATE_VERSION_NOT_MATCH, DOMException.MSG_RUNTIME_WGTU_UPDATE_VERSION_NOT_MATCH);
                                }
                                str2 = str5 + BaseInfo.APP_WWW_FS_DIR;
                                try {
                                    str3 = str2 + BaseInfo.sConfigXML;
                                } catch (IOException e5) {
                                    e = e5;
                                    e.printStackTrace();
                                    this.f5433s.f5486b = DOMException.toJSON(-5, DOMException.MSG_IO_ERROR);
                                    IOUtil.close((InputStream) file);
                                    zM5688a = false;
                                }
                                if (DHFile.isExist(str3)) {
                                    InputStream inputStream = DHFile.getInputStream(DHFile.createFileHandler(str3));
                                    zM5688a = m5688a(inputStream, this.f5480o, jSONObject);
                                    IOUtil.close(inputStream);
                                    element = XmlUtil.getElement(dHNodeXML_Parser, AbsoluteConst.XML_REMOVE);
                                    str8 = str2;
                                    IOUtil.close((InputStream) file);
                                    str2 = str8;
                                    dHNode = element;
                                    if (!zM5688a) {
                                        try {
                                            DHFile.deleteFile(str6);
                                            byte b2 = this.f5387V;
                                            if (b2 == 1) {
                                                DHFile.copyDir(this.f5417k0, str6);
                                            } else {
                                                if (b2 == 0) {
                                                    DHFile.copyFile(str4, str6, true, false);
                                                    z = true;
                                                }
                                                elements = XmlUtil.getElements(dHNode, AbsoluteConst.XML_ITEM);
                                                if (elements != null && !elements.isEmpty()) {
                                                    size = elements.size();
                                                    for (i = 0; i < size; i++) {
                                                        DHFile.deleteFile(str6 + XmlUtil.getAttributeValue(elements.get(i), "path"));
                                                    }
                                                }
                                                if (1 == DHFile.copyFile(str2, str6, true, false)) {
                                                    DHFile.deleteFile(str6);
                                                    this.f5433s.f5486b = DOMException.toJSON(-5, DOMException.MSG_IO_ERROR);
                                                    this.f5433s.f5485a = true;
                                                    return false;
                                                }
                                                try {
                                                    DHFile.deleteFile(str5);
                                                    if (z) {
                                                        DHFile.rename(str4, str7.substring(str7.substring(0, str7.length() - 1).lastIndexOf(47) + 1));
                                                    }
                                                    DHFile.rename(str6, BaseInfo.APP_WWW_FS_DIR);
                                                    if (z) {
                                                        DHFile.deleteFile(str7);
                                                    }
                                                    m5691b((byte) 0);
                                                    setAppDataPath(str4);
                                                    BaseInfo.BaseAppInfo baseAppInfo = new BaseInfo.BaseAppInfo(this.f5480o, this.f5338A);
                                                    this.f5436t = baseAppInfo;
                                                    baseAppInfo.saveToBundleData(getActivity());
                                                } catch (IOException e6) {
                                                    e6.printStackTrace();
                                                    this.f5433s.f5486b = DOMException.toJSON(-5, DOMException.MSG_IO_ERROR);
                                                    this.f5433s.f5485a = true;
                                                    return false;
                                                }
                                            }
                                            z = false;
                                            elements = XmlUtil.getElements(dHNode, AbsoluteConst.XML_ITEM);
                                            if (elements != null) {
                                                size = elements.size();
                                                while (i < size) {
                                                }
                                            }
                                            if (1 == DHFile.copyFile(str2, str6, true, false)) {
                                            }
                                        } catch (Exception e7) {
                                            e7.printStackTrace();
                                            try {
                                                DHFile.deleteFile(str5);
                                            } catch (IOException e8) {
                                                e8.printStackTrace();
                                            }
                                            this.f5433s.f5486b = DOMException.toJSON(-99, DOMException.MSG_UNKNOWN_ERROR);
                                            this.f5433s.f5485a = true;
                                            return false;
                                        }
                                    } else {
                                        this.f5433s.f5485a = true;
                                        try {
                                            DHFile.deleteFile(str5);
                                        } catch (IOException e9) {
                                            e9.printStackTrace();
                                        }
                                    }
                                    return false;
                                }
                                this.f5433s.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGTU_WWW_MANIFEST_NOT_EXIST, DOMException.MSG_RUNTIME_WGTU_WWW_MANIFEST_NOT_EXIST);
                                this.f5433s.f5485a = true;
                                IOUtil.close((InputStream) file);
                                return false;
                            }
                            element = null;
                            zM5688a = false;
                            IOUtil.close((InputStream) file);
                            str2 = str8;
                            dHNode = element;
                            if (!zM5688a) {
                            }
                            return false;
                        }
                        throw new Exception();
                    } catch (Exception e10) {
                        e = e10;
                        e.printStackTrace();
                        this.f5433s.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGTU_UPDATE_ERROR_MALFORMED, DOMException.MSG_RUNTIME_WGTU_UPDATE_ERROR_MALFORMED);
                        this.f5433s.f5485a = true;
                        IOUtil.close((InputStream) file);
                        return false;
                    }
                } catch (Throwable th) {
                    th = th;
                    IOUtil.close((InputStream) r8);
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
                r8 = file;
                IOUtil.close((InputStream) r8);
                throw th;
            }
        } catch (FileNotFoundException unused) {
            DHFile.delete(str5);
            this.f5433s.f5486b = DOMException.toJSON(-4, DOMException.MSG_FILE_NOT_EXIST);
            this.f5433s.f5485a = true;
            IOUtil.close((InputStream) null);
            return false;
        } catch (Exception e11) {
            Logger.m5255w(e11);
            DHFile.delete(str5);
            this.f5433s.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_WGT_OR_WGTU_ERROR_MALFORMED, DOMException.MSG_RUNTIME_WGT_OR_WGTU_ERROR_MALFORMED);
            this.f5433s.f5485a = true;
            IOUtil.close((InputStream) null);
            return false;
        }
    }

    /* JADX INFO: renamed from: a */
    private String m5660a(byte b2) {
        byte b3 = this.f5387V;
        if (b3 != 1) {
            if (b3 != 0) {
                return null;
            }
            return DeviceInfo.FILE_PROTOCOL + this.f5417k0;
        }
        return BaseInfo.sBaseResAppsFullPath + this.f5480o + "/" + BaseInfo.APP_WWW_FS_DIR;
    }

    /* JADX INFO: renamed from: a */
    public void m5687a(String str, int i) {
        this.f5352E1.put(str, Integer.valueOf(i));
        if (TextUtils.isEmpty(this.f5355F1)) {
            this.f5355F1 = str + "=" + i;
        } else {
            this.f5355F1 += "&" + str + "=" + i;
        }
        C1955SP.getOrCreateBundle(getActivity(), this.f5480o + "_1").edit().putString("Authorize", this.f5355F1).commit();
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x0020  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean m5668a(JSONObject jSONObject, C2061g c2061g) {
        boolean z;
        if (jSONObject == null || !jSONObject.has(IApp.ConfigProperty.CONFIG_UNIAPP_CONTROL)) {
            z = true;
        } else {
            String strOptString = jSONObject.optString(IApp.ConfigProperty.CONFIG_UNIAPP_CONTROL);
            if (TextUtils.isEmpty(strOptString) || !strOptString.equals(AbsoluteConst.UNI_V3)) {
                z = false;
            }
        }
        if (!z) {
            c2061g.f5485a = true;
            c2061g.f5486b = DOMException.toJSON(DOMException.CODE_RUNTIME_COMPONENTS_MODE_NOT_SUPPORT, DOMException.MSG_RUNTIME_COMPONENTS_MODE_NOT_SUPPORT);
        }
        return z;
    }
}
