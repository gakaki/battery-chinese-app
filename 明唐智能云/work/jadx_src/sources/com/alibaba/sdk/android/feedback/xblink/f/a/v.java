package com.alibaba.sdk.android.feedback.xblink.f.a;

import android.app.Activity;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.provider.MediaStore;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
class v implements DialogInterface.OnClickListener {
    final /* synthetic */ u a;

    v(u uVar) {
        this.a = uVar;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        if (i == 0) {
            Intent intent = new Intent("android.media.action.IMAGE_CAPTURE");
            this.a.a(new File(com.alibaba.sdk.android.feedback.util.j.a));
            u uVar = this.a;
            StringBuilder sb = new StringBuilder();
            sb.append(com.alibaba.sdk.android.feedback.util.j.a);
            sb.append(File.separator);
            sb.append(com.alibaba.sdk.android.feedback.xblink.i.b.a("" + System.currentTimeMillis()));
            uVar.f = sb.toString();
            intent.putExtra("output", Uri.fromFile(new File(this.a.f)));
            this.a.a(0, intent);
            if (!(this.a.a instanceof Activity)) {
                return;
            }
            ((Activity) this.a.a).startActivityForResult(intent, 4001);
            if (this.a.g == null) {
                return;
            }
        } else {
            if (i != 1) {
                return;
            }
            this.a.a(1, new Intent("android.intent.action.PICK", MediaStore.Images.Media.EXTERNAL_CONTENT_URI));
            if (this.a.g == null) {
                return;
            }
        }
        this.a.g.b();
    }
}
