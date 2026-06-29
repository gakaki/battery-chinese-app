package com.alibaba.sdk.android.feedback.xblink.f.a;

import android.graphics.Color;
import com.alibaba.sdk.android.feedback.xblink.webview.XBHybridWebView;
import com.huawei.hms.push.constant.RemoteMessageConst;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class b extends com.alibaba.sdk.android.feedback.xblink.f.a {
    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public boolean a(String str, String str2, com.alibaba.sdk.android.feedback.xblink.f.b bVar) {
        if (!str.contentEquals("setToolBar")) {
            return false;
        }
        com.alibaba.sdk.android.feedback.xblink.i.g.a("WVToolBarManager", "FeedbackAPI setToolBar " + str2);
        try {
            JSONObject jSONObject = new JSONObject(str2).getJSONObject("navbar").getJSONObject("style");
            com.alibaba.sdk.android.feedback.util.l.a(Color.parseColor(jSONObject.getString(RemoteMessageConst.Notification.COLOR)));
            com.alibaba.sdk.android.feedback.util.l.b(Color.parseColor(jSONObject.getString("backgroundColor")));
        } catch (Exception unused) {
        }
        this.b.onMessage(XBHybridWebView.NOTIFY_TOOL_BAR_SETTING, str2);
        return true;
    }
}
