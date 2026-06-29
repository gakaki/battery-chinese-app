package com.alibaba.sdk.android.feedback.impl;

import com.alibaba.sdk.android.utils.crashdefend.SDKMessageCallback;

/* JADX INFO: loaded from: classes.dex */
final class c implements SDKMessageCallback {
    c() {
    }

    @Override // com.alibaba.sdk.android.utils.crashdefend.SDKMessageCallback
    public void crashDefendMessage(int i, int i2) {
        if (i > i2) {
            Boolean unused = FeedbackAPI.isEnabled = true;
            com.alibaba.sdk.android.feedback.xblink.i.g.a("FeedbackAPI", "Feedback init success!");
        } else {
            Boolean unused2 = FeedbackAPI.isEnabled = false;
            com.alibaba.sdk.android.feedback.xblink.i.g.b("FeedbackAPI", "Feedback init failed,cause crashCount > limitCount!");
        }
    }
}
