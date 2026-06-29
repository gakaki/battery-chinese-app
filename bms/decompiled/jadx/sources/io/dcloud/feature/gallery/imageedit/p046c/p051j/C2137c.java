package io.dcloud.feature.gallery.imageedit.p046c.p051j;

import android.graphics.Matrix;
import android.graphics.RectF;
import android.view.View;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2135a;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.j.c */
/* JADX INFO: loaded from: classes2.dex */
public class C2137c<StickerView extends View & InterfaceC2135a> implements InterfaceC2139e, InterfaceC2139e.a {

    /* JADX INFO: renamed from: a */
    private RectF f5739a;

    /* JADX INFO: renamed from: b */
    private StickerView f5740b;

    /* JADX INFO: renamed from: c */
    private InterfaceC2139e.a f5741c;

    /* JADX INFO: renamed from: d */
    private boolean f5742d = false;

    public C2137c(StickerView stickerview) {
        this.f5740b = stickerview;
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    /* JADX INFO: renamed from: a */
    public void mo6039a(InterfaceC2139e.a aVar) {
        this.f5741c = aVar;
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    /* JADX INFO: renamed from: a */
    public boolean mo6040a() {
        if (mo6044b()) {
            return false;
        }
        this.f5742d = true;
        mo6045c(this.f5740b);
        return true;
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    /* JADX INFO: renamed from: b */
    public void mo6043b(InterfaceC2139e.a aVar) {
        this.f5741c = null;
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    /* JADX INFO: renamed from: b */
    public boolean mo6044b() {
        return this.f5742d;
    }

    /* JADX INFO: renamed from: c */
    public boolean m6046c() {
        return mo6041a(this.f5740b);
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    public boolean dismiss() {
        if (!mo6044b()) {
            return false;
        }
        this.f5742d = false;
        mo6042b(this.f5740b);
        return true;
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e.a
    /* JADX INFO: renamed from: c */
    public <V extends View & InterfaceC2135a> void mo6045c(V v) {
        v.invalidate();
        InterfaceC2139e.a aVar = this.f5741c;
        if (aVar != null) {
            aVar.mo6045c(v);
        }
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    public RectF getFrame() {
        if (this.f5739a == null) {
            this.f5739a = new RectF(0.0f, 0.0f, this.f5740b.getWidth(), this.f5740b.getHeight());
            float x = this.f5740b.getX() + this.f5740b.getPivotX();
            float y = this.f5740b.getY() + this.f5740b.getPivotY();
            Matrix matrix = new Matrix();
            matrix.setTranslate(this.f5740b.getX(), this.f5740b.getY());
            matrix.postScale(this.f5740b.getScaleX(), this.f5740b.getScaleY(), x, y);
            matrix.mapRect(this.f5739a);
        }
        return this.f5739a;
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e.a
    /* JADX INFO: renamed from: b */
    public <V extends View & InterfaceC2135a> void mo6042b(V v) {
        this.f5739a = null;
        v.invalidate();
        InterfaceC2139e.a aVar = this.f5741c;
        if (aVar != null) {
            aVar.mo6042b(v);
        }
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e.a
    /* JADX INFO: renamed from: a */
    public <V extends View & InterfaceC2135a> boolean mo6041a(V v) {
        InterfaceC2139e.a aVar = this.f5741c;
        return aVar != null && aVar.mo6041a(v);
    }
}
