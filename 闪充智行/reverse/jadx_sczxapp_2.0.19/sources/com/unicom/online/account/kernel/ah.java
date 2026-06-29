package com.unicom.online.account.kernel;

import com.taobao.weex.el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.adapter.util.DeviceInfo;

/* JADX INFO: loaded from: classes2.dex */
public final class ah {
    public static String a = "123.125.99.31";
    public static int o;
    public static c q;
    public static final String b = new String(n.b("MTAwMTAuY29t"));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f558c = new String(n.b("aWQ2Lm1l"));
    public static final String d = new String(n.b("Y21wYXNzcG9ydC5jb20="));
    public static final String e = new String(n.b("bXN2Ni53b3Ntcy5jbg=="));
    public static final String f = new String(n.b("YWxpLndvc21zLmNu"));
    public static final String g = new String(n.b("bS56enguY25rbG9nLmNvbQ=="));
    public static final String h = new String(n.b("dGVzdC53b3Ntcy5jbg=="));
    public static final String i = new String(n.b("YXV0aC53b3Ntcy5jbg=="));
    public static final String j = new String(n.b("c2RrbG9nLndvc21zLmNu"));
    public static final String k = new String(n.b("L2Ryby92MS9yZXBvcnQ="));
    public static final String l = new String(n.b("L3VuaWNvbUF1dGgvYW5kcm9pZC92My4wL3Fj"));
    public static final String m = new String(n.b("L3VuaWNvbUF1dGgvYW5kcm9pZC92My4wL3Fj"));
    public static final String n = new String(n.b("L3VuaWNvbVVhaWQvYW5kcm9pZC92MS4wL3Fj"));
    public static String p = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
    private static String r = "";
    private static String s = "";
    private static String t = "";
    private static int u = 5;
    private static int v = -1;
    private static String w = "";
    private static String x = "";
    private static String y = "";

    public static String a() {
        return p;
    }

    public static void a(int i2) {
        o = i2;
    }

    public static void a(String str) {
        p = str;
    }

    public static boolean a(String str, String str2) {
        ag.b("\nhostname : " + str + "\nsubjectName : " + str2);
        if (str.endsWith(".10010.com") && b(str2, "CN=10010.com")) {
            return true;
        }
        String str3 = i;
        if (str.equals(str3)) {
            if (b(str2, "CN=" + str3)) {
                return true;
            }
        }
        String str4 = e;
        if (str.equals(str4)) {
            if (b(str2, "CN=" + str4)) {
                return true;
            }
        }
        String str5 = f;
        if (str.equals(str5)) {
            if (b(str2, "CN=" + str5)) {
                return true;
            }
        }
        String str6 = h;
        if (str.equals(str6)) {
            if (b(str2, "CN=" + str6)) {
                return true;
            }
        }
        String str7 = g;
        if (str.equals(str7)) {
            if (b(str2, "CN=" + str7)) {
                return true;
            }
        }
        if (str.equals("id6.me") && b(str2, "CN=*.id6.me")) {
            return true;
        }
        return str.equals("cert.cmpassport.com") && b(str2, "CN=*.cmpassport.com");
    }

    public static String b() {
        return r;
    }

    public static String b(int i2) {
        StringBuilder sb;
        String str;
        if (aa.a(i2)) {
            sb = new StringBuilder(DeviceInfo.HTTPS_PROTOCOL);
            sb.append(i.g());
            str = l;
        } else if (aa.b(i2)) {
            sb = new StringBuilder(DeviceInfo.HTTPS_PROTOCOL);
            sb.append(i.g());
            str = n;
        } else {
            sb = new StringBuilder(DeviceInfo.HTTPS_PROTOCOL);
            sb.append(i.g());
            str = m;
        }
        sb.append(str);
        sb.append(Operators.CONDITION_IF_STRING);
        return sb.toString();
    }

    public static void b(String str) {
        r = str;
    }

    private static boolean b(String str, String str2) {
        return str.startsWith(str2) || str.endsWith(str2);
    }

    public static String c() {
        return s;
    }

    public static void c(int i2) {
        u = i2;
    }

    public static void c(String str) {
        s = str;
    }

    public static String d() {
        String strA = m.a();
        s = strA;
        return strA;
    }

    public static void d(int i2) {
        v = i2;
    }

    public static void d(String str) {
        ag.b("APN:".concat(String.valueOf(str)));
        t = str;
    }

    public static String e() {
        return t;
    }

    public static String e(String str) {
        return ("cmnet".equals(str) || "cmwap".equals(str)) ? "1" : ("3gwap".equals(str) || "uniwap".equals(str) || "3gnet".equals(str) || "uninet".equals(str)) ? "3" : ("ctnet".equals(str) || "ctwap".equals(str)) ? "2" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
    }

    public static int f() {
        return u;
    }

    public static void f(String str) {
        w = str;
    }

    public static int g() {
        return v;
    }

    public static void g(String str) {
        x = str;
    }

    public static void h(String str) {
        y = str;
    }
}
