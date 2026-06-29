package com.alibaba.sdk.android.feedback.impl;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
class b implements View.OnClickListener {
    final /* synthetic */ ErrorPageActivity a;

    b(ErrorPageActivity errorPageActivity) {
        this.a = errorPageActivity;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.a.finish();
    }
}
