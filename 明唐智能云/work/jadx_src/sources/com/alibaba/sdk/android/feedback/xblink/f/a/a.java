package com.alibaba.sdk.android.feedback.xblink.f.a;

import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import anet.channel.strategy.dispatch.DispatchConstants;
import java.util.Iterator;
import org.android.agoo.message.MessageService;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class a extends com.alibaba.sdk.android.feedback.xblink.f.a {
    private static final String d = a.class.getSimpleName();

    public void a(com.alibaba.sdk.android.feedback.xblink.f.b bVar, String str) {
        com.alibaba.sdk.android.feedback.xblink.f.m mVar = new com.alibaba.sdk.android.feedback.xblink.f.m();
        mVar.a("os", DispatchConstants.ANDROID);
        mVar.a("version", "4.5.1");
        if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
            com.alibaba.sdk.android.feedback.xblink.i.g.a("Base", "isWindVaneSDK: version=4.5.1");
        }
        bVar.a(mVar);
    }

    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public boolean a(String str, String str2, com.alibaba.sdk.android.feedback.xblink.f.b bVar) {
        if ("isWindVaneSDK".equals(str)) {
            a(bVar, str2);
            return true;
        }
        if ("plusUT".equals(str)) {
            b(bVar, str2);
            return true;
        }
        if ("isInstall".equals(str)) {
            c(bVar, str2);
            return true;
        }
        if (!"isAppsInstalled".equals(str)) {
            return false;
        }
        d(bVar, str2);
        return true;
    }

    public void b(com.alibaba.sdk.android.feedback.xblink.f.b bVar, String str) {
        boolean z = false;
        try {
            JSONObject jSONObject = new JSONObject(str);
            int i = jSONObject.getInt("eid");
            jSONObject.getString("a1");
            jSONObject.getString("a2");
            jSONObject.getString("a3");
            if (i >= 9100 && i < 9200) {
                z = true;
            }
        } catch (JSONException unused) {
        }
        com.alibaba.sdk.android.feedback.xblink.f.m mVar = new com.alibaba.sdk.android.feedback.xblink.f.m();
        if (!z) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b("Base", "plusUT: parameter error, param=" + str);
            mVar.a("HY_PARAM_ERR");
            bVar.b(mVar);
            return;
        }
        bVar.a(mVar);
        if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
            com.alibaba.sdk.android.feedback.xblink.i.g.a("Base", "plusUT: param=" + str);
        }
    }

    public void c(com.alibaba.sdk.android.feedback.xblink.f.b bVar, String str) {
        String string;
        try {
            string = new JSONObject(str).getString(DispatchConstants.ANDROID);
        } catch (JSONException unused) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b("Base", "isInstall parse params error, params: " + str);
            string = null;
        }
        com.alibaba.sdk.android.feedback.xblink.f.m mVar = new com.alibaba.sdk.android.feedback.xblink.f.m();
        boolean zA = com.alibaba.sdk.android.feedback.xblink.i.a.a(this.a, string);
        if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
            com.alibaba.sdk.android.feedback.xblink.i.g.a("Base", "isInstall " + zA + " for package " + string);
        }
        if (zA) {
            bVar.a(mVar);
        } else {
            bVar.b(mVar);
        }
    }

    public void d(com.alibaba.sdk.android.feedback.xblink.f.b bVar, String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            Iterator<String> itKeys = jSONObject.keys();
            com.alibaba.sdk.android.feedback.xblink.f.m mVar = new com.alibaba.sdk.android.feedback.xblink.f.m();
            PackageManager packageManager = this.a.getPackageManager();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                try {
                    PackageInfo packageInfo = null;
                    try {
                        packageInfo = packageManager.getPackageInfo(jSONObject.getJSONObject(next).optString(DispatchConstants.ANDROID), 0);
                    } catch (Exception unused) {
                    }
                    mVar.a(next, packageInfo == null ? MessageService.MSG_DB_READY_REPORT : "1");
                } catch (JSONException e) {
                    com.alibaba.sdk.android.feedback.xblink.i.g.b(d, e + "");
                    mVar.a(next, MessageService.MSG_DB_READY_REPORT);
                }
            }
            mVar.a();
            com.alibaba.sdk.android.feedback.xblink.f.c.a(bVar, mVar.b());
        } catch (JSONException e2) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b(d, e2 + "");
            com.alibaba.sdk.android.feedback.xblink.f.c.b(bVar, "{}");
        }
    }
}
