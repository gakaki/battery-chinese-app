package io.dcloud.p058h.p066c.p070c.p072b.p073b;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import android.util.Base64;
import com.facebook.common.callercontext.ContextChain;
import com.taobao.weex.common.WXConfig;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import io.dcloud.common.util.CreateShortResultReceiver;
import io.dcloud.common.util.net.NetWork;
import io.dcloud.p058h.p059a.p061d.p062b.C2461a;
import io.dcloud.p058h.p059a.p061d.p062b.C2467g;
import io.dcloud.p058h.p059a.p061d.p062b.C2469i;
import io.dcloud.p058h.p059a.p061d.p062b.C2470j;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2500c;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2502e;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2503f;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2505h;
import io.dcloud.p058h.p066c.p070c.p076c.C2506a;
import io.dcloud.p058h.p066c.p070c.p076c.C2507b;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.b */
/* JADX INFO: loaded from: classes.dex */
public class C2493b {

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.b$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a extends ArrayList<C2506a.a> {
        a() {
            addAll(C2507b.f6546a);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.b$b */
    /* JADX INFO: loaded from: classes2.dex */
    class b implements C2506a.b {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6506a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ HashMap f6507b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String[] f6508c;

        b(String str, HashMap map, String[] strArr) {
            this.f6506a = str;
            this.f6507b = map;
            this.f6508c = strArr;
        }

        @Override // io.dcloud.p058h.p066c.p070c.p076c.C2506a.b
        /* JADX INFO: renamed from: a */
        public void mo6768a(C2506a.a aVar) {
        }

        @Override // io.dcloud.p058h.p066c.p070c.p076c.C2506a.b
        /* JADX INFO: renamed from: b */
        public boolean mo6769b(C2506a.a aVar) {
            byte[] bArrM6552a = C2476d.m6552a(aVar.m6833b(), this.f6506a, (HashMap<String, String>) this.f6507b, this.f6508c);
            if (bArrM6552a == null) {
                return false;
            }
            String str = new String(bArrM6552a, StandardCharsets.UTF_8);
            if (TextUtils.isEmpty(str)) {
                return true;
            }
            C2668e.m7497c("uniAD-Commit_A", str);
            return true;
        }

        @Override // io.dcloud.p058h.p066c.p070c.p076c.C2506a.b
        public void onNoOnePicked() {
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.b$c */
    /* JADX INFO: loaded from: classes2.dex */
    class c extends ArrayList<C2506a.a> {
        c() {
            addAll(C2507b.f6551f);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.b$d */
    /* JADX INFO: loaded from: classes2.dex */
    class d implements C2506a.b {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6509a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ HashMap f6510b;

        d(String str, HashMap map) {
            this.f6509a = str;
            this.f6510b = map;
        }

        @Override // io.dcloud.p058h.p066c.p070c.p076c.C2506a.b
        /* JADX INFO: renamed from: a */
        public void mo6768a(C2506a.a aVar) {
        }

        @Override // io.dcloud.p058h.p066c.p070c.p076c.C2506a.b
        /* JADX INFO: renamed from: b */
        public boolean mo6769b(C2506a.a aVar) {
            byte[] bArrM6549a = C2476d.m6549a(aVar.m6833b(), this.f6509a, (HashMap<String, String>) this.f6510b);
            if (bArrM6549a == null) {
                return false;
            }
            String str = new String(bArrM6549a, StandardCharsets.UTF_8);
            if (TextUtils.isEmpty(str)) {
                return true;
            }
            C2668e.m7497c("uniAD-Commit_F", str);
            return true;
        }

        @Override // io.dcloud.p058h.p066c.p070c.p076c.C2506a.b
        public void onNoOnePicked() {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m6763a(Context context, String str, String str2, String str3, int i, String str4) {
        m6765a(context, null, null, str2, str, str3, i, str4, null, null, null);
    }

    /* JADX INFO: renamed from: b */
    private static Map<String, Object> m6767b(Context context, String str, String str2, int i, String str3, HashMap<String, Object> map) {
        String strEncode;
        String str4;
        try {
            strEncode = URLEncoder.encode(Build.MODEL, "utf-8");
        } catch (UnsupportedEncodingException unused) {
            strEncode = "";
        }
        try {
            str4 = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName;
        } catch (Exception unused2) {
            str4 = "";
        }
        String strM6823a = C2505h.m6823a(context, true, true);
        HashMap map2 = new HashMap();
        map2.put(ContextChain.TAG_PRODUCT, "a");
        map2.put("appid", str);
        map2.put(CreateShortResultReceiver.KEY_VERSIONNAME, str4);
        map2.put("at", Integer.valueOf(i));
        map2.put("psdk", Integer.valueOf(C2500c.m6793c()));
        map2.put(WXConfig.f4647os, Integer.valueOf(Build.VERSION.SDK_INT));
        map2.put("adpid", str3);
        if (strM6823a.endsWith("&ie=1")) {
            strM6823a = strM6823a.replace("&ie=1", "");
            map2.put("ie", 1);
        } else if (strM6823a.endsWith("&ie=0")) {
            strM6823a = strM6823a.replace("&ie=0", "");
            map2.put("ie", 0);
        }
        map2.put("imei", strM6823a);
        map2.put("md", strEncode);
        map2.put("vd", Build.MANUFACTURER);
        map2.put("net", C2469i.m6526d(context));
        map2.put("vb", C2500c.m6790a());
        map2.put("t", Long.valueOf(System.currentTimeMillis()));
        map2.put("mc", C2500c.m6791a(context));
        map2.put("paid", str2);
        map2.put("oaid", C2467g.m6510a().m6514c(context));
        if (map != null) {
            map2.putAll(map);
        }
        return map2;
    }

    /* JADX INFO: renamed from: a */
    public static void m6765a(Context context, String str, String str2, String str3, String str4, String str5, int i, String str6, HashMap<String, Object> map, String str7, String str8) {
        m6764a(context, str4, str3, str5, i, null, null, null, str, str2, str6, null, map, str7, str8, null, null);
    }

    /* JADX INFO: renamed from: a */
    public static void m6766a(Context context, String str, String str2, String str3, String str4, String str5, int i, String str6, HashMap<String, Object> map, String str7, String str8, String str9, String str10) {
        m6764a(context, str4, str3, str5, i, null, null, null, str, str2, str6, null, map, str7, str8, str9, str10);
    }

    /* JADX INFO: renamed from: a */
    public static void m6764a(Context context, String str, String str2, String str3, int i, String str4, String str5, JSONObject jSONObject, String str6, String str7, String str8, String str9, HashMap<String, Object> map, String str10, String str11, String str12, String str13) {
        String strEncode;
        JSONObject jSONObjectOptJSONObject;
        Map<String, Object> mapM6767b = m6767b(context, str, str3, i, str8, map);
        if (str10 != null) {
            mapM6767b.put("rid", str10);
        }
        if (str11 != null) {
            mapM6767b.put("cpm", str11);
        }
        if (str6 != null) {
            mapM6767b.put("mediaId", str6);
        }
        if (str12 != null) {
            mapM6767b.put("csv", str12);
        }
        if (str13 != null) {
            mapM6767b.put("cav", str13);
        }
        if (str7 != null) {
            mapM6767b.put("slotId", str7);
        }
        if (i == 32) {
            mapM6767b.put("dec", str4);
            mapM6767b.put("dem", str5);
        }
        if (i == 41 && jSONObject != null && str6 == null) {
            if (jSONObject.has(WXBasicComponentType.IMG)) {
                mapM6767b.put(WXBasicComponentType.IMG, C2503f.m6812a(jSONObject.optString(WXBasicComponentType.IMG)).toLowerCase(Locale.ENGLISH));
            }
            if (jSONObject.has("dw")) {
                mapM6767b.put("dw", jSONObject.optString("dw"));
            }
            if (jSONObject.has("dh")) {
                mapM6767b.put("dh", jSONObject.optString("dh"));
            }
            if (jSONObject.has("click_coord") && (jSONObjectOptJSONObject = jSONObject.optJSONObject("click_coord")) != null) {
                mapM6767b.put("click_coord", jSONObjectOptJSONObject.toString());
            }
        }
        mapM6767b.put("tid", str2);
        HashMap map2 = new HashMap();
        map2.put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded;charset=utf-8");
        try {
            strEncode = URLEncoder.encode(Base64.encodeToString(C2461a.m6452b(C2470j.m6528a(new JSONObject(mapM6767b).toString()), C2502e.m6811b(), C2502e.m6809a()), 2), "utf-8");
        } catch (UnsupportedEncodingException unused) {
            strEncode = null;
        }
        C2506a.m6828a().m6830a(context, new a(), "CAA_" + i, new b("edata=" + strEncode, map2, new String[1]));
    }

    /* JADX INFO: renamed from: a */
    public static void m6762a(Context context, String str, String str2, int i, String str3, HashMap<String, Object> map) {
        String strEncode;
        try {
            strEncode = URLEncoder.encode(Base64.encodeToString(C2461a.m6452b(C2470j.m6528a(new JSONObject(m6767b(context, str, str2, i, str3, map)).toString()), C2502e.m6811b(), C2502e.m6809a()), 2), "utf-8");
        } catch (UnsupportedEncodingException unused) {
            strEncode = null;
        }
        HashMap map2 = new HashMap();
        map2.put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded;charset=utf-8");
        C2506a.m6828a().m6830a(context, new c(), "RSP", new d("edata=" + strEncode, map2));
    }
}
