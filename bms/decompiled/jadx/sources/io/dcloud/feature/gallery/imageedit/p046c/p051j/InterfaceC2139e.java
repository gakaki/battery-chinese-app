package io.dcloud.feature.gallery.imageedit.p046c.p051j;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.view.View;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.j.e */
/* JADX INFO: loaded from: classes2.dex */
public interface InterfaceC2139e {

    /* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.j.e$a */
    public interface a {
        /* JADX INFO: renamed from: a */
        <V extends View & InterfaceC2135a> boolean mo6041a(V v);

        /* JADX INFO: renamed from: b */
        <V extends View & InterfaceC2135a> void mo6042b(V v);

        /* JADX INFO: renamed from: c */
        <V extends View & InterfaceC2135a> void mo6045c(V v);
    }

    /* JADX INFO: renamed from: a */
    void mo6048a(Canvas canvas);

    /* JADX INFO: renamed from: a */
    void mo6039a(a aVar);

    /* JADX INFO: renamed from: a */
    boolean mo6040a();

    /* JADX INFO: renamed from: b */
    void mo6043b(a aVar);

    /* JADX INFO: renamed from: b */
    boolean mo6044b();

    boolean dismiss();

    RectF getFrame();
}
