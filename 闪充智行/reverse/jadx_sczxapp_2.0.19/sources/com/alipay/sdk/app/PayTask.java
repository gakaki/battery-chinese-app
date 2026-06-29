package com.alipay.sdk.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.os.Bundle;
import android.os.SystemClock;
import android.text.TextUtils;
import com.alipay.sdk.R;
import com.alipay.sdk.app.PayResultActivity;
import com.alipay.sdk.m.o.b;
import com.alipay.sdk.m.u.g;
import com.alipay.sdk.m.u.h;
import com.alipay.sdk.m.w.a;
import com.alipay.sdk.m.y.f;
import com.alipay.sdk.m.y.i;
import com.alipay.sdk.m.y.j;
import com.alipay.sdk.m.y.m;
import com.alipay.sdk.m.y.n;
import com.alipay.sdk.m.y.o;
import com.alipay.sdk.util.H5PayResultModel;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.lang.ref.WeakReference;
import java.net.URLDecoder;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class PayTask {
    public static final Object h = i.class;
    public static long i;
    public Activity a;
    public com.alipay.sdk.m.b0.a b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f271c = "wappaygw.alipay.com/service/rest.htm";
    public final String d = "mclient.alipay.com/service/rest.htm";
    public final String e = "mclient.alipay.com/home/exterfaceAssign.htm";
    public final String f = "mclient.alipay.com/cashier/mobilepay.htm";
    public Map<String, e> g = new HashMap();

    public class b implements Runnable {
        public final /* synthetic */ String a;
        public final /* synthetic */ boolean b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ H5PayCallback f272c;

        public b(String str, boolean z, H5PayCallback h5PayCallback) {
            this.a = str;
            this.b = z;
            this.f272c = h5PayCallback;
        }

        @Override // java.lang.Runnable
        public void run() {
            H5PayResultModel h5PayResultModelH5Pay = PayTask.this.h5Pay(new com.alipay.sdk.m.w.a(PayTask.this.a, this.a, "payInterceptorWithUrl"), this.a, this.b);
            f.d(com.alipay.sdk.m.n.a.B, "inc finished: " + h5PayResultModelH5Pay.getResultCode());
            this.f272c.onPayResult(h5PayResultModelH5Pay);
        }
    }

    public class c implements i.f {
        public c() {
        }

        @Override // com.alipay.sdk.m.y.i.f
        public void a() {
            PayTask.this.dismissLoading();
        }

        @Override // com.alipay.sdk.m.y.i.f
        public void b() {
        }
    }

    public class d implements Runnable {
        public final /* synthetic */ com.alipay.sdk.m.w.a a;
        public final /* synthetic */ String b;

        public d(com.alipay.sdk.m.w.a aVar, String str) {
            this.a = aVar;
            this.b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            PayTask.this.b(this.a, this.b);
        }
    }

    public class e {
        public String a;
        public String b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f274c;
        public String d;

        public e() {
            this.a = "";
            this.b = "";
            this.f274c = "";
            this.d = "";
        }

        public String a() {
            return this.f274c;
        }

        public String b() {
            return this.a;
        }

        public String c() {
            return this.b;
        }

        public String d() {
            return this.d;
        }

        public void a(String str) {
            this.f274c = str;
        }

        public void b(String str) {
            this.a = str;
        }

        public void c(String str) {
            this.b = str;
        }

        public void d(String str) {
            this.d = str;
        }
    }

    public PayTask(Activity activity) {
        this.a = activity;
        com.alipay.sdk.m.w.b.c().a(this.a);
        this.b = new com.alipay.sdk.m.b0.a(activity, this.a.getString(R.string.loading_go_pay));
    }

    public static synchronized boolean fetchSdkConfig(Context context) {
        try {
            com.alipay.sdk.m.w.b.c().a(context);
            long jElapsedRealtime = SystemClock.elapsedRealtime() / 1000;
            if (jElapsedRealtime - i < com.alipay.sdk.m.o.b.i().e()) {
                return false;
            }
            i = jElapsedRealtime;
            com.alipay.sdk.m.o.b.i().a(com.alipay.sdk.m.w.a.f(), context.getApplicationContext(), false, 4);
            return true;
        } catch (Exception e2) {
            f.a(e2);
            return false;
        }
    }

    public final void b(com.alipay.sdk.m.w.a aVar, JSONObject jSONObject) {
        try {
            String strOptString = jSONObject.optString("tid");
            String strOptString2 = jSONObject.optString(com.alipay.sdk.m.x.a.j);
            if (TextUtils.isEmpty(strOptString) || TextUtils.isEmpty(strOptString2)) {
                return;
            }
            com.alipay.sdk.m.x.a.a(com.alipay.sdk.m.w.b.c().b()).a(strOptString, strOptString2);
        } catch (Throwable th) {
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.P, th);
        }
    }

    public final void c(com.alipay.sdk.m.w.a aVar, String str) {
        if (aVar.a() && com.alipay.sdk.m.o.b.i().g(aVar)) {
            new Thread(new d(aVar, str)).start();
        }
    }

    public void dismissLoading() {
        com.alipay.sdk.m.b0.a aVar = this.b;
        if (aVar != null) {
            aVar.a();
            this.b = null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0029 A[Catch: all -> 0x03ad, TRY_ENTER, TRY_LEAVE, TryCatch #3 {all -> 0x03ad, blocks: (B:4:0x0009, B:6:0x000f, B:18:0x0070, B:27:0x00c7, B:40:0x0120, B:42:0x0131, B:44:0x013f, B:48:0x015b, B:51:0x016d, B:64:0x01ba, B:57:0x0196, B:31:0x00d7, B:35:0x00e7, B:22:0x0080, B:13:0x0029), top: B:130:0x0009 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized java.lang.String fetchOrderInfoFromH5PayUrl(java.lang.String r15) {
        /*
            Method dump skipped, instruction units count: 955
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.app.PayTask.fetchOrderInfoFromH5PayUrl(java.lang.String):java.lang.String");
    }

    public synchronized String fetchTradeToken() {
        return j.a(new com.alipay.sdk.m.w.a(this.a, "", "fetchTradeToken"), this.a.getApplicationContext());
    }

    public String getVersion() {
        return "15.8.38";
    }

    public synchronized H5PayResultModel h5Pay(com.alipay.sdk.m.w.a aVar, String str, boolean z) {
        H5PayResultModel h5PayResultModel;
        h5PayResultModel = new H5PayResultModel();
        try {
            String[] strArrSplit = a(aVar, str, z).split(j.b);
            HashMap map = new HashMap();
            for (String str2 : strArrSplit) {
                int iIndexOf = str2.indexOf("={");
                if (iIndexOf >= 0) {
                    String strSubstring = str2.substring(0, iIndexOf);
                    map.put(strSubstring, a(str2, strSubstring));
                }
            }
            if (map.containsKey(m.a)) {
                h5PayResultModel.setResultCode(map.get(m.a));
            }
            h5PayResultModel.setReturnUrl(a(str, map));
            if (TextUtils.isEmpty(h5PayResultModel.getReturnUrl())) {
                com.alipay.sdk.m.m.a.b(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.n0, "");
            }
        } catch (Throwable th) {
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.o0, th);
            f.a(th);
        }
        return h5PayResultModel;
    }

    public synchronized String pay(String str, boolean z) {
        if (com.alipay.sdk.m.y.b.a()) {
            return com.alipay.sdk.m.l.b.b();
        }
        return a(new com.alipay.sdk.m.w.a(this.a, str, "pay"), str, z);
    }

    public synchronized boolean payInterceptorWithUrl(String str, boolean z, H5PayCallback h5PayCallback) {
        String strFetchOrderInfoFromH5PayUrl;
        strFetchOrderInfoFromH5PayUrl = fetchOrderInfoFromH5PayUrl(str);
        if (!TextUtils.isEmpty(strFetchOrderInfoFromH5PayUrl)) {
            f.d(com.alipay.sdk.m.n.a.B, "intercepted: " + strFetchOrderInfoFromH5PayUrl);
            new Thread(new b(strFetchOrderInfoFromH5PayUrl, z, h5PayCallback)).start();
        }
        return !TextUtils.isEmpty(strFetchOrderInfoFromH5PayUrl);
    }

    public synchronized Map<String, String> payV2(String str, boolean z) {
        String strA;
        com.alipay.sdk.m.w.a aVar;
        if (com.alipay.sdk.m.y.b.a()) {
            strA = com.alipay.sdk.m.l.b.b();
            aVar = null;
        } else {
            com.alipay.sdk.m.w.a aVar2 = new com.alipay.sdk.m.w.a(this.a, str, "payV2");
            strA = a(aVar2, str, z);
            aVar = aVar2;
        }
        return m.a(aVar, strA);
    }

    public void showLoading() {
        com.alipay.sdk.m.b0.a aVar = this.b;
        if (aVar != null) {
            aVar.d();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:101:0x032e A[Catch: all -> 0x036f, DONT_GENERATE, FINALLY_INSNS, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:104:0x0350 A[Catch: all -> 0x036f, DONT_GENERATE, FINALLY_INSNS, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:133:? A[Catch: all -> 0x036f, DONT_GENERATE, FINALLY_INSNS, SYNTHETIC, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x0112 A[Catch: all -> 0x036f, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:40:0x011c A[Catch: all -> 0x036f, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0172 A[Catch: all -> 0x036f, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x01e7 A[Catch: all -> 0x036f, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:68:0x01f1 A[Catch: all -> 0x036f, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0247 A[Catch: all -> 0x036f, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:96:0x02ce A[Catch: all -> 0x036f, DONT_GENERATE, FINALLY_INSNS, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:98:0x02d8 A[Catch: all -> 0x036f, DONT_GENERATE, FINALLY_INSNS, TryCatch #8 {, blocks: (B:4:0x000d, B:6:0x0026, B:7:0x0029, B:9:0x003b, B:11:0x004f, B:12:0x0053, B:14:0x0074, B:16:0x007c, B:17:0x007f, B:19:0x0083, B:21:0x008b, B:22:0x0098, B:24:0x00a0, B:28:0x00df, B:30:0x00e9, B:37:0x010f, B:38:0x0112, B:40:0x011c, B:41:0x012a, B:43:0x0172, B:44:0x017f, B:46:0x0194, B:48:0x019a, B:81:0x027e, B:52:0x01a7, B:82:0x0287, B:56:0x01b4, B:58:0x01be, B:65:0x01e4, B:66:0x01e7, B:68:0x01f1, B:69:0x01ff, B:71:0x0247, B:72:0x0254, B:74:0x0269, B:76:0x026f, B:80:0x027b, B:86:0x029b, B:88:0x02a5, B:95:0x02cb, B:96:0x02ce, B:98:0x02d8, B:99:0x02e6, B:101:0x032e, B:102:0x033b, B:104:0x0350, B:106:0x0356, B:111:0x0365, B:110:0x0362, B:112:0x036e, B:13:0x006f, B:107:0x035b, B:60:0x01ca, B:62:0x01db, B:49:0x019f, B:90:0x02b1, B:92:0x02c2, B:77:0x0274, B:55:0x01ad, B:27:0x00b0, B:32:0x00f5, B:34:0x0106), top: B:132:0x000d, inners: #0, #1, #2, #3, #4, #5, #6, #7 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final synchronized java.lang.String a(com.alipay.sdk.m.w.a r13, java.lang.String r14, boolean r15) {
        /*
            Method dump skipped, instruction units count: 882
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.app.PayTask.a(com.alipay.sdk.m.w.a, java.lang.String, boolean):java.lang.String");
    }

    public final void b(com.alipay.sdk.m.w.a aVar, String str) {
        f.b(com.alipay.sdk.m.n.a.B, "requestPreheatPay");
        com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "requestPreheatStart", aVar.g());
        try {
            f.b(com.alipay.sdk.m.n.a.B, "requestPreheatPay respData:" + new h().a(aVar, this.a.getApplicationContext(), str).c());
        } catch (Throwable th) {
            f.a(th);
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "requestPreheatError", th);
        }
        com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "requestPreheatEnd", aVar.g());
    }

    public final void a(com.alipay.sdk.m.w.a aVar) {
        WeakReference<Context> weakReference;
        if (com.alipay.sdk.m.o.b.i().c(null)) {
            return;
        }
        f.d(com.alipay.sdk.m.n.a.B, "unbindRegisterAppService registerAppServiceConnectSuccess=" + AlipayApi.e);
        com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "registerApp", "unbindServiceStart");
        if (AlipayApi.d != null && AlipayApi.e && (weakReference = AlipayApi.f) != null && weakReference.get() != null) {
            try {
                AlipayApi.f.get().unbindService(AlipayApi.d);
                com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "registerApp", "unbindServiceEnd");
            } catch (Throwable th) {
                f.a(th);
                com.alipay.sdk.m.m.a.a(aVar, "wr", "registerAppUnbindServiceError", th);
            }
        }
        AlipayApi.f = null;
        AlipayApi.e = false;
        AlipayApi.d = null;
    }

    public static String a(Context context) {
        String str;
        String str2;
        PackageInfo packageInfo;
        try {
            packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            str = packageInfo.versionName;
        } catch (Exception e2) {
            e = e2;
            str = "";
        }
        try {
            str2 = packageInfo.packageName;
        } catch (Exception e3) {
            e = e3;
            f.a(e);
            str2 = "";
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(com.alipay.sdk.m.w.a.t, com.alipay.sdk.m.n.a.h);
            jSONObject.put(com.alipay.sdk.m.w.a.u, "and_lite");
            jSONObject.put(com.alipay.sdk.m.w.a.v, "h.a.3.8.38");
            jSONObject.put(com.alipay.sdk.m.w.a.w, str2);
            jSONObject.put(com.alipay.sdk.m.w.a.y, str);
            jSONObject.put(com.alipay.sdk.m.w.a.z, System.currentTimeMillis());
            if (!TextUtils.isEmpty("sc")) {
                jSONObject.put("sc", "h5tonative");
            }
            return jSONObject.toString();
        } catch (Throwable th) {
            f.a(th);
            return "";
        }
    }

    public static final String a(String... strArr) {
        if (strArr == null) {
            return "";
        }
        for (String str : strArr) {
            if (!TextUtils.isEmpty(str)) {
                return str;
            }
        }
        return "";
    }

    public final boolean a(boolean z, boolean z2, String str, StringBuilder sb, Map<String, String> map, String... strArr) {
        String str2;
        int length = strArr.length;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                str2 = "";
                break;
            }
            String str3 = strArr[i2];
            if (!TextUtils.isEmpty(map.get(str3))) {
                str2 = map.get(str3);
                break;
            }
            i2++;
        }
        if (TextUtils.isEmpty(str2)) {
            return !z2;
        }
        if (z) {
            sb.append(com.alipay.sdk.m.w.a.p);
            sb.append(str);
            sb.append("=\"");
            sb.append(str2);
            sb.append("\"");
            return true;
        }
        sb.append(str);
        sb.append("=\"");
        sb.append(str2);
        sb.append("\"");
        return true;
    }

    public final String a(String str, Map<String, String> map) throws UnsupportedEncodingException {
        boolean zEquals = "9000".equals(map.get(m.a));
        String str2 = map.get("result");
        e eVarRemove = this.g.remove(str);
        if (map.containsKey("callBackUrl")) {
            return map.get("callBackUrl");
        }
        if (str2.length() > 15) {
            String strA = a(o.a("&callBackUrl=\"", "\"", str2), o.a("&call_back_url=\"", "\"", str2), o.a(com.alipay.sdk.m.n.a.v, "\"", str2), URLDecoder.decode(o.a(com.alipay.sdk.m.n.a.w, com.alipay.sdk.m.w.a.p, str2), "utf-8"), URLDecoder.decode(o.a("&callBackUrl=", com.alipay.sdk.m.w.a.p, str2), "utf-8"), o.a("call_back_url=\"", "\"", str2));
            if (!TextUtils.isEmpty(strA)) {
                return strA;
            }
        }
        if (eVarRemove != null) {
            String strB = zEquals ? eVarRemove.b() : eVarRemove.c();
            if (!TextUtils.isEmpty(strB)) {
                return strB;
            }
        }
        if (eVarRemove != null) {
            return com.alipay.sdk.m.o.b.i().s();
        }
        return "";
    }

    public final String a(String str, String str2) {
        String str3 = str2 + "={";
        return str.substring(str.indexOf(str3) + str3.length(), str.lastIndexOf("}"));
    }

    public final i.f a() {
        return new c();
    }

    public final String a(String str, com.alipay.sdk.m.w.a aVar) {
        String strA = aVar.a(str);
        f.b(com.alipay.sdk.m.n.a.B, "payResult orderInfo=" + strA);
        if (strA.contains("paymethod=\"expressGateway\"")) {
            return a(aVar, strA);
        }
        List<b.C0025b> listM = com.alipay.sdk.m.o.b.i().m();
        if (!com.alipay.sdk.m.o.b.i().g || listM == null) {
            listM = com.alipay.sdk.m.l.a.d;
        }
        if (o.a(aVar, (Context) this.a, listM, true)) {
            i iVar = new i(this.a, aVar, a());
            f.d(com.alipay.sdk.m.n.a.B, "pay inner started: " + strA);
            c(aVar, strA);
            String strA2 = iVar.a(strA, false);
            if (!TextUtils.isEmpty(strA2)) {
                if (strA2.contains("resultStatus={" + com.alipay.sdk.m.l.c.ACTIVITY_NOT_START_EXIT.b() + "}")) {
                    o.a("alipaySdk", com.alipay.sdk.m.n.b.q, this.a, aVar);
                    strA2 = iVar.a(strA, true);
                }
            }
            f.d(com.alipay.sdk.m.n.a.B, "pay inner raw result: " + strA2);
            iVar.a();
            boolean zY = com.alipay.sdk.m.o.b.i().y();
            if (!TextUtils.equals(strA2, "failed") && !TextUtils.equals(strA2, i.k) && (!zY || !aVar.i())) {
                if (TextUtils.isEmpty(strA2)) {
                    return com.alipay.sdk.m.l.b.a();
                }
                if (!strA2.contains(PayResultActivity.b)) {
                    return strA2;
                }
                com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.k0);
                return a(aVar, strA, listM, strA2, this.a);
            }
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.i0);
            return a(aVar, strA);
        }
        com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.j0);
        return a(aVar, strA);
    }

    public static String a(com.alipay.sdk.m.w.a aVar, String str, List<b.C0025b> list, String str2, Activity activity) {
        o.c cVarA = o.a(aVar, activity, list);
        if (cVarA == null || cVarA.a(aVar) || cVarA.a() || !TextUtils.equals(cVarA.a.packageName, "hk.alipay.wallet")) {
            return str2;
        }
        f.b(com.alipay.sdk.m.n.a.B, "PayTask not_login");
        String strValueOf = String.valueOf(str.hashCode());
        Object obj = new Object();
        HashMap<String, Object> map = PayResultActivity.f270c;
        map.put(strValueOf, obj);
        Intent intent = new Intent(activity, (Class<?>) PayResultActivity.class);
        intent.putExtra(PayResultActivity.f, str);
        intent.putExtra(PayResultActivity.g, activity.getPackageName());
        intent.putExtra(PayResultActivity.e, strValueOf);
        a.C0037a.a(aVar, intent);
        activity.startActivity(intent);
        synchronized (map.get(strValueOf)) {
            try {
                f.b(com.alipay.sdk.m.n.a.B, "PayTask wait");
                map.get(strValueOf).wait();
            } catch (InterruptedException unused) {
                f.b(com.alipay.sdk.m.n.a.B, "PayTask interrupted");
                return com.alipay.sdk.m.l.b.a();
            }
        }
        String str3 = PayResultActivity.b.b;
        f.b(com.alipay.sdk.m.n.a.B, "PayTask ret: " + str3);
        return str3;
    }

    public final String a(com.alipay.sdk.m.w.a aVar, String str) {
        com.alipay.sdk.m.t.b bVarA;
        JSONObject jSONObjectOptJSONObject;
        JSONObject jSONObjectOptJSONObject2;
        showLoading();
        com.alipay.sdk.m.l.c cVarA = null;
        try {
            try {
                com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "h5CashierRequest");
                if (com.alipay.sdk.m.o.b.i().f(aVar)) {
                    com.alipay.sdk.m.r.b.e().a(aVar);
                    bVarA = new com.alipay.sdk.m.u.d().a(aVar, this.a.getApplicationContext(), str, n.a());
                } else {
                    bVarA = new g().a(aVar, this.a.getApplicationContext(), str);
                }
                JSONObject jSONObjectC = bVarA.c();
                com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "h5CashierResponse");
                String strOptString = jSONObjectC.optString("end_code", null);
                JSONObject jSONObjectOptJSONObject3 = (!com.alipay.sdk.m.o.b.i().f(null) || (jSONObjectOptJSONObject = jSONObjectC.optJSONObject("data")) == null || (jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject(com.alipay.sdk.m.n.c.f307c)) == null) ? null : jSONObjectOptJSONObject2.optJSONObject(com.alipay.sdk.m.n.c.d);
                if (jSONObjectOptJSONObject3 == null) {
                    jSONObjectOptJSONObject3 = jSONObjectC.optJSONObject(com.alipay.sdk.m.n.c.f307c).optJSONObject(com.alipay.sdk.m.n.c.d);
                }
                List<com.alipay.sdk.m.v.b> listA = com.alipay.sdk.m.v.b.a(jSONObjectOptJSONObject3);
                for (int i2 = 0; i2 < listA.size(); i2++) {
                    if (listA.get(i2).a() == com.alipay.sdk.m.v.a.Update) {
                        com.alipay.sdk.m.v.b.a(listA.get(i2));
                    }
                }
                b(aVar, jSONObjectC);
                dismissLoading();
                com.alipay.sdk.m.m.a.a(this.a, aVar, str, aVar.d);
                for (int i3 = 0; i3 < listA.size(); i3++) {
                    com.alipay.sdk.m.v.b bVar = listA.get(i3);
                    if (bVar.a() == com.alipay.sdk.m.v.a.WapPay) {
                        return a(aVar, bVar);
                    }
                    if (bVar.a() == com.alipay.sdk.m.v.a.OpenWeb) {
                        return a(aVar, bVar, strOptString);
                    }
                    if (com.alipay.sdk.m.o.b.i().f(null) && bVar.a() == com.alipay.sdk.m.v.a.LocalWebPay) {
                        return a(aVar, jSONObjectC);
                    }
                }
            } finally {
                dismissLoading();
                com.alipay.sdk.m.m.a.a(this.a, aVar, str, aVar.d);
            }
        } catch (IOException e2) {
            cVarA = com.alipay.sdk.m.l.c.a(com.alipay.sdk.m.l.c.NETWORK_ERROR.b());
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.k, e2);
            dismissLoading();
            com.alipay.sdk.m.m.a.a(this.a, aVar, str, aVar.d);
        } catch (Throwable th) {
            f.a(th);
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.B, th);
            dismissLoading();
            com.alipay.sdk.m.m.a.a(this.a, aVar, str, aVar.d);
        }
        if (cVarA == null) {
            cVarA = com.alipay.sdk.m.l.c.a(com.alipay.sdk.m.l.c.FAILED.b());
        }
        return com.alipay.sdk.m.l.b.a(cVarA.b(), cVarA.a(), "");
    }

    public final String a(com.alipay.sdk.m.w.a aVar, JSONObject jSONObject) {
        f.b(com.alipay.sdk.m.n.a.B, "processLocalWebPay");
        Intent intent = new Intent(this.a, (Class<?>) H5PayActivity.class);
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data").optJSONObject("local_web_pay_data");
            String strOptString = jSONObjectOptJSONObject.optString("h5_cashier_url");
            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("h5_local_data");
            String strOptString2 = jSONObjectOptJSONObject2.optString("sha256", "");
            String strOptString3 = jSONObjectOptJSONObject2.optString("source_url", "");
            String strOptString4 = jSONObjectOptJSONObject2.optString("update_strategy");
            com.alipay.sdk.m.r.b.e().a(new com.alipay.sdk.m.r.a(strOptString2, strOptString3, strOptString4));
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "h5LocalDataUpdateStrategy", strOptString4);
            intent.putExtra("url", strOptString);
            intent.putExtra("version", com.alipay.sdk.m.b0.c.f280c);
            intent.putExtra("cashierBizData", jSONObject.toString());
            a.C0037a.a(aVar, intent);
            this.a.startActivity(intent);
            Object obj = h;
            synchronized (obj) {
                try {
                    obj.wait();
                } catch (InterruptedException e2) {
                    f.a(e2);
                    return com.alipay.sdk.m.l.b.a();
                }
            }
            String strD = com.alipay.sdk.m.l.b.d();
            return TextUtils.isEmpty(strD) ? com.alipay.sdk.m.l.b.a() : strD;
        } catch (Throwable th) {
            f.a(th);
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "processLocalWebPay", th);
            return com.alipay.sdk.m.l.b.a();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x008f, code lost:
    
        r0 = r6.c();
        r11 = com.alipay.sdk.m.l.b.a(java.lang.Integer.valueOf(r0[1]).intValue(), r0[0], com.alipay.sdk.m.y.o.e(r10, r0[2]));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.String a(com.alipay.sdk.m.w.a r10, com.alipay.sdk.m.v.b r11, java.lang.String r12) {
        /*
            Method dump skipped, instruction units count: 274
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.app.PayTask.a(com.alipay.sdk.m.w.a, com.alipay.sdk.m.v.b, java.lang.String):java.lang.String");
    }

    public final String a(com.alipay.sdk.m.w.a aVar, com.alipay.sdk.m.v.b bVar) {
        String[] strArrC = bVar.c();
        Intent intent = new Intent(this.a, (Class<?>) H5PayActivity.class);
        Bundle bundle = new Bundle();
        bundle.putString("url", strArrC[0]);
        if (strArrC.length == 2) {
            bundle.putString("cookie", strArrC[1]);
        }
        intent.putExtras(bundle);
        a.C0037a.a(aVar, intent);
        this.a.startActivity(intent);
        Object obj = h;
        synchronized (obj) {
            try {
                obj.wait();
            } catch (InterruptedException e2) {
                f.a(e2);
                return com.alipay.sdk.m.l.b.a();
            }
        }
        String strD = com.alipay.sdk.m.l.b.d();
        return TextUtils.isEmpty(strD) ? com.alipay.sdk.m.l.b.a() : strD;
    }
}
