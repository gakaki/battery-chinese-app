package com.alibaba.sdk.android.feedback.xblink.activity;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import anetwork.channel.util.RequestConstant;

/* JADX INFO: loaded from: classes.dex */
class a extends BroadcastReceiver {
    final /* synthetic */ XBBaseHybridActivity a;

    a(XBBaseHybridActivity xBBaseHybridActivity) {
        this.a = xBBaseHybridActivity;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        String str;
        if (intent == null) {
            return;
        }
        String action = intent.getAction();
        String stringExtra = intent.getStringExtra("data");
        String stringExtra2 = this.a.getIntent().getStringExtra(RequestConstant.APPKEY);
        if (TextUtils.isEmpty(stringExtra2)) {
            str = "WXCOMMUNICATIONPUSH" + this.a.url;
        } else {
            str = "WXCOMMUNICATIONPUSH" + stringExtra2;
        }
        if (this.a.url == null || !str.equals(action)) {
            return;
        }
        XBBaseHybridActivity xBBaseHybridActivity = this.a;
        xBBaseHybridActivity.onBroadcast(xBBaseHybridActivity.mWebView, stringExtra);
    }
}
