package io.dcloud.p058h.p059a.p061d;

import android.content.Context;
import android.text.TextUtils;
import android.util.Base64;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.net.NetWork;
import io.dcloud.p058h.p059a.p060c.AbstractC2459a;
import io.dcloud.p058h.p059a.p061d.p062b.C2461a;
import io.dcloud.p058h.p059a.p061d.p062b.C2468h;
import io.dcloud.p058h.p059a.p061d.p062b.C2469i;
import io.dcloud.p058h.p059a.p061d.p062b.C2470j;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.sdk.base.entry.AdData;
import io.dcloud.sdk.base.entry.C2644a;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Iterator;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.a.d.a */
/* JADX INFO: loaded from: classes.dex */
public class C2460a extends AbstractC2459a {

    /* JADX INFO: renamed from: e */
    ExecutorService f6282e;

    /* JADX INFO: renamed from: f */
    private String f6283f;

    /* JADX INFO: renamed from: g */
    private String f6284g;

    /* JADX INFO: renamed from: h */
    private String f6285h;

    /* JADX INFO: renamed from: i */
    private String f6286i;

    /* JADX INFO: renamed from: j */
    private String f6287j;

    /* JADX INFO: renamed from: k */
    private JSONObject f6288k;

    /* JADX INFO: renamed from: l */
    private HashMap<String, String> f6289l;

    /* JADX INFO: renamed from: m */
    private String f6290m;

    /* JADX INFO: renamed from: n */
    private String f6291n;

    /* JADX INFO: renamed from: io.dcloud.h.a.d.a$a */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6292a;

        a(String str) {
            this.f6292a = str;
        }

        /* JADX INFO: renamed from: io.dcloud.h.a.d.a$a$a, reason: collision with other inner class name */
        /* JADX INFO: loaded from: classes2.dex */
        class C3470a implements AdData.InterfaceC2643e {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ AdData f6294a;

            C3470a(AdData adData) {
                this.f6294a = adData;
            }

            @Override // io.dcloud.sdk.base.entry.AdData.InterfaceC2643e
            /* JADX INFO: renamed from: a */
            public void mo6448a() {
                ((AbstractC2459a) C2460a.this).f6277d = this.f6294a;
                C2460a.this.m6422a();
            }

            @Override // io.dcloud.sdk.base.entry.AdData.InterfaceC2643e
            /* JADX INFO: renamed from: a */
            public void mo6449a(int i, String str) {
                try {
                } catch (Exception unused) {
                }
                for (C2644a c2644a : C2468h.m6515a().m6521b(C2460a.this.m6425b()).values()) {
                    if (!c2644a.m7395b()) {
                        AdData adData = new AdData();
                        c2644a.m7392a(C2460a.this.m6425b(), adData);
                        if (adData.m7383n() && adData.m7382m() && adData.m7371c().equals(C2460a.this.f6283f) && adData.m7379j().equals(C2460a.this.f6285h) && ((AbstractC2459a) C2460a.this).f6277d == null) {
                            ((AbstractC2459a) C2460a.this).f6277d = adData;
                            C2460a.this.m6422a();
                            return;
                        }
                        C2460a.this.m6423a(i, str);
                    }
                    C2468h.m6515a().m6522b(C2460a.this.m6425b(), c2644a.m7391a());
                }
                C2460a.this.m6423a(i, str);
            }
        }

        @Override // java.lang.Runnable
        public void run() {
            String[] strArr = new String[1];
            byte[] bArrM6552a = C2476d.m6552a(C2460a.this.f6284g, this.f6292a, (HashMap<String, String>) C2460a.this.f6289l, strArr);
            if (bArrM6552a == null) {
                C2460a c2460a = C2460a.this;
                StringBuilder sb = new StringBuilder("网络请求失败：");
                String str = strArr[0];
                if (str == null) {
                    str = "data null";
                }
                sb.append(str);
                c2460a.m6423a(60003, sb.toString());
                return;
            }
            try {
                JSONObject jSONObject = new JSONObject(new String(bArrM6552a));
                AdData adData = new AdData();
                adData.m7372c(C2460a.this.m6425b());
                jSONObject.put("appid", C2460a.this.f6283f);
                jSONObject.put("adpid", ((AbstractC2459a) C2460a.this).f6276c);
                jSONObject.put("tid", C2460a.this.f6285h);
                jSONObject.put("did", C2460a.this.f6290m);
                jSONObject.put("adid", C2460a.this.f6291n);
                adData.m7367a(jSONObject, new C3470a(adData), true);
            } catch (JSONException e) {
                C2460a.this.m6423a(60006, e.getMessage());
            }
        }
    }

    public C2460a(AbstractC2459a.c cVar, Context context, String str, String str2, String str3, String str4) {
        this(cVar, context, str2);
        this.f6286i = str3;
        this.f6287j = str4;
        try {
            JSONObject jSONObject = new JSONObject(str);
            this.f6290m = jSONObject.optString("did");
            this.f6291n = jSONObject.optString("adid");
            this.f6284g = jSONObject.optString("url");
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(AbsoluteConst.XML_APP);
            this.f6288k = jSONObjectOptJSONObject;
            this.f6283f = jSONObjectOptJSONObject.optString("app_id");
            this.f6285h = jSONObject.optString("tid");
            JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject(WXBasicComponentType.HEADER);
            if (jSONObjectOptJSONObject2 == null || jSONObjectOptJSONObject2.length() <= 0) {
                return;
            }
            this.f6289l = new HashMap<>();
            Iterator<String> itKeys = jSONObjectOptJSONObject2.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                this.f6289l.put(next, jSONObjectOptJSONObject2.optString(next));
            }
        } catch (JSONException unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    public void m6447c() {
        if (TextUtils.isEmpty(this.f6284g)) {
            m6423a(60001, "广告请求地址出错");
            return;
        }
        JSONObject jSONObject = this.f6288k;
        if (jSONObject != null && jSONObject.length() > 0) {
            if (!TextUtils.isEmpty(this.f6276c)) {
                try {
                    this.f6288k.put("adp_id", this.f6276c);
                } catch (JSONException unused) {
                }
            }
            JSONObject jSONObjectM6523a = C2469i.m6523a(m6425b());
            try {
                jSONObjectM6523a.put(AbsoluteConst.XML_APP, this.f6288k);
            } catch (JSONException unused2) {
            }
            String string = jSONObjectM6523a.toString();
            if ("1".equals(this.f6286i)) {
                try {
                    JSONObject jSONObject2 = new JSONObject(this.f6287j);
                    jSONObject2.optString("method");
                    String strEncodeToString = Base64.encodeToString(C2461a.m6452b(C2470j.m6528a(string), jSONObject2.optString(IApp.ConfigProperty.CONFIG_KEY), jSONObject2.optString("iv")), 2);
                    try {
                        strEncodeToString = URLEncoder.encode(strEncodeToString, "utf-8");
                    } catch (UnsupportedEncodingException unused3) {
                    }
                    string = "edata=" + strEncodeToString;
                } catch (Exception unused4) {
                }
            } else {
                if (this.f6289l == null) {
                    this.f6289l = new HashMap<>();
                }
                if (!this.f6289l.containsKey(NetWork.CONTENT_TYPE)) {
                    this.f6289l.put(NetWork.CONTENT_TYPE, "application/json");
                }
            }
            this.f6282e.execute(new a(string));
            return;
        }
        m6423a(60002, "广告配置异常");
    }

    private C2460a(AbstractC2459a.c cVar, Context context, String str) {
        super(cVar, context, str);
        this.f6282e = Executors.newSingleThreadExecutor();
        this.f6283f = "";
        this.f6284g = "";
        this.f6286i = "";
        this.f6287j = "";
    }
}
