package io.dcloud.sdk.base.dcloud;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Looper;
import android.text.TextUtils;
import android.view.MotionEvent;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;
import com.dcloud.android.widget.dialog.DCloudAlertDialog;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.feature.uniapp.adapter.AbsURIAdapter;
import io.dcloud.p058h.p059a.C2457a;
import io.dcloud.p058h.p059a.p061d.p062b.C2469i;
import io.dcloud.p058h.p059a.p064e.C2474b;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.p058h.p066c.p070c.p072b.p073b.C2493b;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2498a;
import io.dcloud.sdk.base.dcloud.p095k.C2634b;
import io.dcloud.sdk.base.dcloud.p095k.RunnableC2633a;
import io.dcloud.sdk.core.util.ReflectUtil;
import java.io.File;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class ADHandler {

    /* JADX INFO: renamed from: a */
    private static LinkedList<File> f6927a;

    /* JADX INFO: loaded from: classes2.dex */
    public static class InstallReceiver extends BroadcastReceiver {

        /* JADX INFO: renamed from: a */
        C2619e f6928a;

        /* JADX INFO: renamed from: b */
        String f6929b;

        public InstallReceiver(C2619e c2619e, String str) {
            this.f6928a = c2619e;
            this.f6929b = str;
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (this.f6929b.equals(intent.getData().getSchemeSpecificPart())) {
                String strOptString = this.f6928a.m7275b().optString("tid");
                String strM7250a = ADHandler.m7250a(context, "adid");
                C2619e c2619e = this.f6928a;
                ADHandler.m7265b(31, context, strOptString, strM7250a, c2619e, c2619e.f6948h);
                context.unregisterReceiver(this);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$a */
    class RunnableC2615a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ InterfaceC2622h f6930a;

        RunnableC2615a(InterfaceC2622h interfaceC2622h) {
            this.f6930a = interfaceC2622h;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f6930a.execute();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$b */
    class RunnableC2616b implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C2619e f6931a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ Context f6932b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6933c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6934d;

        RunnableC2616b(C2619e c2619e, Context context, String str, String str2) {
            this.f6931a = c2619e;
            this.f6932b = context;
            this.f6933c = str;
            this.f6934d = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            JSONObject jSONObjectM7276c = this.f6931a.m7276c();
            if (jSONObjectM7276c != null && jSONObjectM7276c.has("ua")) {
                jSONObjectM7276c.optString("ua");
            }
            ADHandler.m7265b(50, this.f6932b, this.f6933c, this.f6934d, this.f6931a, C2482a.m6616d().m6621b().getAppId());
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$c */
    class C2617c implements InterfaceC2620f<File> {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C2619e f6935a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ Context f6936b;

        C2617c(C2619e c2619e, Context context) {
            this.f6935a = c2619e;
            this.f6936b = context;
        }

        @Override // io.dcloud.sdk.base.dcloud.ADHandler.InterfaceC2620f
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public void operate(File file) {
            ADHandler.f6927a.add(file);
            ADHandler.m7267b(this.f6936b, file, this.f6935a);
        }

        @Override // io.dcloud.sdk.base.dcloud.ADHandler.InterfaceC2620f
        public boolean find() {
            return this.f6935a.m7274a();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$d */
    class C2618d implements InterfaceC2622h {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ JSONObject f6937a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6938b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6939c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ InterfaceC2621g f6940d;

        C2618d(JSONObject jSONObject, String str, String str2, InterfaceC2621g interfaceC2621g) {
            this.f6937a = jSONObject;
            this.f6938b = str;
            this.f6939c = str2;
            this.f6940d = interfaceC2621g;
        }

        @Override // io.dcloud.sdk.base.dcloud.ADHandler.InterfaceC2622h
        public void execute() {
            HashMap map;
            byte[] bArrM6553a = null;
            if (this.f6937a.has("ua") && this.f6937a.optString("ua").equalsIgnoreCase("webview")) {
                map = new HashMap();
                map.put(IWebview.USER_AGENT, ADHandler.m7251a("ua-webview"));
            } else {
                map = null;
            }
            try {
                bArrM6553a = C2476d.m6553a(this.f6938b, (HashMap<String, String>) map, true);
            } catch (Exception unused) {
            }
            StringBuilder sb = new StringBuilder("download file is nulll");
            sb.append(bArrM6553a == null);
            sb.append("src=");
            sb.append(this.f6938b);
            ADHandler.m7262a("adh", sb.toString());
            if (bArrM6553a == null) {
                this.f6940d.mo6636b();
            } else {
                C2630h.m7322a(bArrM6553a, 0, this.f6939c);
                this.f6940d.mo6635a();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$f */
    interface InterfaceC2620f<E> {
        boolean find();

        void operate(E e);
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$g */
    public interface InterfaceC2621g {
        /* JADX INFO: renamed from: a */
        void mo6635a();

        /* JADX INFO: renamed from: b */
        void mo6636b();
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$h */
    interface InterfaceC2622h {
        void execute();
    }

    /* JADX INFO: renamed from: a */
    static void m7262a(String str, String str2) {
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static void m7265b(final int i, final Context context, final String str, final String str2, final C2619e c2619e, final String str3) {
        C2478f.m6557a().m6558a(new Runnable() { // from class: io.dcloud.sdk.base.dcloud.ADHandler$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ADHandler.m7258a(context, str3, str, str2, i, c2619e);
            }
        });
    }

    /* JADX INFO: renamed from: c */
    static void m7269c(Context context, C2619e c2619e, String str) {
        if ("wanka".equals(c2619e.f6943c)) {
            C2623a.m7291f(context, c2619e, str);
        } else if ("youdao".equals(c2619e.f6943c)) {
            C2624b.m7295f(context, c2619e, str);
        } else if ("common".equals(c2619e.f6943c)) {
            C2627e.m7314a(context, c2619e, str, "imptracker");
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$e */
    public static class C2619e {

        /* JADX INFO: renamed from: a */
        MotionEvent f6941a;

        /* JADX INFO: renamed from: b */
        MotionEvent f6942b;

        /* JADX INFO: renamed from: c */
        String f6943c;

        /* JADX INFO: renamed from: d */
        JSONObject f6944d;

        /* JADX INFO: renamed from: e */
        public Object f6945e;

        /* JADX INFO: renamed from: f */
        String f6946f;

        /* JADX INFO: renamed from: g */
        String f6947g;

        /* JADX INFO: renamed from: h */
        String f6948h;

        /* JADX INFO: renamed from: k */
        String f6951k;

        /* JADX INFO: renamed from: i */
        int f6949i = 0;

        /* JADX INFO: renamed from: j */
        int f6950j = 0;

        /* JADX INFO: renamed from: l */
        public String f6952l = "";

        /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$e$a */
        class a extends BroadcastReceiver {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ InterfaceC2631i f6953a;

            a(InterfaceC2631i interfaceC2631i) {
                this.f6953a = interfaceC2631i;
            }

            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                try {
                    long longExtra = intent.getLongExtra("end", 0L) - intent.getLongExtra("begin", 0L);
                    ADHandler.m7262a("ADReceive", "useTime=" + longExtra);
                    if (longExtra <= 3000) {
                        this.f6953a.onReceiver(null);
                    }
                    ADHandler.m7262a("ADReceive", "unregisterReceiver");
                    context.unregisterReceiver(this);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

        /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.ADHandler$e$b */
        class b implements RunnableC2633a.a {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ Context f6955a;

            /* JADX INFO: renamed from: b */
            final /* synthetic */ String f6956b;

            /* JADX INFO: renamed from: c */
            final /* synthetic */ String f6957c;

            /* JADX INFO: renamed from: d */
            final /* synthetic */ String f6958d;

            b(Context context, String str, String str2, String str3) {
                this.f6955a = context;
                this.f6956b = str;
                this.f6957c = str2;
                this.f6958d = str3;
            }

            @Override // io.dcloud.sdk.base.dcloud.p095k.RunnableC2633a.a
            /* JADX INFO: renamed from: a */
            public void mo7279a(RunnableC2633a runnableC2633a) {
                Context context = this.f6955a;
                String str = this.f6956b;
                String str2 = this.f6957c;
                C2619e c2619e = C2619e.this;
                ADHandler.m7265b(32, context, str, str2, c2619e, c2619e.f6948h);
            }

            @Override // io.dcloud.sdk.base.dcloud.p095k.RunnableC2633a.a
            /* JADX INFO: renamed from: b */
            public void mo7280b(RunnableC2633a runnableC2633a) {
                Context context = this.f6955a;
                String str = this.f6956b;
                String str2 = this.f6957c;
                C2619e c2619e = C2619e.this;
                ADHandler.m7265b(30, context, str, str2, c2619e, c2619e.f6948h);
                PackageInfo packageInfoM6542f = C2474b.m6542f(this.f6955a, this.f6958d);
                if (packageInfoM6542f != null) {
                    IntentFilter intentFilter = new IntentFilter();
                    intentFilter.addAction("android.intent.action.PACKAGE_ADDED");
                    intentFilter.addAction("android.intent.action.PACKAGE_REPLACED");
                    intentFilter.addAction("android.intent.action.PACKAGE_REMOVED");
                    intentFilter.addDataScheme("package");
                    this.f6955a.registerReceiver(new InstallReceiver(C2619e.this, packageInfoM6542f.packageName), intentFilter);
                }
                try {
                    Class.forName("io.dcloud.feature.pack.FileUtils").getDeclaredMethod("addFileToSystem", Context.class, String.class, String.class).invoke(null, this.f6955a, this.f6955a.getPackageName() + ".dc.fileprovider", this.f6958d);
                } catch (Exception unused) {
                }
            }
        }

        /* JADX INFO: renamed from: a */
        public void m7273a(String str) {
            this.f6951k = str;
        }

        /* JADX INFO: renamed from: a */
        public boolean m7274a() {
            return (this.f6944d == null || this.f6945e == null) ? false : true;
        }

        /* JADX INFO: renamed from: b */
        JSONObject m7275b() {
            return this.f6944d.optJSONObject("data");
        }

        /* JADX INFO: renamed from: c */
        JSONObject m7276c() {
            return this.f6944d;
        }

        /* JADX INFO: renamed from: d */
        boolean m7277d() {
            return this.f6950j == 1;
        }

        /* JADX INFO: renamed from: e */
        JSONObject m7278e() {
            return this.f6944d.optJSONObject("report");
        }

        /* JADX INFO: renamed from: a */
        void m7271a(Context context, InterfaceC2631i interfaceC2631i) {
            if (interfaceC2631i != null) {
                a aVar = new a(interfaceC2631i);
                try {
                    IntentFilter intentFilter = new IntentFilter();
                    intentFilter.addAction("ad_receive");
                    LocalBroadcastManager.getInstance(context).registerReceiver(aVar, intentFilter);
                    ADHandler.m7262a("ADReceive", "registerReceiver");
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

        /* JADX INFO: renamed from: a */
        public void m7272a(Context context, String str, String str2) {
            String str3;
            C2474b.m6536a(context);
            C2634b c2634bM7344a = C2634b.m7344a(context);
            List<RunnableC2633a> listM7345a = c2634bM7344a.m7345a();
            JSONObject jSONObjectOptJSONObject = this.f6944d.optJSONObject("data");
            if (jSONObjectOptJSONObject == null) {
                return;
            }
            String strOptString = jSONObjectOptJSONObject.optString("url");
            String strOptString2 = jSONObjectOptJSONObject.optString("downloadAppName");
            Iterator<RunnableC2633a> it = listM7345a.iterator();
            while (it.hasNext()) {
                if (it.next().m7343c().equals(strOptString)) {
                    return;
                }
            }
            String str4 = C2498a.f6523a;
            if (TextUtils.isEmpty(strOptString2)) {
                str3 = null;
            } else {
                str3 = strOptString2 + str4;
            }
            String strM6418a = C2457a.m6418a(strOptString, str4, str3);
            String absolutePath = context.getExternalFilesDir(null).getAbsolutePath();
            StringBuilder sb = new StringBuilder();
            sb.append(absolutePath);
            sb.append(absolutePath.endsWith("/") ? "" : "/");
            String str5 = sb.toString() + "Download/" + strM6418a;
            ADHandler.m7265b(29, context, str, str2, this, this.f6948h);
            RunnableC2633a runnableC2633a = new RunnableC2633a();
            runnableC2633a.m7340a(context, strOptString, str5);
            runnableC2633a.m7341a(new b(context, str, str2, str5));
            c2634bM7344a.m7346a(runnableC2633a);
        }
    }

    /* JADX INFO: renamed from: b */
    static void m7266b(Context context, C2619e c2619e, String str) {
        JSONObject jSONObjectM7275b = c2619e.m7275b();
        String strOptString = c2619e.m7275b().optString("tid");
        if (jSONObjectM7275b.has("dplk") && C2474b.m6540d(context, jSONObjectM7275b.optString("dplk"))) {
            if (c2619e.m7277d()) {
                return;
            }
            C2478f.m6557a().m6558a(new RunnableC2616b(c2619e, context, strOptString, str));
            if ("wanka".equals(c2619e.f6943c)) {
                C2623a.m7290e(context, c2619e, str);
                return;
            } else if ("youdao".equals(c2619e.f6943c)) {
                C2624b.m7294e(context, c2619e, str);
                return;
            } else {
                if ("common".equals(c2619e.f6943c)) {
                    C2627e.m7314a(context, c2619e, str, "dptracker");
                    return;
                }
                return;
            }
        }
        String strOptString2 = jSONObjectM7275b.optString("action");
        if (TextUtils.equals("url", strOptString2)) {
            if (c2619e.m7277d()) {
                C2625c.m7300a(context, jSONObjectM7275b.optString("url"));
                return;
            } else {
                C2474b.m6541e(context, jSONObjectM7275b.optString("url"));
                return;
            }
        }
        if (!TextUtils.equals(AbsoluteConst.SPNAME_DOWNLOAD, strOptString2)) {
            if (!TextUtils.equals("browser", strOptString2) || c2619e.m7277d()) {
                return;
            }
            C2474b.m6539c(context, jSONObjectM7275b.optString("url"));
            return;
        }
        if (jSONObjectM7275b.has("expires")) {
            try {
                new SimpleDateFormat("yy-MM-dd HH:mm:ss", Locale.ENGLISH).parse(jSONObjectM7275b.optString("expires")).getTime();
            } catch (ParseException e) {
                e.printStackTrace();
            }
        }
        String strOptString3 = c2619e.m7276c() != null ? c2619e.m7276c().optString("ua") : "";
        if (c2619e.m7277d()) {
            C2625c.m7303a(context, c2619e.f6948h, strOptString, str, jSONObjectM7275b.optString("url"), jSONObjectM7275b.optString(AbsURIAdapter.BUNDLE), null, strOptString3, c2619e.f6951k);
        } else {
            c2619e.m7272a(context, strOptString, str);
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m7251a(String str) {
        str.hashCode();
        str.hashCode();
        switch (str) {
            case "adid":
                return C2482a.m6616d().m6621b().getAdId();
            case "appid":
                return C2482a.m6616d().m6621b().getAppId();
            case "ua-webview":
                return C2469i.m6527e(C2482a.m6616d().m6623c());
            default:
                return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m7250a(Context context, String str) {
        return m7251a(str);
    }

    /* JADX INFO: renamed from: a */
    private static void m7261a(InterfaceC2622h interfaceC2622h) {
        if (interfaceC2622h != null) {
            if (Thread.currentThread() == Looper.getMainLooper().getThread()) {
                C2478f.m6557a().m6558a(new RunnableC2615a(interfaceC2622h));
            } else {
                interfaceC2622h.execute();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    static String m7252a(String str, JSONObject jSONObject) {
        try {
            return str.replace("${User-Agent}", URLEncoder.encode(jSONObject.optString("u-a"), "utf-8")).replace("${click_id}", jSONObject.optString("click_id")).replace("${down_x}", String.valueOf(jSONObject.optInt("down_x", DCloudAlertDialog.DARK_THEME))).replace("${down_y}", String.valueOf(jSONObject.optInt("down_y", DCloudAlertDialog.DARK_THEME))).replace("${up_x}", String.valueOf(jSONObject.optInt("up_x", DCloudAlertDialog.DARK_THEME))).replace("${up_y}", String.valueOf(jSONObject.optInt("up_y", DCloudAlertDialog.DARK_THEME))).replace("${relative_down_x}", String.valueOf(jSONObject.optInt("relative_down_x", DCloudAlertDialog.DARK_THEME))).replace("${relative_down_y}", String.valueOf(jSONObject.optInt("relative_down_y", DCloudAlertDialog.DARK_THEME))).replace("${relative_up_x}", String.valueOf(jSONObject.optInt("relative_up_x", DCloudAlertDialog.DARK_THEME))).replace("${relative_up_y}", String.valueOf(jSONObject.optInt("relative_up_y", DCloudAlertDialog.DARK_THEME)));
        } catch (UnsupportedEncodingException e) {
            e.printStackTrace();
            return str;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public static /* synthetic */ void m7258a(Context context, String str, String str2, String str3, int i, C2619e c2619e) {
        C2493b.m6763a(context, str, str2, str3, i, c2619e.f6951k);
    }

    /* JADX INFO: renamed from: a */
    static void m7255a(Context context, C2619e c2619e, String str) {
        if ("wanka".equals(c2619e.f6943c)) {
            C2623a.m7289d(context, c2619e, str);
            return;
        }
        if ("youdao".equals(c2619e.f6943c)) {
            C2624b.m7293d(context, c2619e, str);
        } else if ("common".equals(c2619e.f6943c)) {
            C2627e.m7316d(context, c2619e, str);
        } else {
            m7266b(context, c2619e, str);
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m7263a(File[] fileArr) {
        if (fileArr == null) {
            return;
        }
        for (int i = 0; i < fileArr.length - 1; i++) {
            int i2 = 0;
            while (i2 < (fileArr.length - 1) - i) {
                int i3 = i2 + 1;
                if (Long.parseLong(fileArr[i2].getName()) < Long.parseLong(fileArr[i3].getName())) {
                    File file = fileArr[i2];
                    fileArr[i2] = fileArr[i3];
                    fileArr[i3] = file;
                }
                i2 = i3;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m7256a(Context context, InterfaceC2620f<File> interfaceC2620f) {
        File file = new File(m7249a(context));
        if (!file.exists()) {
            file.mkdirs();
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            return;
        }
        m7263a(fileArrListFiles);
        for (File file2 : fileArrListFiles) {
            if (!interfaceC2620f.find()) {
                for (File file3 : file2.listFiles()) {
                    if (Long.parseLong(file3.getName()) > System.currentTimeMillis()) {
                        if (!interfaceC2620f.find()) {
                            for (File file4 : file3.listFiles()) {
                                interfaceC2620f.operate(file4);
                                if (interfaceC2620f.find()) {
                                    break;
                                }
                            }
                        }
                    } else {
                        C2630h.m7323a(file3);
                    }
                }
            } else {
                C2630h.m7323a(file2);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public static C2619e m7264b(Context context, String str) {
        return m7248a(context, str, new C2619e());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static void m7267b(Context context, File file, C2619e c2619e) {
        JSONObject jSONObject;
        JSONObject jSONObjectOptJSONObject;
        try {
            String str = new String(C2630h.m7330e(file.getAbsolutePath() + "/data.json"));
            if (TextUtils.isEmpty(str) || (jSONObjectOptJSONObject = (jSONObject = new JSONObject(str)).optJSONObject("data")) == null) {
                return;
            }
            c2619e.f6943c = jSONObject.optString("provider");
            c2619e.f6944d = jSONObject;
            c2619e.f6949i = jSONObject.optInt("es", 0);
            c2619e.f6950j = jSONObject.optInt("ec", 0);
            String strOptString = jSONObjectOptJSONObject.optString("src");
            c2619e.f6947g = strOptString;
            c2619e.f6952l = jSONObjectOptJSONObject.optString("tid", "");
            boolean zEndsWith = strOptString.toLowerCase(Locale.ENGLISH).endsWith(".gif");
            StringBuilder sb = new StringBuilder();
            sb.append(file.getAbsolutePath());
            sb.append("/");
            sb.append(zEndsWith ? "img.gif" : "img.png");
            String string = sb.toString();
            String str2 = file.getAbsolutePath() + "/s.txt";
            if (!new File(string).exists() || new File(str2).exists()) {
                return;
            }
            if (zEndsWith) {
                c2619e.f6945e = ReflectUtil.newInstance("pl.droidsonroids.gif.GifDrawable", new Class[]{String.class}, new Object[]{jSONObject.optString("srcPath")});
            } else {
                Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(string);
                if (bitmapDecodeFile != null) {
                    c2619e.f6945e = bitmapDecodeFile;
                }
            }
            c2619e.f6946f = string;
            new File(str2).createNewFile();
            C2630h.m7323a((Object) file.getAbsolutePath());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    static C2619e m7248a(Context context, String str, C2619e c2619e) {
        c2619e.f6948h = str;
        f6927a = new LinkedList<>();
        m7256a(context, new C2617c(c2619e, context));
        if (!c2619e.m7274a() && f6927a.size() != 0) {
            for (int i = 0; i < f6927a.size(); i++) {
                new File(f6927a.get(i).getAbsolutePath() + "/s.txt").delete();
                if (i == 0) {
                    m7267b(context, f6927a.get(i), c2619e);
                }
            }
        }
        return c2619e;
    }

    /* JADX INFO: renamed from: a */
    private static String m7249a(Context context) {
        File externalCacheDir = context.getExternalCacheDir();
        if (externalCacheDir == null) {
            return "/sdcard/Android/data/" + context.getPackageName() + "/cache/ad/";
        }
        return externalCacheDir.getAbsolutePath() + "/ad/";
    }

    /* JADX INFO: renamed from: b */
    static void m7268b(Context context, JSONObject jSONObject, long j, InterfaceC2621g interfaceC2621g) throws Exception {
        String strM7249a = m7249a(context);
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
        Date date = new SimpleDateFormat("yy-MM-dd HH:mm:ss", Locale.ENGLISH).parse(jSONObjectOptJSONObject.optString("expires"));
        if (date.getTime() > System.currentTimeMillis()) {
            String strOptString = jSONObjectOptJSONObject.optString("src");
            m7260a(context, jSONObject, jSONObjectOptJSONObject.optString("tid"), strOptString, strM7249a + j + "/" + date.getTime() + "/" + URLEncoder.encode(strOptString, "utf-8").hashCode() + "/", interfaceC2621g);
            return;
        }
        interfaceC2621g.mo6636b();
    }

    /* JADX INFO: renamed from: a */
    private static void m7260a(Context context, JSONObject jSONObject, String str, String str2, String str3, InterfaceC2621g interfaceC2621g) throws Exception {
        if (jSONObject != null && jSONObject.has("es") && jSONObject.getInt("es") == 1) {
            new C2625c(context, jSONObject).m7311d();
            return;
        }
        System.currentTimeMillis();
        C2630h.m7322a(str.getBytes(), 0, str3 + "tid.txt");
        StringBuilder sb = new StringBuilder();
        sb.append(str3);
        sb.append(str2.endsWith(".gif") ? "img.gif" : "img.png");
        String string = sb.toString();
        jSONObject.put("srcPath", string);
        C2630h.m7322a(jSONObject.toString().getBytes(), 0, str3 + "data.json");
        m7261a(new C2618d(jSONObject, str2, string, interfaceC2621g));
    }

    /* JADX INFO: renamed from: a */
    public static void m7259a(Context context, JSONObject jSONObject, long j, InterfaceC2621g interfaceC2621g) {
        try {
            m7268b(context, jSONObject, j, interfaceC2621g);
        } catch (Exception unused) {
            interfaceC2621g.mo6636b();
        }
    }
}
