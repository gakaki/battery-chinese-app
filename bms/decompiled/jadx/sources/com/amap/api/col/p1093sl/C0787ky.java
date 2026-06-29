package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.SystemClock;
import android.text.TextUtils;
import io.dcloud.common.constant.AbsoluteConst;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ky */
/* JADX INFO: compiled from: HttpLimitUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0787ky {

    /* JADX INFO: renamed from: a */
    public static volatile ConcurrentHashMap<String, c> f2043a = new ConcurrentHashMap<>(8);

    /* JADX INFO: renamed from: b */
    public static volatile List<String> f2044b = Collections.synchronizedList(new ArrayList(8));

    /* JADX INFO: renamed from: c */
    private static volatile ConcurrentHashMap<String, b> f2045c = new ConcurrentHashMap<>(8);

    /* JADX INFO: renamed from: d */
    private static Random f2046d = new Random();

    /* JADX INFO: renamed from: e */
    private static ConcurrentHashMap<String, String> f2047e = new ConcurrentHashMap<>(8);

    /* JADX INFO: renamed from: f */
    private static List<C0801ll> f2048f = Collections.synchronizedList(new ArrayList(16));

    /* JADX INFO: renamed from: a */
    public static synchronized void m3078a(C0728it c0728it, JSONObject jSONObject) {
        if (c0728it == null) {
            return;
        }
        try {
            String strM2633a = c0728it.m2633a();
            if (TextUtils.isEmpty(strM2633a)) {
                return;
            }
            if (jSONObject == null) {
                m3080a(strM2633a);
            }
            if (!C0717ii.m2441a(jSONObject.optString("able", null), false)) {
                m3080a(strM2633a);
            } else {
                C0773kk.m2981a(C0717ii.f1478c, "Yb3Blbl9odHRwX2NvbnRyb2w", strM2633a, jSONObject.toString());
                m3083a(strM2633a, jSONObject);
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "hlUtil", "par");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m3083a(String str, JSONObject jSONObject) {
        try {
            c cVar = new c((byte) 0);
            m3079a(cVar, jSONObject);
            m3093b(cVar, jSONObject);
            if (cVar.f2055b == null && cVar.f2054a == null) {
                m3080a(str);
            } else {
                m3081a(str, cVar);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized String m3076a(String str, String str2) throws C0715ig {
        try {
            try {
                System.currentTimeMillis();
                if (!TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str)) {
                    Context context = C0717ii.f1478c;
                    try {
                        if (f2044b == null) {
                            f2044b = Collections.synchronizedList(new ArrayList(8));
                        }
                        if (context != null && !f2044b.contains(str2)) {
                            f2044b.add(str2);
                            String strM2980a = C0773kk.m2980a(context, "Yb3Blbl9odHRwX2NvbnRyb2w", str2);
                            if (!TextUtils.isEmpty(strM2980a)) {
                                m3083a(str2, new JSONObject(strM2980a));
                            }
                        }
                    } catch (Throwable th) {
                        C0756ju.m2870a(th, "hlUtil", "llhl");
                    }
                    if (f2043a != null && f2043a.size() > 0) {
                        if (!f2043a.containsKey(str2)) {
                            return str;
                        }
                        c cVar = f2043a.get(str2);
                        if (cVar == null) {
                            return str;
                        }
                        if (m3088a(str, cVar, str2)) {
                            throw new C0715ig("服务QPS超限");
                        }
                        return m3091b(str, cVar, str2);
                    }
                    return str;
                }
                return str;
            } finally {
            }
        } catch (C0715ig e) {
            throw e;
        } catch (Throwable th2) {
            C0756ju.m2870a(th2, "hlUtil", "pcr");
            return str;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ky$b */
    /* JADX INFO: compiled from: HttpLimitUtil.java */
    private static class b {

        /* JADX INFO: renamed from: a */
        C0793ld f2052a;

        /* JADX INFO: renamed from: b */
        long f2053b;

        private b() {
        }

        /* synthetic */ b(byte b) {
            this();
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m3084a(URL url, C0793ld c0793ld) {
        List<String> list;
        try {
            if (f2045c == null) {
                f2045c = new ConcurrentHashMap<>(8);
            }
            if (c0793ld.f2186b != null && c0793ld.f2186b.containsKey("nb") && (list = c0793ld.f2186b.get("nb")) != null && list.size() > 0) {
                byte b2 = 0;
                String[] strArrSplit = list.get(0).split("#");
                if (strArrSplit.length < 2) {
                    return;
                }
                int i = Integer.parseInt(strArrSplit[0]);
                long j = Integer.parseInt(strArrSplit[1]);
                b bVar = new b(b2);
                bVar.f2052a = c0793ld;
                if (j <= 0) {
                    j = 30;
                }
                bVar.f2053b = SystemClock.elapsedRealtime() + (j * 1000);
                if (i == 1) {
                    f2045c.put(AbsoluteConst.XML_APP, bVar);
                } else {
                    if (i != 2 || url == null) {
                        return;
                    }
                    f2045c.put(url.getPath(), bVar);
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public static C0793ld m3090b(String str, String str2) {
        Uri uri;
        if (f2045c == null) {
            return null;
        }
        if (f2045c.containsKey(AbsoluteConst.XML_APP)) {
            b bVar = f2045c.get(AbsoluteConst.XML_APP);
            if (SystemClock.elapsedRealtime() <= bVar.f2053b) {
                C0793ld c0793ld = bVar.f2052a;
                if (c0793ld != null) {
                    c0793ld.f2189e = false;
                }
                m3086a(true, str2, str, 1);
                return c0793ld;
            }
            f2045c.remove(AbsoluteConst.XML_APP);
        } else if (!TextUtils.isEmpty(str) && (uri = Uri.parse(str)) != null) {
            String path = uri.getPath();
            if (f2045c.containsKey(path)) {
                b bVar2 = f2045c.get(path);
                if (SystemClock.elapsedRealtime() <= bVar2.f2053b) {
                    C0793ld c0793ld2 = bVar2.f2052a;
                    if (c0793ld2 != null) {
                        c0793ld2.f2189e = false;
                    }
                    m3086a(true, str2, str, 2);
                    return c0793ld2;
                }
                f2045c.remove(path);
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private static void m3081a(String str, c cVar) {
        try {
            if (f2043a == null) {
                f2043a = new ConcurrentHashMap<>(8);
            }
            f2043a.put(str, cVar);
        } catch (Throwable th) {
            C0756ju.m2870a(th, "hlUtil", "ucr");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m3079a(c cVar, JSONObject jSONObject) {
        try {
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray(AbsoluteConst.JSON_VALUE_BLOCK);
            if (jSONArrayOptJSONArray == null) {
                return;
            }
            HashMap map = new HashMap(8);
            byte b2 = 0;
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    String strOptString = jSONObjectOptJSONObject.optString("api");
                    if (!TextUtils.isEmpty(strOptString)) {
                        if (!strOptString.startsWith("/")) {
                            strOptString = "/".concat(String.valueOf(strOptString));
                        }
                        if (strOptString.endsWith("/")) {
                            strOptString = strOptString.substring(0, strOptString.length() - 1);
                        }
                        JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("periods");
                        if (jSONArrayOptJSONArray != null) {
                            ArrayList arrayList = new ArrayList();
                            for (int i2 = 0; i2 < jSONArrayOptJSONArray2.length(); i2++) {
                                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray2.optJSONObject(i2);
                                if (jSONObjectOptJSONObject2 != null) {
                                    a aVar = new a(b2);
                                    aVar.f2049a = jSONObjectOptJSONObject2.optString("begin");
                                    aVar.f2050b = jSONObjectOptJSONObject2.optInt("duration");
                                    aVar.f2051c = jSONObjectOptJSONObject2.optDouble("percent");
                                    arrayList.add(aVar);
                                }
                            }
                            map.put(strOptString, arrayList);
                        }
                    }
                }
            }
            cVar.f2054a = map;
        } catch (Throwable th) {
            C0756ju.m2870a(th, "hlUtil", "pbr");
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m3093b(c cVar, JSONObject jSONObject) {
        JSONArray jSONArrayNames;
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("domainMap");
            if (jSONObjectOptJSONObject == null || (jSONArrayNames = jSONObjectOptJSONObject.names()) == null) {
                return;
            }
            HashMap map = new HashMap(8);
            int length = jSONArrayNames.length();
            for (int i = 0; i < length; i++) {
                String strOptString = jSONArrayNames.optString(i);
                map.put(strOptString, jSONObjectOptJSONObject.optString(strOptString));
            }
            cVar.f2055b = map;
        } catch (Throwable th) {
            C0756ju.m2870a(th, "hlUtil", "pdr");
        }
    }

    /* JADX INFO: renamed from: a */
    private static synchronized void m3080a(String str) {
        try {
            if (f2043a.containsKey(str)) {
                f2043a.remove(str);
            }
            SharedPreferences.Editor editorM2979a = C0773kk.m2979a(C0717ii.f1478c, "Yb3Blbl9odHRwX2NvbnRyb2w");
            C0773kk.m2983a(editorM2979a, str);
            C0773kk.m2982a(editorM2979a);
        } catch (Throwable th) {
            C0756ju.m2870a(th, "hlUtil", "rc");
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ky$c */
    /* JADX INFO: compiled from: HttpLimitUtil.java */
    private static class c {

        /* JADX INFO: renamed from: a */
        Map<String, List<a>> f2054a;

        /* JADX INFO: renamed from: b */
        Map<String, String> f2055b;

        private c() {
            this.f2054a = new HashMap(8);
            this.f2055b = new HashMap(8);
        }

        /* synthetic */ c(byte b) {
            this();
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && getClass() == obj.getClass()) {
                c cVar = (c) obj;
                if (this.f2054a.equals(cVar.f2054a) && this.f2055b.equals(cVar.f2055b)) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            Map<String, List<a>> map = this.f2054a;
            int iHashCode = map != null ? map.hashCode() : 0;
            Map<String, String> map2 = this.f2055b;
            return iHashCode + (map2 != null ? map2.hashCode() : 0);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ky$a */
    /* JADX INFO: compiled from: HttpLimitUtil.java */
    private static class a {

        /* JADX INFO: renamed from: a */
        String f2049a;

        /* JADX INFO: renamed from: b */
        int f2050b;

        /* JADX INFO: renamed from: c */
        double f2051c;

        private a() {
        }

        /* synthetic */ a(byte b) {
            this();
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m3088a(String str, c cVar, String str2) {
        Map<String, List<a>> map;
        try {
            map = cVar.f2054a;
        } catch (Throwable th) {
            C0756ju.m2870a(th, "hlUtil", "inb");
        }
        if (map != null && map.size() > 0) {
            if (map.containsKey("*")) {
                Iterator<Map.Entry<String, List<a>>> it = map.entrySet().iterator();
                while (it.hasNext()) {
                    if (m3089a(it.next().getValue())) {
                        m3086a(false, str2, str, 1);
                        return true;
                    }
                }
            } else {
                String path = Uri.parse(str).getPath();
                if (map.containsKey(path) && m3089a(map.get(path))) {
                    m3086a(false, str2, str, 2);
                    return true;
                }
            }
            return false;
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m3089a(List<a> list) {
        if (list != null && list.size() > 0) {
            Iterator<a> it = list.iterator();
            while (it.hasNext()) {
                if (m3087a(it.next())) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m3087a(a aVar) {
        if (aVar == null || aVar.f2051c == 1.0d) {
            return false;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (!TextUtils.isEmpty(aVar.f2049a) && aVar.f2050b > 0) {
            long timeInMillis = jCurrentTimeMillis - C0729iu.m2658a(aVar.f2049a, "HH:mm:ss").getTimeInMillis();
            if (timeInMillis > 0 && timeInMillis < aVar.f2050b * 1000) {
                if (aVar.f2051c == 0.0d) {
                    return true;
                }
                if (f2046d == null) {
                    f2046d = new Random();
                }
                f2046d.setSeed(((long) UUID.randomUUID().hashCode()) + jCurrentTimeMillis);
                if (f2046d.nextDouble() > aVar.f2051c) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    private static String m3091b(String str, c cVar, String str2) {
        try {
            Map<String, String> map = cVar.f2055b;
            if (map != null && map.size() > 0) {
                Uri uri = Uri.parse(str);
                String authority = uri.getAuthority();
                if (!map.containsKey(authority)) {
                    return str;
                }
                String str3 = map.get(authority);
                str = uri.buildUpon().authority(str3).toString();
                m3082a(str2, authority, str3);
                return str;
            }
            return str;
        } catch (Throwable th) {
            C0756ju.m2870a(th, "hlUtil", "pdr");
            return str;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m3085a(boolean z, String str) {
        try {
            Context context = C0717ii.f1478c;
            if (context != null && !TextUtils.isEmpty(str)) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("timestamp", Long.valueOf(System.currentTimeMillis()));
                if (z) {
                    jSONObject.put("type", C0744ji.f1813g);
                } else {
                    jSONObject.put("type", C0744ji.f1812f);
                }
                jSONObject.put("name", str);
                jSONObject.put("version", C0744ji.m2806a(str));
                String string = jSONObject.toString();
                C0801ll c0801ll = new C0801ll(context, "core", "2.0", "O005");
                c0801ll.m3200a(string);
                C0802lm.m3205a(c0801ll, context);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m3082a(String str, String str2, String str3) {
        try {
            Context context = C0717ii.f1478c;
            if (context != null && !TextUtils.isEmpty(str)) {
                if (f2047e == null) {
                    f2047e = new ConcurrentHashMap<>(8);
                }
                synchronized (f2047e) {
                    if (f2047e.containsKey(str2)) {
                        return;
                    }
                    f2047e.put(str2, str3);
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("timestamp", System.currentTimeMillis());
                    jSONObject.put("type", C0744ji.f1816j);
                    jSONObject.put("name", str);
                    jSONObject.put("version", C0744ji.m2806a(str));
                    jSONObject.put("hostname", str2 + "#" + str3);
                    String string = jSONObject.toString();
                    if (TextUtils.isEmpty(string)) {
                        return;
                    }
                    C0801ll c0801ll = new C0801ll(context, "core", "2.0", "O005");
                    c0801ll.m3200a(string);
                    C0802lm.m3205a(c0801ll, context);
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m3086a(boolean z, String str, String str2, int i) {
        try {
            Context context = C0717ii.f1478c;
            if (context != null && !TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("timestamp", System.currentTimeMillis());
                String strM2806a = C0744ji.m2806a(str);
                if (z) {
                    jSONObject.put("type", C0744ji.f1815i);
                } else {
                    jSONObject.put("type", C0744ji.f1814h);
                }
                jSONObject.put("name", str);
                jSONObject.put("version", strM2806a);
                jSONObject.put("uri", Uri.parse(str2).getPath());
                jSONObject.put("blockLevel", i);
                String string = jSONObject.toString();
                if (TextUtils.isEmpty(string)) {
                    return;
                }
                C0801ll c0801ll = new C0801ll(context, "core", "2.0", "O005");
                c0801ll.m3200a(string);
                if (f2048f == null) {
                    f2048f = Collections.synchronizedList(new ArrayList(16));
                }
                synchronized (f2048f) {
                    f2048f.add(c0801ll);
                    if (f2048f.size() >= 15) {
                        m3077a();
                    }
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m3077a() {
        try {
            Context context = C0717ii.f1478c;
            if (context == null) {
                return;
            }
            C0802lm.m3206a(m3092b(), context);
        } catch (Throwable unused) {
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:19:0x0028
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1182)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    /* JADX INFO: renamed from: b */
    public static java.util.List<com.amap.api.col.p1093sl.C0801ll> m3092b() {
        /*
            r0 = 0
            java.util.List<com.amap.api.col.3sl.ll> r1 = com.amap.api.col.p1093sl.C0787ky.f2048f     // Catch: java.lang.Throwable -> L2a
            monitor-enter(r1)     // Catch: java.lang.Throwable -> L2a
            java.util.List<com.amap.api.col.3sl.ll> r2 = com.amap.api.col.p1093sl.C0787ky.f2048f     // Catch: java.lang.Throwable -> L20
            if (r2 == 0) goto L1e
            int r2 = r2.size()     // Catch: java.lang.Throwable -> L20
            if (r2 <= 0) goto L1e
            java.util.ArrayList r2 = new java.util.ArrayList     // Catch: java.lang.Throwable -> L20
            r2.<init>()     // Catch: java.lang.Throwable -> L20
            java.util.List<com.amap.api.col.3sl.ll> r0 = com.amap.api.col.p1093sl.C0787ky.f2048f     // Catch: java.lang.Throwable -> L28
            r2.addAll(r0)     // Catch: java.lang.Throwable -> L28
            java.util.List<com.amap.api.col.3sl.ll> r0 = com.amap.api.col.p1093sl.C0787ky.f2048f     // Catch: java.lang.Throwable -> L28
            r0.clear()     // Catch: java.lang.Throwable -> L28
            r0 = r2
        L1e:
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L20
            goto L2a
        L20:
            r2 = move-exception
            r3 = r2
            r2 = r0
            r0 = r3
        L24:
            monitor-exit(r1)     // Catch: java.lang.Throwable -> L28
            throw r0     // Catch: java.lang.Throwable -> L26
        L26:
            r0 = r2
            goto L2a
        L28:
            r0 = move-exception
            goto L24
        L2a:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.p1093sl.C0787ky.m3092b():java.util.List");
    }
}
