package com.alibaba.sdk.android.feedback.windvane;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
class i implements View.OnClickListener {
    final /* synthetic */ WXBaseHybridActivity a;

    i(WXBaseHybridActivity wXBaseHybridActivity) {
        this.a = wXBaseHybridActivity;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.a.finish();
    }
}
