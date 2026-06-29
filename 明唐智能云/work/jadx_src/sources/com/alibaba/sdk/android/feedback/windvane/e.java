package com.alibaba.sdk.android.feedback.windvane;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
class e implements View.OnClickListener {
    final /* synthetic */ d a;

    e(d dVar) {
        this.a = dVar;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.a.a.post(new f(this, this.a.c.getWvUIModel()));
        this.a.a();
    }
}
