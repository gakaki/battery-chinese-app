package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lf */
/* JADX INFO: compiled from: URIRestrictManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0795lf {

    /* JADX INFO: renamed from: a */
    static final /* synthetic */ boolean f2191a = true;

    /* JADX INFO: renamed from: b */
    private static C0795lf f2192b;

    /* JADX INFO: renamed from: c */
    private final Map<String, Map<String, List<String>>> f2193c = new HashMap();

    /* JADX INFO: renamed from: d */
    private final Map<String, List<String>> f2194d = new HashMap();

    /* JADX INFO: renamed from: e */
    private final List<String> f2195e = new ArrayList();

    /* JADX INFO: renamed from: a */
    public static synchronized C0795lf m3179a() {
        if (f2192b == null) {
            f2192b = new C0795lf();
        }
        return f2192b;
    }

    /* JADX INFO: renamed from: a */
    public final boolean m3183a(String str) {
        a aVarM3178a;
        if (str == null || str.length() == 0 || (aVarM3178a = m3178a(m3181b(str))) == null) {
            return false;
        }
        return m3182b(aVarM3178a);
    }

    /* JADX INFO: renamed from: b */
    private static a m3181b(String str) {
        try {
            return new a(new URL(str));
        } catch (MalformedURLException unused) {
            String str2 = null;
            if (str.contains("://")) {
                return null;
            }
            while (str.startsWith("/")) {
                str = str.substring(1);
            }
            String[] strArrSplit = str.split("/");
            int i = 0;
            if (strArrSplit[0].contains(Operators.DOT_STR)) {
                str2 = strArrSplit[0];
                i = 1;
            }
            StringBuilder sb = new StringBuilder();
            while (i < strArrSplit.length) {
                if (sb.length() > 0) {
                    sb.append("/");
                }
                sb.append(strArrSplit[i]);
                i++;
            }
            if (sb.length() > 0 && sb.charAt(sb.length() - 1) == '/') {
                sb.deleteCharAt(sb.length() - 1);
            }
            return new a(str2, sb.toString());
        }
    }

    /* JADX INFO: renamed from: a */
    private static a m3178a(a aVar) {
        if (aVar == null) {
            return null;
        }
        if (aVar.f2198c == null || aVar.f2198c.length() == 0) {
            return aVar;
        }
        while (aVar.f2198c.charAt(aVar.f2198c.length() - 1) == '/') {
            aVar.f2198c = aVar.f2198c.substring(0, aVar.f2198c.length() - 1);
        }
        while (aVar.f2198c.charAt(0) == '/') {
            aVar.f2198c = aVar.f2198c.substring(1);
        }
        return aVar;
    }

    /* JADX INFO: renamed from: b */
    private synchronized boolean m3182b(a aVar) {
        if (aVar != null) {
            if (aVar.f2198c.length() != 0) {
                Map<String, List<String>> map = this.f2194d;
                if (aVar.f2196a != null && this.f2193c.containsKey(aVar.f2196a)) {
                    map = this.f2193c.get(aVar.f2196a);
                }
                List<String> list = this.f2195e;
                boolean z = f2191a;
                if (!z && map == null) {
                    throw new AssertionError();
                }
                if (aVar.f2197b != null && map.containsKey(aVar.f2197b)) {
                    list = map.get(aVar.f2197b);
                }
                if (!z && list == null) {
                    throw new AssertionError();
                }
                Iterator<String> it = list.iterator();
                while (it.hasNext()) {
                    if (m3180a(it.next(), aVar.f2198c)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m3180a(String str, String str2) {
        String[] strArrSplit = str.split("/");
        String[] strArrSplit2 = str2.split("/");
        if (strArrSplit2.length < strArrSplit.length) {
            return false;
        }
        for (int i = 0; i < strArrSplit.length; i++) {
            if (!strArrSplit[i].equals("*") && !strArrSplit[i].equals(strArrSplit2[i])) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.lf$a */
    /* JADX INFO: compiled from: URIRestrictManager.java */
    private static class a {

        /* JADX INFO: renamed from: a */
        public String f2196a;

        /* JADX INFO: renamed from: b */
        public String f2197b;

        /* JADX INFO: renamed from: c */
        public String f2198c;

        public a(URL url) {
            this.f2196a = url.getProtocol();
            this.f2197b = url.getHost();
            this.f2198c = url.getPath();
        }

        public a(String str, String str2) {
            this.f2196a = null;
            this.f2197b = str;
            this.f2198c = str2;
        }
    }
}
