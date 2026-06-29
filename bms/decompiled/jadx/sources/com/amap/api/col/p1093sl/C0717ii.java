package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.os.SystemClock;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.AbstractC0792lc;
import com.amap.api.col.p1093sl.C0788kz;
import com.amap.api.maps.AMapException;
import com.amap.apis.utils.core.api.AMapUtilCoreApi;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.adapter.util.Logger;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.InterfaceAddress;
import java.net.NetworkInterface;
import java.net.URLDecoder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Queue;
import java.util.Vector;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import kotlinx.coroutines.DebugKt;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ii */
/* JADX INFO: compiled from: AuthConfigManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0717ii {

    /* JADX INFO: renamed from: D */
    private static volatile boolean f1474D = false;

    /* JADX INFO: renamed from: a */
    public static int f1476a = -1;

    /* JADX INFO: renamed from: b */
    public static String f1477b = "";

    /* JADX INFO: renamed from: c */
    public static Context f1478c = null;

    /* JADX INFO: renamed from: k */
    private static String f1486k = "6";

    /* JADX INFO: renamed from: l */
    private static String f1487l = "4";

    /* JADX INFO: renamed from: m */
    private static String f1488m = "9";

    /* JADX INFO: renamed from: n */
    private static String f1489n = "8";

    /* JADX INFO: renamed from: o */
    private static volatile boolean f1490o = true;

    /* JADX INFO: renamed from: p */
    private static Vector<e> f1491p = new Vector<>();

    /* JADX INFO: renamed from: q */
    private static Map<String, Integer> f1492q = new HashMap();

    /* JADX INFO: renamed from: r */
    private static String f1493r = null;

    /* JADX INFO: renamed from: s */
    private static long f1494s = 0;

    /* JADX INFO: renamed from: d */
    public static volatile boolean f1479d = false;

    /* JADX INFO: renamed from: t */
    private static volatile ConcurrentHashMap<String, g> f1495t = new ConcurrentHashMap<>(8);

    /* JADX INFO: renamed from: u */
    private static volatile ConcurrentHashMap<String, Long> f1496u = new ConcurrentHashMap<>(8);

    /* JADX INFO: renamed from: v */
    private static volatile ConcurrentHashMap<String, d> f1497v = new ConcurrentHashMap<>(8);

    /* JADX INFO: renamed from: w */
    private static boolean f1498w = false;

    /* JADX INFO: renamed from: x */
    private static boolean f1499x = false;

    /* JADX INFO: renamed from: e */
    public static int f1480e = 5000;

    /* JADX INFO: renamed from: f */
    public static boolean f1481f = true;

    /* JADX INFO: renamed from: g */
    public static boolean f1482g = false;

    /* JADX INFO: renamed from: y */
    private static int f1500y = 3;

    /* JADX INFO: renamed from: h */
    public static boolean f1483h = true;

    /* JADX INFO: renamed from: i */
    public static boolean f1484i = false;

    /* JADX INFO: renamed from: z */
    private static int f1501z = 3;

    /* JADX INFO: renamed from: j */
    public static boolean f1485j = false;

    /* JADX INFO: renamed from: A */
    private static ConcurrentHashMap<String, Boolean> f1471A = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: B */
    private static ConcurrentHashMap<String, Boolean> f1472B = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: C */
    private static ArrayList<C0788kz.a> f1473C = new ArrayList<>();

    /* JADX INFO: renamed from: E */
    private static Queue<C0788kz.c> f1475E = new LinkedList();

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ii$a */
    /* JADX INFO: compiled from: AuthConfigManager.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo2039a(b bVar);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ii$f */
    /* JADX INFO: compiled from: AuthConfigManager.java */
    public static class f {

        /* JADX INFO: renamed from: a */
        public static boolean f1530a = true;

        /* JADX INFO: renamed from: b */
        public static boolean f1531b = false;

        /* JADX INFO: renamed from: c */
        public static boolean f1532c = true;

        /* JADX INFO: renamed from: d */
        public static int f1533d = 0;

        /* JADX INFO: renamed from: e */
        public static boolean f1534e = false;

        /* JADX INFO: renamed from: f */
        public static int f1535f;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ii$g */
    /* JADX INFO: compiled from: AuthConfigManager.java */
    public static class g {

        /* JADX INFO: renamed from: a */
        public long f1536a;

        /* JADX INFO: renamed from: b */
        public String f1537b;

        g(Long l, String str) {
            this.f1536a = 0L;
            this.f1537b = "";
            this.f1536a = l.longValue();
            this.f1537b = str;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2429a(Context context, String str) {
        C0716ih.m2406a(context, str);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ii$b */
    /* JADX INFO: compiled from: AuthConfigManager.java */
    public static class b {

        /* JADX INFO: renamed from: a */
        @Deprecated
        public JSONObject f1506a;

        /* JADX INFO: renamed from: b */
        @Deprecated
        public JSONObject f1507b;

        /* JADX INFO: renamed from: c */
        public String f1508c;

        /* JADX INFO: renamed from: d */
        public int f1509d = -1;

        /* JADX INFO: renamed from: e */
        public long f1510e = 0;

        /* JADX INFO: renamed from: f */
        public JSONObject f1511f;

        /* JADX INFO: renamed from: g */
        public a f1512g;

        /* JADX INFO: renamed from: h */
        public C3459b f1513h;

        /* JADX INFO: renamed from: i */
        private boolean f1514i;

        /* JADX INFO: renamed from: com.amap.api.col.3sl.ii$b$a */
        /* JADX INFO: compiled from: AuthConfigManager.java */
        public static class a {

            /* JADX INFO: renamed from: a */
            public boolean f1515a;

            /* JADX INFO: renamed from: b */
            public boolean f1516b;

            /* JADX INFO: renamed from: c */
            public JSONObject f1517c;
        }

        /* JADX INFO: renamed from: com.amap.api.col.3sl.ii$b$b, reason: collision with other inner class name */
        /* JADX INFO: compiled from: AuthConfigManager.java */
        public static class C3459b {

            /* JADX INFO: renamed from: a */
            public boolean f1518a;
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m2441a(String str, boolean z) {
        try {
            if (TextUtils.isEmpty(str)) {
                return z;
            }
            String[] strArrSplit = URLDecoder.decode(str).split("/");
            return strArrSplit[strArrSplit.length - 1].charAt(4) % 2 == 1;
        } catch (Throwable unused) {
            return z;
        }
    }

    /* JADX INFO: renamed from: a */
    public static b m2420a(Context context, C0728it c0728it, String str, Map<String, String> map) {
        return m2443b(context, c0728it, str, map);
    }

    /* JADX INFO: renamed from: b */
    private static b m2443b(Context context, C0728it c0728it, String str, Map<String, String> map) {
        return m2421a(context, c0728it, str, map, null, null, null);
    }

    /* JADX INFO: renamed from: a */
    public static b m2419a(Context context, C0728it c0728it, String str, String str2, String str3, String str4) {
        return m2421a(context, c0728it, str, null, str2, str3, str4);
    }

    /* JADX INFO: renamed from: a */
    public static void m2424a(Context context) {
        if (context != null) {
            f1478c = context.getApplicationContext();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:77:0x0196 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:78:0x0197  */
    /* JADX WARN: Type inference failed for: r13v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r13v1 */
    /* JADX WARN: Type inference failed for: r13v10, types: [com.amap.api.col.3sl.ii$b] */
    /* JADX WARN: Type inference failed for: r13v14, types: [com.amap.api.col.3sl.ii$b] */
    /* JADX WARN: Type inference failed for: r13v15 */
    /* JADX WARN: Type inference failed for: r13v16 */
    /* JADX WARN: Type inference failed for: r13v17 */
    /* JADX WARN: Type inference failed for: r13v18 */
    /* JADX WARN: Type inference failed for: r13v2 */
    /* JADX WARN: Type inference failed for: r13v3 */
    /* JADX WARN: Type inference failed for: r13v4 */
    /* JADX WARN: Type inference failed for: r13v5 */
    /* JADX WARN: Type inference failed for: r13v6 */
    /* JADX WARN: Type inference failed for: r13v7 */
    /* JADX WARN: Type inference failed for: r13v8 */
    /* JADX WARN: Type inference failed for: r13v9, types: [com.amap.api.col.3sl.ii$b] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static b m2421a(Context context, C0728it c0728it, String str, Map<String, String> map, String str2, String str3, String str4) throws C0715ig {
        String str5;
        String str6;
        String str7;
        String str8;
        String strM2451c;
        C0793ld c0793ldM3057a;
        byte[] bArr;
        ?? r13;
        String str9;
        String str10;
        boolean zIsEmpty;
        String str11 = "infocode";
        ?? r132 = "result";
        String str12 = "ver";
        b bVar = new b();
        bVar.f1511f = new JSONObject();
        if (context != null) {
            f1478c = context.getApplicationContext();
        }
        m2458e();
        String strM2657a = null;
        try {
            m2431a(c0728it);
            new C0784kv();
            zIsEmpty = TextUtils.isEmpty(str);
        } catch (C0715ig e2) {
            e = e2;
            str5 = "infocode";
            str6 = "info";
            str7 = "result";
            str8 = "ver";
            r132 = bVar;
            str12 = "at";
            str11 = "lc";
            strM2451c = str;
        } catch (IllegalBlockSizeException e3) {
            e = e3;
            str5 = "infocode";
            str6 = "info";
            str7 = "result";
            str8 = "ver";
            r132 = bVar;
            str12 = "at";
            str11 = "lc";
            strM2451c = str;
        } catch (Throwable th) {
            th = th;
            str5 = "infocode";
            str6 = "info";
            str7 = "result";
            str8 = "ver";
            r132 = bVar;
            str12 = "at";
            str11 = "lc";
            strM2451c = str;
        }
        try {
            if (zIsEmpty) {
                strM2451c = str;
            } else {
                try {
                    strM2451c = m2451c(str);
                } catch (C0715ig e4) {
                    e = e4;
                    throw e;
                } catch (Throwable unused) {
                    throw new C0715ig(AMapException.ERROR_UNKNOWN);
                }
            }
            try {
                m2456d(context);
                m2459e(context);
                str7 = "result";
                r132 = bVar;
                str8 = "ver";
                str12 = "at";
                str5 = "infocode";
                str11 = "lc";
                str6 = "info";
            } catch (C0715ig e5) {
                e = e5;
                throw e;
            } catch (Throwable unused2) {
                throw new C0715ig(AMapException.ERROR_UNKNOWN);
            }
            try {
                c0793ldM3057a = C0784kv.m3057a(new c(context, c0728it, strM2451c, map, str2, str3, str4));
            } catch (C0715ig e6) {
                throw e6;
            } catch (Throwable unused3) {
                throw new C0715ig(AMapException.ERROR_UNKNOWN);
            }
        } catch (C0715ig e7) {
            e = e7;
            c0793ldM3057a = null;
            bArr = null;
            r132.f1508c = e.m2392a();
            m2425a(context, c0728it, e.m2392a());
            C0759jx.m2888a(c0728it, "/v3/iasdkauth", e);
            r13 = r132;
            String str13 = strM2451c;
            if (bArr != null) {
            }
        } catch (IllegalBlockSizeException e8) {
            e = e8;
            c0793ldM3057a = null;
            bArr = null;
            m2428a(context, c0728it, e);
            r13 = r132;
            String str132 = strM2451c;
            if (bArr != null) {
            }
        } catch (Throwable th2) {
            th = th2;
            c0793ldM3057a = null;
            bArr = null;
            C0759jx.m2895c(th, str12, str11);
            m2428a(context, c0728it, th);
            r13 = r132;
            String str1322 = strM2451c;
            if (bArr != null) {
            }
        }
        if (zIsEmpty) {
            return r132;
        }
        if (c0793ldM3057a != null) {
            try {
                bArr = c0793ldM3057a.f2185a;
                try {
                    try {
                        Map<String, List<String>> map2 = c0793ldM3057a.f2186b;
                        if (map2 != null && map2.containsKey("lct")) {
                            List<String> list = map2.get("lct");
                            List<String> list2 = map2.get("lct-info");
                            r132.f1510e = m2418a(list);
                            String strM2446b = m2446b(list2);
                            if (r132.f1510e != 0 && c0728it != null) {
                                String strM2633a = c0728it.m2633a();
                                if (!TextUtils.isEmpty(strM2633a)) {
                                    m2433a(strM2633a, r132.f1510e, strM2446b);
                                }
                            }
                        }
                    } catch (Throwable th3) {
                        th3.printStackTrace();
                        C0759jx.m2895c(th3, str12, "lct");
                    }
                } catch (C0715ig e9) {
                    e = e9;
                    r132.f1508c = e.m2392a();
                    m2425a(context, c0728it, e.m2392a());
                    C0759jx.m2888a(c0728it, "/v3/iasdkauth", e);
                    r13 = r132;
                } catch (IllegalBlockSizeException e10) {
                    e = e10;
                    m2428a(context, c0728it, e);
                    r13 = r132;
                } catch (Throwable th4) {
                    th = th4;
                    C0759jx.m2895c(th, str12, str11);
                    m2428a(context, c0728it, th);
                    r13 = r132;
                }
            } catch (C0715ig e11) {
                e = e11;
                bArr = null;
                r132.f1508c = e.m2392a();
                m2425a(context, c0728it, e.m2392a());
                C0759jx.m2888a(c0728it, "/v3/iasdkauth", e);
                r13 = r132;
            } catch (IllegalBlockSizeException e12) {
                e = e12;
                bArr = null;
                m2428a(context, c0728it, e);
                r13 = r132;
            } catch (Throwable th5) {
                th = th5;
                bArr = null;
                C0759jx.m2895c(th, str12, str11);
                m2428a(context, c0728it, th);
                r13 = r132;
            }
        } else {
            bArr = null;
        }
        byte[] bArr2 = new byte[16];
        byte[] bArr3 = new byte[bArr.length - 16];
        System.arraycopy(bArr, 0, bArr2, 0, 16);
        System.arraycopy(bArr, 16, bArr3, 0, bArr.length - 16);
        SecretKeySpec secretKeySpec = new SecretKeySpec(bArr2, C0729iu.m2670c("EQUVT"));
        Cipher cipher = Cipher.getInstance(C0729iu.m2670c("CQUVTL0NCQy9QS0NTNVBhZGRpbmc"));
        cipher.init(2, secretKeySpec, new IvParameterSpec(C0729iu.m2671c()));
        strM2657a = C0729iu.m2657a(cipher.doFinal(bArr3));
        r13 = r132;
        String str13222 = strM2451c;
        if (bArr != null) {
            return r13;
        }
        if (TextUtils.isEmpty(strM2657a)) {
            strM2657a = C0729iu.m2657a(bArr);
        }
        String str14 = strM2657a;
        if (TextUtils.isEmpty(str14)) {
            m2425a(context, c0728it, "result is null");
        }
        try {
            JSONObject jSONObject = new JSONObject(str14);
            if (jSONObject.has("status")) {
                int i = jSONObject.getInt("status");
                if (i == 1) {
                    f1476a = 1;
                } else if (i == 0) {
                    if (c0793ldM3057a != null) {
                        str9 = c0793ldM3057a.f2187c;
                        str10 = c0793ldM3057a.f2188d;
                    } else {
                        str9 = "authcsid";
                        str10 = "authgsid";
                    }
                    C0729iu.m2659a(context, str9, str10, jSONObject);
                    f1476a = 0;
                    String str15 = str6;
                    if (jSONObject.has(str15)) {
                        f1477b = jSONObject.getString(str15);
                    }
                    String str16 = str5;
                    C0759jx.m2890a(c0728it, "/v3/iasdkauth", f1477b, str10, str9, jSONObject.has(str16) ? jSONObject.getString(str16) : "");
                    if (f1476a == 0) {
                        r13.f1508c = f1477b;
                        return r13;
                    }
                }
                String str17 = str8;
                try {
                    if (jSONObject.has(str17)) {
                        r13.f1509d = jSONObject.getInt(str17);
                    }
                } catch (Throwable th6) {
                    C0756ju.m2870a(th6, str12, str11);
                }
                String str18 = str7;
                if (C0729iu.m2662a(jSONObject, str18)) {
                    JSONObject jSONObject2 = jSONObject.getJSONObject(str18);
                    m2427a(context, c0728it, str13222, (b) r13, jSONObject2);
                    try {
                        JSONObject jSONObject3 = jSONObject2.getJSONObject("15K");
                        boolean zM2441a = m2441a(jSONObject3.optString("isTargetAble"), false);
                        if (!m2441a(jSONObject3.optString("able"), false)) {
                            C0722in.m2574a();
                            C0722in.m2576b(context);
                        } else {
                            C0722in.m2574a().m2580a(context, zM2441a);
                        }
                    } catch (Throwable unused4) {
                    }
                }
            }
        } catch (Throwable th7) {
            C0756ju.m2870a(th7, str12, str11);
        }
        return r13;
    }

    /* JADX INFO: renamed from: b */
    private static String m2446b(List<String> list) {
        if (list == null) {
            return "";
        }
        try {
            if (list.size() <= 0) {
                return "";
            }
            String str = list.get(0);
            return !TextUtils.isEmpty(str) ? str : "";
        } catch (Exception unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    public static long m2418a(List<String> list) {
        if (list == null) {
            return 0L;
        }
        try {
            if (list.size() <= 0) {
                return 0L;
            }
            String str = list.get(0);
            if (TextUtils.isEmpty(str)) {
                return 0L;
            }
            return Long.valueOf(str).longValue();
        } catch (Exception e2) {
            e2.printStackTrace();
            return 0L;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:117:0x028f  */
    /* JADX WARN: Removed duplicated region for block: B:137:0x02b1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:139:0x0299 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:147:0x01f6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:157:0x02ee A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:168:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:93:0x01ea  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void m2427a(Context context, C0728it c0728it, String str, b bVar, JSONObject jSONObject) throws JSONException {
        String str2;
        String str3;
        boolean zM2441a;
        Context context2;
        b.a aVar = new b.a();
        aVar.f1515a = false;
        aVar.f1516b = false;
        bVar.f1512g = aVar;
        try {
            String[] strArrSplit = str.split(";");
            if (strArrSplit != null && strArrSplit.length > 0) {
                for (String str4 : strArrSplit) {
                    if (jSONObject.has(str4)) {
                        bVar.f1511f.putOpt(str4, jSONObject.get(str4));
                    }
                }
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "at", "co");
        }
        if (C0729iu.m2662a(jSONObject, "16H")) {
            try {
                bVar.f1514i = m2441a(jSONObject.getJSONObject("16H").optString("able"), false);
            } catch (Throwable th2) {
                C0756ju.m2870a(th2, "AuthConfigManager", "load 16H");
            }
        }
        if (C0729iu.m2662a(jSONObject, "11K")) {
            try {
                JSONObject jSONObject2 = jSONObject.getJSONObject("11K");
                aVar.f1515a = m2441a(jSONObject2.getString("able"), false);
                if (jSONObject2.has(DebugKt.DEBUG_PROPERTY_VALUE_OFF)) {
                    aVar.f1517c = jSONObject2.getJSONObject(DebugKt.DEBUG_PROPERTY_VALUE_OFF);
                }
            } catch (Throwable th3) {
                C0756ju.m2870a(th3, "AuthConfigManager", "load 11K");
            }
        }
        if (C0729iu.m2662a(jSONObject, "145")) {
            try {
                bVar.f1506a = jSONObject.getJSONObject("145");
            } catch (Throwable th4) {
                C0756ju.m2870a(th4, "AuthConfigManager", "load 145");
            }
        }
        if (C0729iu.m2662a(jSONObject, "14D")) {
            try {
                bVar.f1507b = jSONObject.getJSONObject("14D");
            } catch (Throwable th5) {
                C0756ju.m2870a(th5, "AuthConfigManager", "load 14D");
            }
        }
        if (C0729iu.m2662a(jSONObject, "151")) {
            try {
                JSONObject jSONObject3 = jSONObject.getJSONObject("151");
                b.C3459b c3459b = new b.C3459b();
                if (jSONObject3 != null) {
                    c3459b.f1518a = m2441a(jSONObject3.optString("able"), false);
                }
                bVar.f1513h = c3459b;
            } catch (Throwable th6) {
                C0756ju.m2870a(th6, "AuthConfigManager", "load 151");
            }
        }
        if (C0729iu.m2662a(jSONObject, "17S")) {
            try {
                JSONObject jSONObject4 = jSONObject.getJSONObject("17S");
                if (jSONObject4 != null && (zM2441a = m2441a(jSONObject4.optString("able"), false)) != f1490o) {
                    f1490o = zM2441a;
                    if (context != null) {
                        SharedPreferences.Editor editorM2979a = C0773kk.m2979a(context, "open_common");
                        C0773kk.m2987a(editorM2979a, "a2", zM2441a);
                        C0773kk.m2982a(editorM2979a);
                    }
                }
                if (jSONObject4 != null) {
                    boolean zM2441a2 = m2441a(jSONObject4.optString("static_enable"), true);
                    boolean zM2441a3 = m2441a(jSONObject4.optString("static_ip_direct_enable"), false);
                    int iOptInt = jSONObject4.optInt("static_timeout", 5) * 1000;
                    int iOptInt2 = jSONObject4.optInt("static_retry", 3);
                    boolean zM2441a4 = m2441a(jSONObject4.optString("bgp_enable"), true);
                    str2 = "ust";
                    try {
                        boolean zM2441a5 = m2441a(jSONObject4.optString("bgp_ip_direct_enable"), false);
                        str3 = "umv";
                        try {
                            int iOptInt3 = jSONObject4.optInt("bgp_retry", 3);
                            boolean zM2441a6 = m2441a(jSONObject4.optString("perf_data_upload_enable"), false);
                            if (zM2441a2 != f1481f || zM2441a3 != f1482g || iOptInt != f1480e || iOptInt2 != f1500y || zM2441a4 != f1483h || zM2441a5 != f1484i || iOptInt3 != f1501z || zM2441a6 != f1485j) {
                                f1481f = zM2441a2;
                                f1482g = zM2441a3;
                                f1480e = iOptInt;
                                f1500y = iOptInt2;
                                f1483h = zM2441a4;
                                f1484i = zM2441a5;
                                f1501z = iOptInt3;
                                f1485j = zM2441a6;
                                if (context != null) {
                                    SharedPreferences.Editor editorM2979a2 = C0773kk.m2979a(context, "open_common");
                                    C0773kk.m2987a(editorM2979a2, "a13", zM2441a2);
                                    C0773kk.m2987a(editorM2979a2, "a6", zM2441a4);
                                    C0773kk.m2987a(editorM2979a2, "a7", zM2441a3);
                                    C0773kk.m2984a(editorM2979a2, "a8", iOptInt);
                                    C0773kk.m2984a(editorM2979a2, "a9", iOptInt2);
                                    C0773kk.m2987a(editorM2979a2, "a10", zM2441a5);
                                    C0773kk.m2984a(editorM2979a2, "a11", iOptInt3);
                                    C0773kk.m2987a(editorM2979a2, "a12", zM2441a6);
                                    C0773kk.m2982a(editorM2979a2);
                                }
                            }
                            C0788kz.m3107b();
                            C0788kz.m3107b();
                            C0788kz.m3107b();
                            C0788kz.m3107b();
                            C0788kz.m3107b();
                        } catch (Throwable th7) {
                            th = th7;
                            C0756ju.m2870a(th, "AuthConfigManager", "load 17S");
                        }
                    } catch (Throwable th8) {
                        th = th8;
                        str3 = "umv";
                        C0756ju.m2870a(th, "AuthConfigManager", "load 17S");
                        if (!C0729iu.m2662a(jSONObject, "15K")) {
                        }
                        if (C0729iu.m2662a(jSONObject, "183")) {
                        }
                        if (C0729iu.m2662a(jSONObject, "17I")) {
                        }
                        if (C0729iu.m2662a(jSONObject, "1A4")) {
                        }
                    }
                } else {
                    str2 = "ust";
                    str3 = "umv";
                }
            } catch (Throwable th9) {
                th = th9;
                str2 = "ust";
            }
        }
        if (!C0729iu.m2662a(jSONObject, "15K")) {
            try {
                JSONObject jSONObject5 = jSONObject.getJSONObject("15K");
                if (jSONObject5 != null) {
                    boolean zM2441a7 = m2441a(jSONObject5.optString("ucf"), f.f1530a);
                    boolean zM2441a8 = m2441a(jSONObject5.optString("fsv2"), f.f1531b);
                    boolean zM2441a9 = m2441a(jSONObject5.optString("usc"), f.f1532c);
                    String str5 = str3;
                    int iOptInt4 = jSONObject5.optInt(str5, f.f1533d);
                    String str6 = str2;
                    boolean zM2441a10 = m2441a(jSONObject5.optString(str6), f.f1534e);
                    int iOptInt5 = jSONObject5.optInt("ustv", f.f1535f);
                    if (zM2441a7 == f.f1530a && zM2441a8 == f.f1531b && zM2441a9 == f.f1532c && iOptInt4 == f.f1533d && zM2441a10 == f.f1534e && iOptInt5 == f.f1533d) {
                        context2 = context;
                    } else {
                        f.f1530a = zM2441a7;
                        f.f1531b = zM2441a8;
                        f.f1532c = zM2441a9;
                        f.f1533d = iOptInt4;
                        f.f1534e = zM2441a10;
                        f.f1535f = iOptInt5;
                        context2 = context;
                        try {
                            SharedPreferences.Editor editorM2979a3 = C0773kk.m2979a(context2, "open_common");
                            C0773kk.m2987a(editorM2979a3, "ucf", f.f1530a);
                            C0773kk.m2987a(editorM2979a3, "fsv2", f.f1531b);
                            C0773kk.m2987a(editorM2979a3, "usc", f.f1532c);
                            C0773kk.m2984a(editorM2979a3, str5, f.f1533d);
                            C0773kk.m2987a(editorM2979a3, str6, f.f1534e);
                            C0773kk.m2984a(editorM2979a3, "ustv", f.f1535f);
                            C0773kk.m2982a(editorM2979a3);
                        } catch (Throwable unused) {
                        }
                    }
                }
            } catch (Throwable th10) {
                context2 = context;
                C0756ju.m2870a(th10, "AuthConfigManager", "load 15K");
            }
        }
        if (C0729iu.m2662a(jSONObject, "183")) {
            try {
                C0787ky.m3078a(c0728it, jSONObject.getJSONObject("183"));
            } catch (Throwable th11) {
                C0756ju.m2870a(th11, "AuthConfigManager", "load 183");
            }
        }
        if (C0729iu.m2662a(jSONObject, "17I")) {
            try {
                JSONObject jSONObject6 = jSONObject.getJSONObject("17I");
                boolean zM2441a11 = m2441a(jSONObject6.optString("na"), false);
                boolean zM2441a12 = m2441a(jSONObject6.optString("aa"), false);
                C0744ji.f1810d = zM2441a11;
                C0744ji.f1811e = zM2441a12;
                SharedPreferences.Editor editorM2979a4 = C0773kk.m2979a(context2, "open_common");
                C0773kk.m2987a(editorM2979a4, "a4", zM2441a11);
                C0773kk.m2987a(editorM2979a4, "a5", zM2441a12);
                C0773kk.m2982a(editorM2979a4);
            } catch (Throwable th12) {
                C0756ju.m2870a(th12, "AuthConfigManager", "load 17I");
            }
        }
        if (C0729iu.m2662a(jSONObject, "1A4")) {
            return;
        }
        try {
            JSONObject jSONObject7 = jSONObject.getJSONObject("1A4");
            String strOptString = jSONObject7.optString("ada");
            boolean zM2441a13 = m2441a(strOptString, C0731iw.f1722c);
            long jOptLong = jSONObject7.optLong("iv", C0731iw.f1720a);
            C0731iw.f1723d = zM2441a13;
            C0731iw.f1721b = jOptLong;
            SharedPreferences.Editor editorM2979a5 = C0773kk.m2979a(context2, "open_common");
            C0773kk.m2986a(editorM2979a5, "a16", strOptString);
            C0773kk.m2985a(editorM2979a5, "a17", jOptLong);
            C0773kk.m2982a(editorM2979a5);
        } catch (Throwable th13) {
            C0756ju.m2870a(th13, "AuthConfigManager", "load 1A4");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m2428a(Context context, C0728it c0728it, Throwable th) {
        m2425a(context, c0728it, th.getMessage());
    }

    /* JADX INFO: renamed from: a */
    public static void m2436a(String str, boolean z, boolean z2, boolean z3) {
        if (TextUtils.isEmpty(str) || f1478c == null) {
            return;
        }
        HashMap map = new HashMap();
        map.put("url", str);
        map.put("downLevel", String.valueOf(z));
        int iM2531j = C0720il.m2531j(f1478c);
        String str2 = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        map.put("ant", iM2531j == 0 ? WXInstanceApm.VALUE_ERROR_CODE_DEFAULT : "1");
        if (z3) {
            map.put("type", z ? f1488m : f1489n);
        } else {
            map.put("type", z ? f1486k : f1487l);
        }
        if (!z2) {
            str2 = "1";
        }
        map.put("status", str2);
        String string = new JSONObject(map).toString();
        if (TextUtils.isEmpty(string)) {
            return;
        }
        try {
            C0801ll c0801ll = new C0801ll(f1478c, "core", "2.0", "O002");
            c0801ll.m3200a(string);
            C0802lm.m3205a(c0801ll, f1478c);
        } catch (C0715ig unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2432a(C0788kz.c cVar) {
        if (cVar == null || f1478c == null) {
            return;
        }
        HashMap map = new HashMap();
        map.put("serverip", cVar.f2091c);
        map.put("hostname", cVar.f2093e);
        map.put("path", cVar.f2092d);
        map.put("csid", cVar.f2089a);
        map.put("degrade", String.valueOf(cVar.f2090b.m3173a()));
        map.put("errorcode", String.valueOf(cVar.f2101m));
        map.put("errorsubcode", String.valueOf(cVar.f2102n));
        map.put("connecttime", String.valueOf(cVar.f2096h));
        map.put("writetime", String.valueOf(cVar.f2097i));
        map.put("readtime", String.valueOf(cVar.f2098j));
        map.put("datasize", String.valueOf(cVar.f2100l));
        map.put("totaltime", String.valueOf(cVar.f2094f));
        String string = new JSONObject(map).toString();
        "--埋点--".concat(String.valueOf(string));
        C0788kz.m3107b();
        if (TextUtils.isEmpty(string)) {
            return;
        }
        try {
            C0801ll c0801ll = new C0801ll(f1478c, "core", "2.0", "O008");
            c0801ll.m3200a(string);
            C0802lm.m3205a(c0801ll, f1478c);
        } catch (C0715ig unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m2425a(Context context, C0728it c0728it, String str) {
        HashMap map = new HashMap();
        map.put("amap_sdk_auth_fail", "1");
        map.put("amap_sdk_auth_fail_type", str);
        map.put("amap_sdk_name", c0728it.m2633a());
        map.put("amap_sdk_version", c0728it.m2636c());
        String string = new JSONObject(map).toString();
        if (TextUtils.isEmpty(string)) {
            return;
        }
        try {
            C0801ll c0801ll = new C0801ll(context, "core", "2.0", "O001");
            c0801ll.m3200a(string);
            C0802lm.m3205a(c0801ll, context);
        } catch (C0715ig unused) {
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ii$c */
    /* JADX INFO: compiled from: AuthConfigManager.java */
    static class c extends AbstractC0785kw {

        /* JADX INFO: renamed from: d */
        private String f1519d;

        /* JADX INFO: renamed from: e */
        private Map<String, String> f1520e;

        /* JADX INFO: renamed from: f */
        private String f1521f;

        /* JADX INFO: renamed from: g */
        private String f1522g;

        /* JADX INFO: renamed from: h */
        private String f1523h;

        @Override // com.amap.api.col.p1093sl.AbstractC0785kw
        /* JADX INFO: renamed from: c */
        public final byte[] mo2470c() {
            return null;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0785kw
        /* JADX INFO: renamed from: e */
        protected final String mo2472e() {
            return "3.0";
        }

        c(Context context, C0728it c0728it, String str, Map<String, String> map, String str2, String str3, String str4) {
            super(context, c0728it);
            this.f1519d = str;
            this.f1520e = map;
            this.f1521f = str2;
            this.f1522g = str3;
            this.f1523h = str4;
            setHttpProtocol(AbstractC0792lc.c.HTTPS);
            setDegradeAbility(AbstractC0792lc.a.FIX);
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final Map<String, String> getRequestHead() {
            if (TextUtils.isEmpty(this.f1523h)) {
                return null;
            }
            HashMap map = new HashMap();
            map.put("host", this.f1523h);
            return map;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getURL() {
            return m2469a("https://restsdk.amap.com/v3/iasdkauth", this.f1521f);
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0723io, com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getIPV6URL() {
            return m2469a("https://dualstack-arestapi.amap.com/v3/iasdkauth", this.f1522g);
        }

        /* JADX INFO: renamed from: a */
        private static String m2469a(String str, String str2) {
            try {
                return !TextUtils.isEmpty(str2) ? Uri.parse(str).buildUpon().encodedAuthority(str2).build().toString() : str;
            } catch (Throwable unused) {
                return str;
            }
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        protected final String getIPDNSName() {
            return !TextUtils.isEmpty(this.f1523h) ? this.f1523h : super.getIPDNSName();
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0785kw
        /* JADX INFO: renamed from: d */
        public final byte[] mo2471d() {
            String strM2544p = C0720il.m2544p(this.f2036a);
            if (!TextUtils.isEmpty(strM2544p)) {
                strM2544p = C0724ip.m2591b(new StringBuilder(strM2544p).reverse().toString());
            }
            HashMap map = new HashMap();
            map.put("authkey", TextUtils.isEmpty(this.f1519d) ? "" : this.f1519d);
            map.put("plattype", WXEnvironment.f4644OS);
            map.put("ccver", "1");
            map.put("product", this.f2037b.m2633a());
            map.put("version", this.f2037b.m2635b());
            map.put("output", "json");
            StringBuilder sb = new StringBuilder();
            sb.append(Build.VERSION.SDK_INT);
            map.put("androidversion", sb.toString());
            map.put("deviceId", strM2544p);
            map.put("manufacture", Build.MANUFACTURER);
            Map<String, String> map2 = this.f1520e;
            if (map2 != null && !map2.isEmpty()) {
                map.putAll(this.f1520e);
            }
            map.put("abitype", C0729iu.m2654a(this.f2036a));
            map.put("ext", this.f2037b.m2637d());
            return C0729iu.m2664a(C0729iu.m2656a(map));
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m2439a() {
        e eVarM2422a;
        if (f1478c != null) {
            m2467i();
            if (!m2454c()) {
                return false;
            }
            if (m2450b()) {
                return true;
            }
        }
        return f1490o && (eVarM2422a = m2422a(f1478c, "IPV6_CONFIG_NAME", "open_common")) != null && eVarM2422a.m2477a() < 5;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2442a(InetAddress inetAddress) {
        return inetAddress.isLoopbackAddress() || inetAddress.isLinkLocalAddress() || inetAddress.isAnyLocalAddress();
    }

    /* JADX INFO: renamed from: i */
    private static void m2467i() {
        try {
            Context context = f1478c;
            if (context != null) {
                String strM2542o = C0720il.m2542o(context);
                if (!TextUtils.isEmpty(f1493r) && !TextUtils.isEmpty(strM2542o) && f1493r.equals(strM2542o) && System.currentTimeMillis() - f1494s < 60000) {
                    return;
                }
                if (!TextUtils.isEmpty(strM2542o)) {
                    f1493r = strM2542o;
                }
            } else if (System.currentTimeMillis() - f1494s < 10000) {
                return;
            }
            f1494s = System.currentTimeMillis();
            f1492q.clear();
            if (AMapUtilCoreApi.getCollectIPEnable()) {
                for (NetworkInterface networkInterface : Collections.list(NetworkInterface.getNetworkInterfaces())) {
                    if (!networkInterface.getInterfaceAddresses().isEmpty()) {
                        String displayName = networkInterface.getDisplayName();
                        Iterator<InterfaceAddress> it = networkInterface.getInterfaceAddresses().iterator();
                        int i = 0;
                        while (it.hasNext()) {
                            InetAddress address = it.next().getAddress();
                            if (address instanceof Inet6Address) {
                                if (!m2442a((Inet6Address) address)) {
                                    i |= 2;
                                }
                            } else if (address instanceof Inet4Address) {
                                Inet4Address inet4Address = (Inet4Address) address;
                                if (!m2442a(inet4Address) && !inet4Address.getHostAddress().startsWith(C0729iu.m2670c("FMTkyLjE2OC40My4"))) {
                                    i |= 1;
                                }
                            }
                        }
                        if (i != 0) {
                            if (displayName != null && displayName.startsWith("wlan")) {
                                f1492q.put("WIFI", Integer.valueOf(i));
                            } else if (displayName != null && displayName.startsWith("rmnet")) {
                                f1492q.put("MOBILE", Integer.valueOf(i));
                            }
                        }
                    }
                }
                return;
            }
            f1492q.put("WIFI", 3);
            f1492q.put("MOBILE", 3);
        } catch (Throwable th) {
            C0756ju.m2870a(th, "at", "ipstack");
        }
    }

    /* JADX INFO: renamed from: b */
    public static boolean m2450b() {
        Integer num;
        Context context = f1478c;
        if (context == null) {
            return false;
        }
        String strM2542o = C0720il.m2542o(context);
        return (TextUtils.isEmpty(strM2542o) || (num = f1492q.get(strM2542o.toUpperCase())) == null || num.intValue() != 2) ? false : true;
    }

    /* JADX INFO: renamed from: c */
    public static boolean m2454c() {
        Integer num;
        Context context = f1478c;
        if (context == null) {
            return false;
        }
        String strM2542o = C0720il.m2542o(context);
        return (TextUtils.isEmpty(strM2542o) || (num = f1492q.get(strM2542o.toUpperCase())) == null || num.intValue() < 2) ? false : true;
    }

    /* JADX INFO: renamed from: b */
    public static void m2447b(Context context) {
        if (context == null) {
            return;
        }
        f1490o = C0773kk.m2988a(context, "open_common", "a2", true);
    }

    /* JADX INFO: renamed from: c */
    private static void m2452c(Context context) {
        if (context == null) {
            return;
        }
        f1481f = C0773kk.m2988a(context, "open_common", "a13", true);
        f1483h = C0773kk.m2988a(context, "open_common", "a6", true);
        f1482g = C0773kk.m2988a(context, "open_common", "a7", false);
        f1480e = C0773kk.m2977a(context, "open_common", "a8", 5000);
        f1500y = C0773kk.m2977a(context, "open_common", "a9", 3);
        f1484i = C0773kk.m2988a(context, "open_common", "a10", false);
        f1501z = C0773kk.m2977a(context, "open_common", "a11", 3);
        f1485j = C0773kk.m2988a(context, "open_common", "a12", false);
    }

    /* JADX INFO: renamed from: a */
    private static void m2430a(Context context, String str, String str2, e eVar) {
        if (eVar == null || TextUtils.isEmpty(eVar.f1527a)) {
            return;
        }
        String strM2479b = eVar.m2479b();
        if (TextUtils.isEmpty(strM2479b) || context == null) {
            return;
        }
        SharedPreferences.Editor editorM2979a = C0773kk.m2979a(context, str2);
        editorM2979a.putString(str, strM2479b);
        C0773kk.m2982a(editorM2979a);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ii$e */
    /* JADX INFO: compiled from: AuthConfigManager.java */
    public static class e {

        /* JADX INFO: renamed from: a */
        private String f1527a;

        /* JADX INFO: renamed from: b */
        private String f1528b;

        /* JADX INFO: renamed from: c */
        private AtomicInteger f1529c;

        /* JADX INFO: renamed from: a */
        public final void m2478a(String str) {
            this.f1528b = str;
        }

        public e(String str, String str2, int i) {
            this.f1527a = str;
            this.f1528b = str2;
            this.f1529c = new AtomicInteger(i);
        }

        /* JADX INFO: renamed from: a */
        public final int m2477a() {
            AtomicInteger atomicInteger = this.f1529c;
            if (atomicInteger == null) {
                return 0;
            }
            return atomicInteger.get();
        }

        /* JADX INFO: renamed from: b */
        public final String m2479b() {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("a", this.f1527a);
                jSONObject.put("f", this.f1528b);
                jSONObject.put(C0757jv.f1886g, this.f1529c.get());
                return jSONObject.toString();
            } catch (Throwable unused) {
                return "";
            }
        }

        /* JADX INFO: renamed from: b */
        public static e m2474b(String str) {
            if (TextUtils.isEmpty(str)) {
                return null;
            }
            try {
                JSONObject jSONObject = new JSONObject(str);
                return new e(jSONObject.optString("a"), jSONObject.optString("f"), jSONObject.optInt(C0757jv.f1886g));
            } catch (Throwable unused) {
                return null;
            }
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m2458e() {
        if (f1479d) {
            return;
        }
        try {
            Context context = f1478c;
            if (context == null) {
                return;
            }
            f1479d = true;
            C0722in.m2574a().m2579a(context);
            m2447b(context);
            m2452c(context);
            f.f1530a = C0773kk.m2988a(context, "open_common", "ucf", f.f1530a);
            f.f1531b = C0773kk.m2988a(context, "open_common", "fsv2", f.f1531b);
            f.f1532c = C0773kk.m2988a(context, "open_common", "usc", f.f1532c);
            f.f1533d = C0773kk.m2977a(context, "open_common", "umv", f.f1533d);
            f.f1534e = C0773kk.m2988a(context, "open_common", "ust", f.f1534e);
            f.f1535f = C0773kk.m2977a(context, "open_common", "ustv", f.f1535f);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ii$d */
    /* JADX INFO: compiled from: AuthConfigManager.java */
    private static class d {

        /* JADX INFO: renamed from: a */
        C0728it f1524a;

        /* JADX INFO: renamed from: b */
        String f1525b;

        /* JADX INFO: renamed from: c */
        a f1526c;

        private d() {
        }

        /* synthetic */ d(byte b) {
            this();
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2423a(String str) {
        d dVar;
        if (!f1497v.containsKey(str) || (dVar = f1497v.get(str)) == null) {
            return null;
        }
        return dVar.f1525b;
    }

    /* JADX INFO: renamed from: b */
    public static C0728it m2444b(String str) {
        d dVar = f1497v.get(str);
        if (dVar != null) {
            return dVar.f1524a;
        }
        return null;
    }

    /* JADX INFO: renamed from: c */
    public static String m2451c(String str) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        return str + ";15K;16H;17I;1A4;17S;183";
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m2426a(Context context, C0728it c0728it, String str, a aVar) {
        if (context == null || c0728it == null) {
            return;
        }
        try {
            if (f1478c == null) {
                f1478c = context.getApplicationContext();
            }
            String strM2633a = c0728it.m2633a();
            if (TextUtils.isEmpty(strM2633a)) {
                return;
            }
            m2431a(c0728it);
            if (f1497v == null) {
                f1497v = new ConcurrentHashMap<>(8);
            }
            if (f1496u == null) {
                f1496u = new ConcurrentHashMap<>(8);
            }
            if (f1495t == null) {
                f1495t = new ConcurrentHashMap<>(8);
            }
            if (!f1497v.containsKey(strM2633a)) {
                d dVar = new d((byte) 0);
                dVar.f1524a = c0728it;
                dVar.f1525b = str;
                dVar.f1526c = aVar;
                f1497v.put(strM2633a, dVar);
                f1495t.put(strM2633a, new g(Long.valueOf(C0773kk.m2978a(f1478c, "open_common", strM2633a, 0L)), C0773kk.m2991b(f1478c, "open_common", strM2633a + "lct-info", "")));
                m2456d(f1478c);
                m2459e(f1478c);
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "at", "rglc");
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized boolean m2440a(String str, long j) {
        boolean z = false;
        try {
            if (TextUtils.isEmpty(str)) {
                return false;
            }
            g gVarM2461f = m2461f(str);
            long jLongValue = 0;
            if (j != (gVarM2461f != null ? gVarM2461f.f1536a : 0L)) {
                if (f1496u != null && f1496u.containsKey(str)) {
                    jLongValue = f1496u.get(str).longValue();
                }
                if (SystemClock.elapsedRealtime() - jLongValue > 30000) {
                    z = true;
                }
            }
        } catch (Throwable unused) {
        }
        return z;
    }

    /* JADX INFO: renamed from: b */
    public static synchronized void m2449b(String str, boolean z) {
        m2435a(str, z, (String) null, (String) null, (String) null);
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m2435a(final String str, boolean z, final String str2, final String str3, final String str4) {
        try {
            if (TextUtils.isEmpty(str)) {
                return;
            }
            if (f1496u == null) {
                f1496u = new ConcurrentHashMap<>(8);
            }
            f1496u.put(str, Long.valueOf(SystemClock.elapsedRealtime()));
            if (f1497v == null) {
                return;
            }
            if (f1497v.containsKey(str)) {
                if (TextUtils.isEmpty(str)) {
                    return;
                }
                if (z) {
                    C0787ky.m3085a(true, str);
                }
                C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.ii.1
                    @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                    public final void runTask() {
                        d dVar = (d) C0717ii.f1497v.get(str);
                        if (dVar == null) {
                            return;
                        }
                        a aVar = dVar.f1526c;
                        b bVarM2419a = C0717ii.m2419a(C0717ii.f1478c, dVar.f1524a, dVar.f1525b, str2, str3, str4);
                        if (bVarM2419a == null || aVar == null) {
                            return;
                        }
                        aVar.mo2039a(bVarM2419a);
                    }
                });
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "at", "lca");
        }
    }

    /* JADX INFO: renamed from: d */
    public static synchronized boolean m2457d(String str) {
        try {
            if (TextUtils.isEmpty(str)) {
                return false;
            }
            if (f1497v == null) {
                return false;
            }
            if (f1496u == null) {
                f1496u = new ConcurrentHashMap<>(8);
            }
            if (f1497v.containsKey(str) && !f1496u.containsKey(str)) {
                f1496u.put(str, Long.valueOf(SystemClock.elapsedRealtime()));
                return true;
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "at", "cslct");
        }
        return false;
    }

    /* JADX INFO: renamed from: e */
    public static synchronized void m2460e(String str) {
        if (f1496u == null) {
            return;
        }
        if (f1496u.containsKey(str)) {
            f1496u.remove(str);
        }
    }

    /* JADX INFO: renamed from: f */
    public static synchronized g m2461f(String str) {
        try {
            if (f1495t == null) {
                f1495t = new ConcurrentHashMap<>(8);
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "at", "glcut");
        }
        if (f1495t.containsKey(str)) {
            return f1495t.get(str);
        }
        return new g(0L, "");
    }

    /* JADX INFO: renamed from: a */
    private static synchronized void m2433a(String str, long j, String str2) {
        try {
            if (f1497v != null && f1497v.containsKey(str)) {
                if (f1495t == null) {
                    f1495t = new ConcurrentHashMap<>(8);
                }
                f1495t.put(str, new g(Long.valueOf(j), str2));
                Context context = f1478c;
                if (context != null) {
                    SharedPreferences.Editor editorM2979a = C0773kk.m2979a(context, "open_common");
                    C0773kk.m2985a(editorM2979a, str, j);
                    C0773kk.m2986a(editorM2979a, str + "lct-info", str2);
                    C0773kk.m2982a(editorM2979a);
                }
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "at", "ucut");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m2431a(C0728it c0728it) {
        if (c0728it != null) {
            try {
                if (TextUtils.isEmpty(c0728it.m2633a())) {
                    return;
                }
                String strM2636c = c0728it.m2636c();
                if (TextUtils.isEmpty(strM2636c)) {
                    strM2636c = c0728it.m2635b();
                }
                if (TextUtils.isEmpty(strM2636c)) {
                    return;
                }
                C0744ji.m2807a(c0728it.m2633a(), strM2636c);
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: d */
    private static void m2456d(Context context) {
        try {
            if (f1498w) {
                return;
            }
            C0744ji.f1810d = C0773kk.m2988a(context, "open_common", "a4", true);
            C0744ji.f1811e = C0773kk.m2988a(context, "open_common", "a5", true);
            f1498w = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: e */
    private static void m2459e(Context context) {
        try {
            if (f1499x) {
                return;
            }
            C0731iw.f1723d = m2441a(C0773kk.m2991b(context, "open_common", "a16", ""), true);
            C0731iw.f1721b = C0773kk.m2978a(context, "open_common", "a17", C0731iw.f1720a);
            f1499x = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2438a(boolean z, String str) {
        try {
            "--markHostNameFailed---hostname=".concat(String.valueOf(str));
            C0788kz.m3107b();
            if (f1481f || z) {
                if ((f1484i || !z) && !TextUtils.isEmpty(str)) {
                    if (!z) {
                        if (f1471A.get(str) != null) {
                            return;
                        }
                        f1471A.put(str, Boolean.TRUE);
                        m2434a(m2445b(str, "a14"), "open_common");
                        return;
                    }
                    if (f1472B.get(str) != null) {
                        return;
                    }
                    f1472B.put(str, Boolean.TRUE);
                    m2434a(m2445b(str, "a15"), "open_common");
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m2434a(String str, String str2) {
        e eVarM2422a = m2422a(f1478c, str, str2);
        String strM2653a = C0729iu.m2653a(System.currentTimeMillis(), Logger.TIMESTAMP_YYYY_MM_DD);
        if (!strM2653a.equals(eVarM2422a.f1528b)) {
            eVarM2422a.m2478a(strM2653a);
            eVarM2422a.f1529c.set(0);
        }
        eVarM2422a.f1529c.incrementAndGet();
        m2430a(f1478c, str, str2, eVarM2422a);
    }

    /* JADX INFO: renamed from: g */
    public static boolean m2464g(String str) {
        e eVarM2422a;
        try {
            if (TextUtils.isEmpty(str)) {
                return true;
            }
            if (f1481f && f1471A.get(str) == null) {
                Context context = f1478c;
                if (context == null || (eVarM2422a = m2422a(context, m2445b(str, "a14"), "open_common")) == null) {
                    return true;
                }
                if (eVarM2422a.m2477a() < f1500y) {
                    return true;
                }
            }
            return false;
        } catch (Throwable unused) {
            return true;
        }
    }

    /* JADX INFO: renamed from: h */
    public static boolean m2466h(String str) {
        e eVarM2422a;
        try {
            if (!TextUtils.isEmpty(str) && f1484i && f1472B.get(str) == null) {
                Context context = f1478c;
                if (context == null || (eVarM2422a = m2422a(context, m2445b(str, "a15"), "open_common")) == null) {
                    return true;
                }
                if (eVarM2422a.m2477a() < f1501z) {
                    return true;
                }
            }
        } catch (Throwable unused) {
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    private static String m2445b(String str, String str2) {
        return str2 + "_" + C0724ip.m2589a(str.getBytes());
    }

    /* JADX INFO: renamed from: b */
    public static void m2448b(C0788kz.c cVar) {
        synchronized (f1473C) {
            boolean z = false;
            for (int i = 0; i < f1473C.size(); i++) {
                C0788kz.a aVar = f1473C.get(i);
                if (cVar.f2091c.equals(aVar.f2078b) && cVar.f2092d.equals(aVar.f2081e) && cVar.f2101m == aVar.f2082f) {
                    if (aVar.f2082f == 1) {
                        aVar.f2085i = ((((long) aVar.f2086j.get()) * aVar.f2085i) + cVar.f2094f) / ((long) (aVar.f2086j.get() + 1));
                    }
                    aVar.f2086j.getAndIncrement();
                    z = true;
                }
            }
            if (!z) {
                f1473C.add(new C0788kz.a(cVar));
            }
            C0788kz.m3107b();
        }
    }

    /* JADX INFO: renamed from: f */
    public static C0788kz.a m2462f() {
        if (f1474D) {
            return null;
        }
        synchronized (f1473C) {
            if (f1474D) {
                return null;
            }
            Collections.sort(f1473C);
            if (f1473C.size() <= 0) {
                return null;
            }
            C0788kz.a aVarClone = f1473C.get(0).clone();
            f1474D = true;
            return aVarClone;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x006e A[Catch: all -> 0x0086, LOOP:0: B:23:0x0068->B:25:0x006e, LOOP_END, TryCatch #0 {, blocks: (B:9:0x000d, B:10:0x0013, B:12:0x0019, B:14:0x0029, B:16:0x0033, B:18:0x0039, B:20:0x003f, B:21:0x0046, B:22:0x005c, B:23:0x0068, B:25:0x006e, B:26:0x0081, B:27:0x0084), top: B:33:0x000d }] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void m2437a(boolean z, C0788kz.a aVar) {
        if (!f1474D || aVar == null) {
            return;
        }
        synchronized (f1473C) {
            if (z) {
                Iterator<C0788kz.a> it = f1473C.iterator();
                while (it.hasNext()) {
                    C0788kz.a next = it.next();
                    if (next.f2078b.equals(aVar.f2078b) && next.f2081e.equals(aVar.f2081e) && next.f2082f == aVar.f2082f) {
                        if (next.f2086j == aVar.f2086j) {
                            it.remove();
                            C0788kz.m3107b();
                        } else {
                            next.f2086j.set(next.f2086j.get() - aVar.f2086j.get());
                            C0788kz.m3107b();
                        }
                    }
                }
                f1474D = false;
                C0788kz.m3107b();
                for (C0788kz.a aVar2 : f1473C) {
                    String str = aVar2.f2081e;
                    Objects.toString(aVar2.f2086j);
                    int i = aVar2.f2082f;
                    C0788kz.m3107b();
                }
                C0788kz.m3107b();
            } else {
                f1474D = false;
                C0788kz.m3107b();
                while (r4.hasNext()) {
                }
                C0788kz.m3107b();
            }
        }
    }

    /* JADX INFO: renamed from: c */
    public static void m2453c(C0788kz.c cVar) {
        if (cVar != null && f1485j) {
            synchronized (f1475E) {
                f1475E.offer(cVar);
                C0788kz.m3107b();
            }
        }
    }

    /* JADX INFO: renamed from: g */
    public static C0788kz.c m2463g() {
        synchronized (f1475E) {
            C0788kz.c cVarPoll = f1475E.poll();
            if (cVarPoll != null) {
                return cVarPoll;
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m2455d() {
        try {
            e eVarM2422a = m2422a(f1478c, "IPV6_CONFIG_NAME", "open_common");
            String strM2653a = C0729iu.m2653a(System.currentTimeMillis(), Logger.TIMESTAMP_YYYY_MM_DD);
            if (!strM2653a.equals(eVarM2422a.f1528b)) {
                eVarM2422a.m2478a(strM2653a);
                eVarM2422a.f1529c.set(0);
            }
            eVarM2422a.f1529c.incrementAndGet();
            m2430a(f1478c, "IPV6_CONFIG_NAME", "open_common", eVarM2422a);
        } catch (Throwable unused) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x002f A[DONT_GENERATE] */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0031  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static synchronized e m2422a(Context context, String str, String str2) {
        e eVar;
        if (!TextUtils.isEmpty(str)) {
            for (int i = 0; i < f1491p.size(); i++) {
                eVar = f1491p.get(i);
                if (eVar != null && str.equals(eVar.f1527a)) {
                    break;
                }
            }
            eVar = null;
            if (eVar == null) {
                return eVar;
            }
            if (context == null) {
                return null;
            }
            e eVarM2474b = e.m2474b(C0773kk.m2991b(context, str2, str, ""));
            String strM2653a = C0729iu.m2653a(System.currentTimeMillis(), Logger.TIMESTAMP_YYYY_MM_DD);
            if (eVarM2474b == null) {
                eVarM2474b = new e(str, strM2653a, 0);
            }
            if (!strM2653a.equals(eVarM2474b.f1528b)) {
                eVarM2474b.m2478a(strM2653a);
                eVarM2474b.f1529c.set(0);
            }
            f1491p.add(eVarM2474b);
            return eVarM2474b;
        }
        eVar = null;
        if (eVar == null) {
        }
    }
}
