package com.alibaba.sdk.android.feedback.xblink.activity;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import com.alibaba.sdk.android.feedback.xblink.i.g;

/* JADX INFO: loaded from: classes.dex */
class b extends BroadcastReceiver {
    final /* synthetic */ XBBaseHybridActivity a;

    b(XBBaseHybridActivity xBBaseHybridActivity) {
        this.a = xBBaseHybridActivity;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        String stringExtra;
        try {
            if (intent.getAction().equals("android.intent.action.CLOSE_SYSTEM_DIALOGS") && (stringExtra = intent.getStringExtra("reason")) != null) {
                if (!stringExtra.equals("homekey")) {
                    stringExtra.equals("recentapps");
                } else if (this.a.mWebView != null && this.a.mWebView.getWVCallBackContext() != null) {
                    this.a.mWebView.getWVCallBackContext().a("WXPage.onPaused", "{}");
                }
            }
        } catch (Exception e) {
            g.b(this.a.TAG, "FeedbackAPI Failed to extrack HomeKeyEventBroadCastReceiver intent action");
            e.printStackTrace();
        }
    }
}
