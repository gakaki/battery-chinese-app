package io.dcloud.feature.gallery.imageedit.p046c.p049h;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.text.TextUtils;
import io.dcloud.feature.gallery.imageedit.p046c.p052k.C2140a;
import java.io.File;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.h.c */
/* JADX INFO: loaded from: classes2.dex */
public class C2132c extends AbstractC2131b {
    public C2132c(Uri uri) {
        super(uri);
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p049h.AbstractC2131b
    /* JADX INFO: renamed from: a */
    public Bitmap mo6031a(BitmapFactory.Options options) {
        Uri uriM6032a = m6032a();
        if (uriM6032a == null) {
            return null;
        }
        String path = uriM6032a.getPath();
        if (TextUtils.isEmpty(path)) {
            return null;
        }
        File file = new File(path);
        if (file.exists()) {
            return options.inJustDecodeBounds ? BitmapFactory.decodeFile(path, options) : C2140a.m6051a(file, options);
        }
        return null;
    }
}
