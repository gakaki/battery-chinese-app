package com.alibaba.sdk.android.feedback.util;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
final class m implements IUnreadCountCallback {
    final /* synthetic */ Context a;

    m(Context context) {
        this.a = context;
    }

    @Override // com.alibaba.sdk.android.feedback.util.IUnreadCountCallback
    public void onError(int i, String str) {
        l.a(false, this.a);
    }

    @Override // com.alibaba.sdk.android.feedback.util.IUnreadCountCallback
    public void onSuccess(int i) {
        l.a(i > 0, this.a);
    }
}
