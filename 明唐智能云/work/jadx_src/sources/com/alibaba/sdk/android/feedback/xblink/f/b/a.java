package com.alibaba.sdk.android.feedback.xblink.f.b;

import android.app.Activity;
import android.content.Intent;
import android.text.TextUtils;
import anetwork.channel.util.RequestConstant;
import com.alibaba.sdk.android.feedback.windvane.CustomHybirdActivity;
import com.alibaba.sdk.android.feedback.windvane.WXBaseHybridActivity;
import com.alibaba.sdk.android.feedback.xblink.f.m;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class a extends com.alibaba.sdk.android.feedback.xblink.f.a {
    public static int d = 4001;
    public static int e = 4002;
    private com.alibaba.sdk.android.feedback.xblink.f.b f = null;

    private void a(com.alibaba.sdk.android.feedback.xblink.f.b bVar, String str) {
        this.f = bVar;
        try {
            JSONObject jSONObject = new JSONObject(str);
            String string = jSONObject.has("url") ? jSONObject.getString("url") : null;
            boolean z = jSONObject.has("nav") ? jSONObject.getBoolean("nav") : false;
            boolean z2 = jSONObject.has("login") ? jSONObject.getBoolean("login") : true;
            boolean z3 = jSONObject.has(WXBaseHybridActivity.EXTERNAL) ? jSONObject.getBoolean(WXBaseHybridActivity.EXTERNAL) : false;
            int i = jSONObject.has("fullScreen") ? jSONObject.getInt("fullScreen") : 0;
            Intent intent = new Intent();
            intent.setClass(this.a, CustomHybirdActivity.class);
            intent.putExtra(WXBaseHybridActivity.NEED_LOGIN, z2);
            if (i == 0) {
                intent.putExtra(WXBaseHybridActivity.HIDE_TITLE, false);
            } else {
                intent.putExtra(WXBaseHybridActivity.HIDE_TITLE, true);
            }
            intent.putExtra(WXBaseHybridActivity.EXTERNAL, z3);
            intent.putExtra(WXBaseHybridActivity.NEED_SHOW_NAV, z);
            intent.putExtra("URL", string);
            if (bVar != null && bVar.a() != null) {
                String appkey = bVar.a().getAppkey();
                if (!TextUtils.isEmpty(appkey)) {
                    intent.putExtra(RequestConstant.APPKEY, appkey);
                }
            }
            if (this.a instanceof Activity) {
                ((Activity) this.a).startActivityForResult(intent, d);
            }
        } catch (JSONException | Exception unused) {
        }
    }

    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public void a(int i, int i2, Intent intent) {
        m mVar = new m();
        if (i == d && i2 == e) {
            mVar.a("url", intent.getStringExtra("url"));
            mVar.a();
            com.alibaba.sdk.android.feedback.xblink.f.b bVar = this.f;
            if (bVar != null) {
                bVar.a(mVar);
            }
        }
    }

    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public boolean a(String str, String str2, com.alibaba.sdk.android.feedback.xblink.f.b bVar) {
        if (!"createNewPage".equals(str)) {
            return false;
        }
        a(bVar, str2);
        return false;
    }
}
