package io.dcloud.feature.gallery.imageedit.p046c.p049h;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.text.TextUtils;
import io.dcloud.feature.gallery.imageedit.p046c.p052k.C2140a;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.h.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2130a extends AbstractC2131b {

    /* JADX INFO: renamed from: b */
    private Context f5725b;

    public C2130a(Context context, Uri uri) {
        super(uri);
        this.f5725b = context;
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
        try {
            InputStream inputStreamOpen = this.f5725b.getAssets().open(path.substring(1));
            return options.inJustDecodeBounds ? BitmapFactory.decodeStream(inputStreamOpen, null, options) : C2140a.m6052a(inputStreamOpen, options);
        } catch (IOException unused) {
            return null;
        }
    }
}
