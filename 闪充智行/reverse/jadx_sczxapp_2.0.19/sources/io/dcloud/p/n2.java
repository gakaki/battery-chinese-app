package io.dcloud.p;

import android.graphics.Matrix;
import android.graphics.RectF;
import android.view.View;
import io.dcloud.p.p2;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class n2 implements p2, p2.a {
    private RectF a;
    private View b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private p2.a f779c;
    private boolean d = false;

    public n2(View view) {
        this.b = view;
    }

    @Override // io.dcloud.p.p2
    public boolean a() {
        return this.d;
    }

    @Override // io.dcloud.p.p2
    public boolean b() {
        if (a()) {
            return false;
        }
        this.d = true;
        a(this.b);
        return true;
    }

    public boolean c() {
        return b(this.b);
    }

    @Override // io.dcloud.p.p2
    public boolean dismiss() {
        if (!a()) {
            return false;
        }
        this.d = false;
        c(this.b);
        return true;
    }

    @Override // io.dcloud.p.p2
    public RectF getFrame() {
        if (this.a == null) {
            this.a = new RectF(0.0f, 0.0f, this.b.getWidth(), this.b.getHeight());
            float x = this.b.getX() + this.b.getPivotX();
            float y = this.b.getY() + this.b.getPivotY();
            Matrix matrix = new Matrix();
            matrix.setTranslate(this.b.getX(), this.b.getY());
            matrix.postScale(this.b.getScaleX(), this.b.getScaleY(), x, y);
            matrix.mapRect(this.a);
        }
        return this.a;
    }

    @Override // io.dcloud.p.p2
    public void a(p2.a aVar) {
        this.f779c = aVar;
    }

    @Override // io.dcloud.p.p2.a
    public void c(View view) {
        this.a = null;
        view.invalidate();
        p2.a aVar = this.f779c;
        if (aVar != null) {
            aVar.c(view);
        }
    }

    @Override // io.dcloud.p.p2.a
    public void a(View view) {
        view.invalidate();
        p2.a aVar = this.f779c;
        if (aVar != null) {
            aVar.a(view);
        }
    }

    @Override // io.dcloud.p.p2
    public void b(p2.a aVar) {
        this.f779c = null;
    }

    @Override // io.dcloud.p.p2.a
    public boolean b(View view) {
        p2.a aVar = this.f779c;
        return aVar != null && aVar.b(view);
    }
}
