package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.taobao.weex.WXEnvironment;
import kotlinx.coroutines.DebugKt;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fd */
/* JADX INFO: compiled from: AutoTCommonParam.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0631fd {

    /* JADX INFO: renamed from: a */
    private Context f1024a;

    /* JADX INFO: renamed from: b */
    private static String m1821b() {
        return DebugKt.DEBUG_PROPERTY_VALUE_OFF;
    }

    /* JADX INFO: renamed from: c */
    private static String m1822c() {
        return "ANDA0605000";
    }

    /* JADX INFO: renamed from: d */
    private static String m1823d() {
        return "";
    }

    /* JADX INFO: renamed from: f */
    private static String m1825f() {
        return "9.7.2";
    }

    /* JADX INFO: renamed from: g */
    private static String m1826g() {
        return "";
    }

    /* JADX INFO: renamed from: i */
    private static String m1828i() {
        return "";
    }

    /* JADX INFO: renamed from: j */
    private static String m1829j() {
        return "";
    }

    /* JADX INFO: renamed from: k */
    private static String m1830k() {
        return "";
    }

    /* JADX INFO: renamed from: l */
    private static String m1831l() {
        return "";
    }

    /* JADX INFO: renamed from: m */
    private static String m1832m() {
        return "";
    }

    /* JADX INFO: renamed from: n */
    private static String m1833n() {
        return "";
    }

    /* JADX INFO: renamed from: o */
    private static String m1834o() {
        return "";
    }

    /* JADX INFO: renamed from: p */
    private static String m1835p() {
        return "ANDH070308";
    }

    /* JADX INFO: renamed from: q */
    private static String m1836q() {
        return WXEnvironment.f4644OS;
    }

    /* JADX INFO: renamed from: r */
    private static String m1837r() {
        return "";
    }

    /* JADX INFO: renamed from: s */
    private static String m1838s() {
        return "";
    }

    public C0631fd(Context context) {
        this.f1024a = context.getApplicationContext();
    }

    /* JADX INFO: renamed from: e */
    private String m1824e() {
        return C0720il.m2507a(this.f1024a);
    }

    /* JADX INFO: renamed from: h */
    private static String m1827h() {
        return C0720il.m2534k();
    }

    /* JADX INFO: renamed from: a */
    public final String m1839a() {
        StringBuilder sb = new StringBuilder("personal_switch=");
        sb.append(m1821b());
        sb.append("&autodiv=");
        sb.append(m1822c());
        String strM1823d = m1823d();
        if (!TextUtils.isEmpty(strM1823d)) {
            sb.append("&tid=");
            sb.append(strM1823d);
        }
        String strM1824e = m1824e();
        if (!TextUtils.isEmpty(strM1824e)) {
            sb.append("&adiu=");
            sb.append(strM1824e);
        }
        String strM1825f = m1825f();
        if (!TextUtils.isEmpty(strM1825f)) {
            sb.append("&app_version=");
            sb.append(strM1825f);
        }
        String strM1826g = m1826g();
        if (!TextUtils.isEmpty(strM1826g)) {
            sb.append("&cifa=");
            sb.append(strM1826g);
        }
        String strM1827h = m1827h();
        if (!TextUtils.isEmpty(strM1827h)) {
            sb.append("&deviceid=");
            sb.append(strM1827h);
        }
        String strM1828i = m1828i();
        if (!TextUtils.isEmpty(strM1828i)) {
            sb.append("&did=");
            sb.append(strM1828i);
        }
        String strM1829j = m1829j();
        if (!TextUtils.isEmpty(strM1829j)) {
            sb.append("&didv=");
            sb.append(strM1829j);
        }
        String strM1830k = m1830k();
        if (!TextUtils.isEmpty(strM1830k)) {
            sb.append("&dic=");
            sb.append(strM1830k);
        }
        String strM1831l = m1831l();
        if (!TextUtils.isEmpty(strM1831l)) {
            sb.append("&dip=");
            sb.append(strM1831l);
        }
        String strM1832m = m1832m();
        if (!TextUtils.isEmpty(strM1832m)) {
            sb.append("&diu=");
            sb.append(strM1832m);
        }
        String strM1833n = m1833n();
        if (!TextUtils.isEmpty(strM1833n)) {
            sb.append("&diu2=");
            sb.append(strM1833n);
        }
        String strM1834o = m1834o();
        if (!TextUtils.isEmpty(strM1834o)) {
            sb.append("&diu3=");
            sb.append(strM1834o);
        }
        String strM1835p = m1835p();
        if (!TextUtils.isEmpty(strM1835p)) {
            sb.append("&div=");
            sb.append(strM1835p);
        }
        String strM1836q = m1836q();
        if (!TextUtils.isEmpty(strM1836q)) {
            sb.append("&os=");
            sb.append(strM1836q);
        }
        String strM1837r = m1837r();
        if (!TextUtils.isEmpty(strM1837r)) {
            sb.append("&stepid=");
            sb.append(strM1837r);
        }
        String strM1838s = m1838s();
        if (!TextUtils.isEmpty(strM1838s)) {
            sb.append("&session=");
            sb.append(strM1838s);
        }
        return sb.toString();
    }
}
