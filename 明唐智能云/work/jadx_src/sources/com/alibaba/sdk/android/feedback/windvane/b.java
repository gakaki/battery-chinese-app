package com.alibaba.sdk.android.feedback.windvane;

import android.content.Intent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
class b implements View.OnClickListener {
    final /* synthetic */ CustomHybirdActivity a;

    b(CustomHybirdActivity customHybirdActivity) {
        this.a = customHybirdActivity;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Intent intent = new Intent();
        intent.putExtra("url", this.a.mUrl);
        this.a.setResult(com.alibaba.sdk.android.feedback.xblink.f.b.a.e, intent);
        if (this.a.mPageAction.a()) {
            this.a.mPageAction.b();
        } else if (this.a.isCanGoBack()) {
            this.a.webview.goBack();
        } else {
            this.a.finish();
        }
    }
}
