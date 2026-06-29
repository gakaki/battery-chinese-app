package com.amap.api.col.p1093sl;

import android.R;
import android.app.Dialog;
import android.content.Context;
import android.view.Window;
import android.view.WindowManager;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ex */
/* JADX INFO: compiled from: BottomDialogBase.java */
/* JADX INFO: loaded from: classes.dex */
abstract class AbstractDialogC0624ex extends Dialog {
    /* JADX INFO: renamed from: a */
    protected abstract void mo1765a();

    public AbstractDialogC0624ex(Context context) {
        super(context);
        m1767b();
    }

    /* JADX INFO: renamed from: b */
    private void m1767b() {
        Window window = getWindow();
        if (window != null) {
            window.requestFeature(1);
            mo1765a();
            window.getDecorView().setPadding(0, 0, 0, 0);
            WindowManager.LayoutParams attributes = window.getAttributes();
            if (attributes != null) {
                attributes.width = -1;
                attributes.height = -2;
                attributes.gravity = 80;
            }
            window.setAttributes(attributes);
            window.setBackgroundDrawableResource(R.color.transparent);
        }
    }
}
