package com.alibaba.sdk.android.feedback.windvane;

import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
class h implements View.OnTouchListener {
    final /* synthetic */ WXBaseHybridActivity a;

    h(WXBaseHybridActivity wXBaseHybridActivity) {
        this.a = wXBaseHybridActivity;
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if ((action != 0 && action != 1) || view.hasFocus()) {
            return false;
        }
        view.requestFocus();
        return false;
    }
}
