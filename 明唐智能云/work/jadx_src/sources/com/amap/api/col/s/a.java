package com.amap.api.col.s;

import android.content.Context;
import android.text.TextUtils;
import anet.channel.strategy.dispatch.DispatchConstants;

/* JADX INFO: compiled from: AutoTCommonParam.java */
/* JADX INFO: loaded from: classes.dex */
public final class a {
    private Context a;

    private static String b() {
        return "ANDA0605000";
    }

    private static String c() {
        return "";
    }

    private static String e() {
        return "9.7.0";
    }

    private static String f() {
        return "";
    }

    private static String h() {
        return "";
    }

    private static String i() {
        return "";
    }

    private static String j() {
        return "";
    }

    private static String k() {
        return "";
    }

    private static String l() {
        return "";
    }

    private static String m() {
        return "";
    }

    private static String n() {
        return "";
    }

    private static String o() {
        return "ANDH070308";
    }

    private static String p() {
        return DispatchConstants.ANDROID;
    }

    private static String q() {
        return "";
    }

    private static String r() {
        return "";
    }

    public a(Context context) {
        this.a = context.getApplicationContext();
    }

    private String d() {
        return ca.a(this.a);
    }

    private static String g() {
        return ca.k();
    }

    public final String a() {
        StringBuilder sb = new StringBuilder("");
        sb.append("personal_switch=false");
        sb.append("&autodiv=");
        sb.append(b());
        String strC = c();
        if (!TextUtils.isEmpty(strC)) {
            sb.append("&tid=");
            sb.append(strC);
        }
        String strD = d();
        if (!TextUtils.isEmpty(strD)) {
            sb.append("&adiu=");
            sb.append(strD);
        }
        String strE = e();
        if (!TextUtils.isEmpty(strE)) {
            sb.append("&app_version=");
            sb.append(strE);
        }
        String strF = f();
        if (!TextUtils.isEmpty(strF)) {
            sb.append("&cifa=");
            sb.append(strF);
        }
        String strG = g();
        if (!TextUtils.isEmpty(strG)) {
            sb.append("&deviceid=");
            sb.append(strG);
        }
        String strH = h();
        if (!TextUtils.isEmpty(strH)) {
            sb.append("&did=");
            sb.append(strH);
        }
        String strI = i();
        if (!TextUtils.isEmpty(strI)) {
            sb.append("&didv=");
            sb.append(strI);
        }
        String strJ = j();
        if (!TextUtils.isEmpty(strJ)) {
            sb.append("&dic=");
            sb.append(strJ);
        }
        String strK = k();
        if (!TextUtils.isEmpty(strK)) {
            sb.append("&dip=");
            sb.append(strK);
        }
        String strL = l();
        if (!TextUtils.isEmpty(strL)) {
            sb.append("&diu=");
            sb.append(strL);
        }
        String strM = m();
        if (!TextUtils.isEmpty(strM)) {
            sb.append("&diu2=");
            sb.append(strM);
        }
        String strN = n();
        if (!TextUtils.isEmpty(strN)) {
            sb.append("&diu3=");
            sb.append(strN);
        }
        String strO = o();
        if (!TextUtils.isEmpty(strO)) {
            sb.append("&div=");
            sb.append(strO);
        }
        String strP = p();
        if (!TextUtils.isEmpty(strP)) {
            sb.append("&os=");
            sb.append(strP);
        }
        String strQ = q();
        if (!TextUtils.isEmpty(strQ)) {
            sb.append("&stepid=");
            sb.append(strQ);
        }
        String strR = r();
        if (!TextUtils.isEmpty(strR)) {
            sb.append("&session=");
            sb.append(strR);
        }
        return sb.toString();
    }
}
