package io.dcloud.feature.gallery.imageedit.p046c.p049h;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.h.b */
/* JADX INFO: loaded from: classes2.dex */
public abstract class AbstractC2131b {

    /* JADX INFO: renamed from: a */
    private Uri f5726a;

    public AbstractC2131b(Uri uri) {
        this.f5726a = uri;
    }

    /* JADX INFO: renamed from: a */
    public abstract Bitmap mo6031a(BitmapFactory.Options options);

    /* JADX INFO: renamed from: a */
    public Uri m6032a() {
        return this.f5726a;
    }
}
