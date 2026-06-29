package com.alibaba.sdk.android.feedback.xblink.i;

import android.net.Uri;
import android.text.TextUtils;
import anet.channel.util.HttpConstant;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class h {
    private static Map a = new HashMap();

    static {
        for (e eVar : e.values()) {
            a.put(eVar.b(), eVar.c());
        }
    }

    public static String a(String str, String str2, String str3) {
        if (str == null || TextUtils.isEmpty(str2)) {
            return str;
        }
        Uri uri = Uri.parse(str);
        if (uri.getQueryParameter(str2) != null) {
            return str;
        }
        Uri.Builder builderBuildUpon = uri.buildUpon();
        builderBuildUpon.appendQueryParameter(str2, str3);
        return builderBuildUpon.toString();
    }

    public static boolean a(String str) {
        return !TextUtils.isEmpty(str) && (str.toLowerCase().startsWith("http://") || str.toLowerCase().startsWith("https://"));
    }

    public static String b(String str) {
        StringBuffer stringBuffer = new StringBuffer();
        try {
            Uri uri = Uri.parse(str);
            stringBuffer.append(uri.getScheme());
            stringBuffer.append(HttpConstant.SCHEME_SPLIT);
            stringBuffer.append(uri.getHost());
            stringBuffer.append(uri.getPath());
            return stringBuffer.toString();
        } catch (Exception unused) {
            return "";
        }
    }
}
