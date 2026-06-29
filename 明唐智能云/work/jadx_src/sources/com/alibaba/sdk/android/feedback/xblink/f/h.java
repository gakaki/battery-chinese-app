package com.alibaba.sdk.android.feedback.xblink.f;

import android.text.TextUtils;
import android.webkit.WebView;
import com.mtxny.ibms.Web;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Pattern;
import java.util.regex.PatternSyntaxException;

/* JADX INFO: loaded from: classes.dex */
public class h {
    private static h a;
    private Map b = new HashMap();
    private boolean c = false;

    private h() {
    }

    public static synchronized h a() {
        if (a == null) {
            a = new h();
        }
        return a;
    }

    public synchronized void a(WebView webView, String str) {
        if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
            com.alibaba.sdk.android.feedback.xblink.i.g.a("WVJsPatch", "start execute jspatch, url: " + str);
        }
        if (this.c && webView != null && !TextUtils.isEmpty(str)) {
            for (Map.Entry entry : this.b.entrySet()) {
                String str2 = (String) entry.getKey();
                i iVar = (i) entry.getValue();
                if (iVar == null) {
                    com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsPatch", "config is null");
                } else {
                    if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
                        com.alibaba.sdk.android.feedback.xblink.i.g.a("WVJsPatch", "start match rules, rule: " + str2);
                    }
                    if (iVar.b == null) {
                        try {
                            iVar.b = Pattern.compile(str2);
                        } catch (PatternSyntaxException unused) {
                            com.alibaba.sdk.android.feedback.xblink.i.g.b("WVJsPatch", "compile rule error, pattern: " + str2);
                        }
                    }
                    if (iVar.b != null && iVar.b.matcher(str).matches()) {
                        if (!iVar.a.startsWith(Web.METHOD_PROFIX)) {
                            iVar.a = Web.METHOD_PROFIX + iVar.a;
                        }
                        webView.loadUrl(iVar.a);
                        if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
                            com.alibaba.sdk.android.feedback.xblink.i.g.a("WVJsPatch", "url matched, start execute jspatch, jsString: " + iVar.a);
                        }
                    }
                }
            }
            return;
        }
        com.alibaba.sdk.android.feedback.xblink.i.g.e("WVJsPatch", "jspatch is not init, or parameter is empty.");
    }
}
