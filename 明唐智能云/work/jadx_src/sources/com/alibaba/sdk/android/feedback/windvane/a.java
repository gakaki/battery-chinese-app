package com.alibaba.sdk.android.feedback.windvane;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
class a implements View.OnClickListener {
    final /* synthetic */ CustomHybirdActivity a;

    a(CustomHybirdActivity customHybirdActivity) {
        this.a = customHybirdActivity;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.a.finish();
    }
}
