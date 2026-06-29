package com.alibaba.sdk.android.feedback.xblink.f.a;

import android.app.Activity;
import android.content.Intent;
import android.provider.MediaStore;
import android.view.View;
import android.widget.Toast;
import androidx.core.content.ContextCompat;
import com.amap.api.services.core.AMapException;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
class x implements View.OnClickListener {
    final /* synthetic */ u a;

    x(u uVar) {
        this.a = uVar;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (!this.a.h[0].equals(view.getTag())) {
            if (!this.a.h[1].equals(view.getTag())) {
                com.alibaba.sdk.android.feedback.xblink.i.g.e("WXPhoto", "take photo cancel, and callback.");
                this.a.e.b(new com.alibaba.sdk.android.feedback.xblink.f.m());
                return;
            }
            com.alibaba.sdk.android.feedback.xblink.i.g.a("WXPhoto", "start to pick photo from system album.");
            Intent intent = new Intent("android.intent.action.PICK", MediaStore.Images.Media.EXTERNAL_CONTENT_URI);
            if (this.a.a instanceof Activity) {
                ((Activity) this.a.a).startActivityForResult(intent, AMapException.CODE_AMAP_SHARE_SIGNATURE_FAILURE);
            }
            if (this.a.g != null) {
                this.a.g.b();
                return;
            }
            return;
        }
        com.alibaba.sdk.android.feedback.xblink.i.g.a("WXPhoto", "start to open system camera.");
        if (ContextCompat.checkSelfPermission(com.alibaba.sdk.android.feedback.a.b.n(), "android.permission.CAMERA") != 0) {
            Toast.makeText(com.alibaba.sdk.android.feedback.a.b.n(), "Camera Permission Denied", 0).show();
            return;
        }
        Intent intent2 = new Intent("android.media.action.IMAGE_CAPTURE");
        this.a.a(new File(com.alibaba.sdk.android.feedback.util.j.a));
        u uVar = this.a;
        StringBuilder sb = new StringBuilder();
        sb.append(com.alibaba.sdk.android.feedback.util.j.a);
        sb.append(File.separator);
        sb.append(com.alibaba.sdk.android.feedback.xblink.i.b.a("" + System.currentTimeMillis()));
        uVar.f = sb.toString();
        intent2.putExtra("output", u.a(this.a.a, new File(this.a.f)));
        if (this.a.a instanceof Activity) {
            ((Activity) this.a.a).startActivityForResult(intent2, 4001);
            if (this.a.g != null) {
                this.a.g.b();
            }
        }
    }
}
