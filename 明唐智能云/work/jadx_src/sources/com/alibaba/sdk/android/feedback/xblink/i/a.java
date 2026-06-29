package com.alibaba.sdk.android.feedback.xblink.i;

import android.content.Context;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import com.alibaba.sdk.android.feedback.xblink.webview.HybridPlusWebView;
import com.huawei.hms.framework.common.ContainerUtils;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private static final String a = a.class.getSimpleName();

    public static String a(String str) {
        int iIndexOf;
        if (TextUtils.isEmpty(str) || (iIndexOf = str.indexOf(HybridPlusWebView.CHARSET)) == -1 || str.indexOf(ContainerUtils.KEY_VALUE_DELIMITER, iIndexOf) == -1) {
            return "";
        }
        String strSubstring = str.substring(str.indexOf(ContainerUtils.KEY_VALUE_DELIMITER, iIndexOf) + 1);
        int iIndexOf2 = strSubstring.indexOf(";");
        if (iIndexOf2 != -1) {
            strSubstring = strSubstring.substring(0, iIndexOf2).trim();
        }
        return strSubstring.trim();
    }

    public static boolean a(Context context, String str) {
        if (context != null && !TextUtils.isEmpty(str)) {
            try {
                PackageManager packageManager = context.getPackageManager();
                if (packageManager != null) {
                    return packageManager.getPackageInfo(str, 0) != null;
                }
            } catch (PackageManager.NameNotFoundException e) {
                g.b(a, e + "");
            }
        }
        return false;
    }
}
