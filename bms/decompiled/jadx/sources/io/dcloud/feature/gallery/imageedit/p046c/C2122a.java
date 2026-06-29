package io.dcloud.feature.gallery.imageedit.p046c;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.CornerPathEffect;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.Log;
import io.dcloud.feature.gallery.imageedit.p046c.p048g.C2129b;
import io.dcloud.feature.gallery.imageedit.p046c.p048g.InterfaceC2128a;
import io.dcloud.feature.gallery.imageedit.p046c.p050i.C2133a;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2135a;
import io.dcloud.feature.gallery.imageedit.p046c.p052k.C2141b;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2122a {

    /* JADX INFO: renamed from: a */
    private static final Bitmap f5645a = Bitmap.createBitmap(100, 100, Bitmap.Config.ARGB_8888);

    /* JADX INFO: renamed from: A */
    private List<C2124c> f5646A;

    /* JADX INFO: renamed from: B */
    private Paint f5647B;

    /* JADX INFO: renamed from: C */
    private Paint f5648C;

    /* JADX INFO: renamed from: D */
    private Paint f5649D;

    /* JADX INFO: renamed from: E */
    private Matrix f5650E;

    /* JADX INFO: renamed from: F */
    private List<c> f5651F;

    /* JADX INFO: renamed from: b */
    private Bitmap f5652b;

    /* JADX INFO: renamed from: c */
    private Bitmap f5653c;

    /* JADX INFO: renamed from: d */
    private b f5654d;

    /* JADX INFO: renamed from: n */
    private InterfaceC2128a.a f5664n;

    /* JADX INFO: renamed from: s */
    private EnumC2123b f5669s;

    /* JADX INFO: renamed from: t */
    private boolean f5670t;

    /* JADX INFO: renamed from: u */
    private RectF f5671u;

    /* JADX INFO: renamed from: v */
    private boolean f5672v;

    /* JADX INFO: renamed from: w */
    private boolean f5673w;

    /* JADX INFO: renamed from: x */
    private InterfaceC2135a f5674x;

    /* JADX INFO: renamed from: y */
    private List<InterfaceC2135a> f5675y;

    /* JADX INFO: renamed from: z */
    private List<C2124c> f5676z;

    /* JADX INFO: renamed from: e */
    private RectF f5655e = new RectF();

    /* JADX INFO: renamed from: f */
    private RectF f5656f = new RectF();

    /* JADX INFO: renamed from: g */
    private RectF f5657g = new RectF();

    /* JADX INFO: renamed from: h */
    private RectF f5658h = new RectF();

    /* JADX INFO: renamed from: i */
    private float f5659i = 0.0f;

    /* JADX INFO: renamed from: j */
    private float f5660j = 0.0f;

    /* JADX INFO: renamed from: k */
    private float f5661k = 0.0f;

    /* JADX INFO: renamed from: l */
    private boolean f5662l = false;

    /* JADX INFO: renamed from: m */
    private boolean f5663m = false;

    /* JADX INFO: renamed from: o */
    private boolean f5665o = true;

    /* JADX INFO: renamed from: p */
    private Path f5666p = new Path();

    /* JADX INFO: renamed from: q */
    private C2129b f5667q = new C2129b();

    /* JADX INFO: renamed from: r */
    private boolean f5668r = false;

    /* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.a$a */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f5677a;

        static {
            int[] iArr = new int[EnumC2123b.values().length];
            f5677a = iArr;
            try {
                iArr[EnumC2123b.DOODLE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f5677a[EnumC2123b.MOSAIC.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.a$b */
    public interface b {
        /* JADX INFO: renamed from: a */
        void mo5897a();

        /* JADX INFO: renamed from: b */
        void mo5901b();
    }

    /* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.a$c */
    public interface c {
        /* JADX INFO: renamed from: a */
        void mo5986a();
    }

    public C2122a() {
        EnumC2123b enumC2123b = EnumC2123b.NONE;
        this.f5669s = enumC2123b;
        EnumC2123b enumC2123b2 = EnumC2123b.CLIP;
        this.f5670t = enumC2123b == enumC2123b2;
        this.f5671u = new RectF();
        this.f5672v = false;
        this.f5673w = false;
        this.f5675y = new ArrayList();
        this.f5676z = new ArrayList();
        this.f5646A = new ArrayList();
        this.f5650E = new Matrix();
        this.f5666p.setFillType(Path.FillType.WINDING);
        Paint paint = new Paint(1);
        this.f5647B = paint;
        paint.setStyle(Paint.Style.STROKE);
        this.f5647B.setStrokeWidth(14.0f);
        this.f5647B.setColor(-65536);
        this.f5647B.setPathEffect(new CornerPathEffect(14.0f));
        this.f5647B.setStrokeCap(Paint.Cap.ROUND);
        this.f5647B.setStrokeJoin(Paint.Join.ROUND);
        this.f5651F = new ArrayList();
        this.f5652b = f5645a;
        if (this.f5669s == enumC2123b2) {
            m5925g();
        }
    }

    /* JADX INFO: renamed from: b */
    private void m5920b(float f) {
        this.f5650E.setRotate(f, this.f5656f.centerX(), this.f5656f.centerY());
        for (InterfaceC2135a interfaceC2135a : this.f5675y) {
            this.f5650E.mapRect(interfaceC2135a.getFrame());
            interfaceC2135a.setRotation(interfaceC2135a.getRotation() + f);
            interfaceC2135a.setX(interfaceC2135a.getFrame().centerX() - interfaceC2135a.getPivotX());
            interfaceC2135a.setY(interfaceC2135a.getFrame().centerY() - interfaceC2135a.getPivotY());
        }
    }

    /* JADX INFO: renamed from: o */
    private void m5928o() {
        if (this.f5669s == EnumC2123b.CLIP) {
            this.f5667q.m6016a(this.f5656f, m5967f());
        }
    }

    /* JADX INFO: renamed from: v */
    private void m5929v() {
        if (this.f5656f.isEmpty()) {
            return;
        }
        float fMin = Math.min(this.f5671u.width() / this.f5656f.width(), this.f5671u.height() / this.f5656f.height());
        this.f5650E.setScale(fMin, fMin, this.f5656f.centerX(), this.f5656f.centerY());
        this.f5650E.postTranslate(this.f5671u.centerX() - this.f5656f.centerX(), this.f5671u.centerY() - this.f5656f.centerY());
        this.f5650E.mapRect(this.f5655e);
        this.f5650E.mapRect(this.f5656f);
    }

    /* JADX INFO: renamed from: a */
    public void m5936a(Bitmap bitmap) {
        if (bitmap == null || bitmap.isRecycled()) {
            return;
        }
        this.f5652b = bitmap;
        Bitmap bitmap2 = this.f5653c;
        if (bitmap2 != null) {
            bitmap2.recycle();
        }
        this.f5653c = null;
        m5926l();
        m5927n();
    }

    /* JADX INFO: renamed from: a */
    public void m5940a(b bVar) {
        this.f5654d = bVar;
    }

    /* JADX INFO: renamed from: b */
    public RectF m5947b() {
        return this.f5656f;
    }

    /* JADX INFO: renamed from: b */
    public void m5953b(boolean z) {
        this.f5663m = false;
        this.f5668r = true;
    }

    /* JADX INFO: renamed from: c */
    public EnumC2123b m5955c() {
        return this.f5669s;
    }

    /* JADX INFO: renamed from: c */
    public void m5957c(float f) {
        this.f5660j = f;
    }

    /* JADX INFO: renamed from: d */
    public float m5958d() {
        return this.f5660j;
    }

    /* JADX INFO: renamed from: d */
    public void m5961d(InterfaceC2135a interfaceC2135a) {
        m5921b(interfaceC2135a);
    }

    /* JADX INFO: renamed from: e */
    public void m5963e(float f) {
        this.f5661k = f;
    }

    /* JADX INFO: renamed from: f */
    public float m5967f() {
        return this.f5661k;
    }

    protected void finalize() throws Throwable {
        super.finalize();
        Bitmap bitmap = f5645a;
        if (bitmap != null) {
            bitmap.recycle();
        }
    }

    /* JADX INFO: renamed from: h */
    public boolean m5973h() {
        return this.f5676z.isEmpty();
    }

    /* JADX INFO: renamed from: i */
    public boolean m5974i() {
        return this.f5670t;
    }

    /* JADX INFO: renamed from: j */
    public boolean m5975j() {
        return this.f5673w;
    }

    /* JADX INFO: renamed from: k */
    public boolean m5976k() {
        return this.f5646A.isEmpty();
    }

    /* JADX INFO: renamed from: m */
    public boolean m5977m() {
        return this.f5667q.m6021b();
    }

    /* JADX INFO: renamed from: p */
    public void m5978p() {
    }

    /* JADX INFO: renamed from: q */
    public void m5979q() {
    }

    /* JADX INFO: renamed from: r */
    public void m5980r() {
        Bitmap bitmap = this.f5652b;
        if (bitmap == null || bitmap.isRecycled()) {
            return;
        }
        this.f5652b.recycle();
    }

    /* JADX INFO: renamed from: s */
    public void m5981s() {
        m5963e(m5958d() - (m5958d() % 360.0f));
        this.f5656f.set(this.f5655e);
        this.f5667q.m6016a(this.f5656f, m5967f());
    }

    /* JADX INFO: renamed from: t */
    public void m5982t() {
        m5921b(this.f5674x);
    }

    /* JADX INFO: renamed from: u */
    public void m5983u() {
        this.f5650E.setScale(m5962e(), m5962e());
        Matrix matrix = this.f5650E;
        RectF rectF = this.f5655e;
        matrix.postTranslate(rectF.left, rectF.top);
        this.f5650E.mapRect(this.f5656f, this.f5658h);
        float fM5958d = m5958d() % 360.0f;
        if (Math.abs(fM5958d) >= 180.0f) {
            fM5958d = 360.0f - Math.abs(fM5958d);
        }
        m5957c(fM5958d);
        m5963e(this.f5659i);
        this.f5662l = true;
    }

    /* JADX INFO: renamed from: w */
    public void m5984w() {
        if (this.f5676z.isEmpty()) {
            return;
        }
        this.f5676z.remove(r0.size() - 1);
    }

    /* JADX INFO: renamed from: x */
    public void m5985x() {
        if (this.f5646A.isEmpty()) {
            return;
        }
        this.f5646A.remove(r0.size() - 1);
    }

    /* JADX INFO: renamed from: d */
    private void m5924d(float f, float f2) {
        this.f5655e.set(0.0f, 0.0f, this.f5652b.getWidth(), this.f5652b.getHeight());
        this.f5656f.set(this.f5655e);
        this.f5667q.m6025d(f, f2);
        if (this.f5656f.isEmpty()) {
            return;
        }
        m5929v();
        this.f5672v = true;
        m5928o();
    }

    /* JADX INFO: renamed from: g */
    private void m5925g() {
        if (this.f5649D == null) {
            Paint paint = new Paint(1);
            this.f5649D = paint;
            paint.setColor(-872415232);
            this.f5649D.setStyle(Paint.Style.FILL);
        }
    }

    /* JADX INFO: renamed from: n */
    private void m5927n() {
        this.f5672v = false;
        m5972h(this.f5671u.width(), this.f5671u.height());
        if (this.f5669s == EnumC2123b.CLIP) {
            this.f5667q.m6016a(this.f5656f, m5967f());
        }
    }

    /* JADX INFO: renamed from: c */
    public C2133a m5956c(float f, float f2) {
        return new C2133a(f, f2, m5962e(), m5958d());
    }

    /* JADX INFO: renamed from: f */
    public void m5970f(InterfaceC2135a interfaceC2135a) {
        if (this.f5674x != interfaceC2135a) {
            m5922c(interfaceC2135a);
        }
    }

    /* JADX INFO: renamed from: h */
    public void m5972h(float f, float f2) {
        if (f == 0.0f || f2 == 0.0f) {
            return;
        }
        this.f5671u.set(0.0f, 0.0f, f, f2);
        if (this.f5672v) {
            this.f5650E.setTranslate(this.f5671u.centerX() - this.f5656f.centerX(), this.f5671u.centerY() - this.f5656f.centerY());
            this.f5650E.mapRect(this.f5655e);
            this.f5650E.mapRect(this.f5656f);
        } else {
            m5924d(f, f2);
        }
        this.f5667q.m6025d(f, f2);
        this.f5673w = true;
        m5919a();
    }

    /* JADX INFO: renamed from: c */
    private void m5922c(InterfaceC2135a interfaceC2135a) {
        if (interfaceC2135a == null) {
            return;
        }
        m5921b(this.f5674x);
        if (interfaceC2135a.mo6044b()) {
            this.f5674x = interfaceC2135a;
            this.f5675y.remove(interfaceC2135a);
        } else {
            interfaceC2135a.mo6040a();
        }
    }

    /* JADX INFO: renamed from: f */
    public void m5969f(Canvas canvas) {
        if (this.f5675y.isEmpty()) {
            return;
        }
        canvas.save();
        for (InterfaceC2135a interfaceC2135a : this.f5675y) {
            if (!interfaceC2135a.mo6044b()) {
                float x = interfaceC2135a.getX() + interfaceC2135a.getPivotX();
                float y = interfaceC2135a.getY() + interfaceC2135a.getPivotY();
                canvas.save();
                this.f5650E.setTranslate(interfaceC2135a.getX(), interfaceC2135a.getY());
                this.f5650E.postScale(interfaceC2135a.getScale(), interfaceC2135a.getScale(), x, y);
                this.f5650E.postRotate(interfaceC2135a.getRotation(), x, y);
                canvas.concat(this.f5650E);
                interfaceC2135a.mo6048a(canvas);
                canvas.restore();
            }
        }
        canvas.restore();
    }

    /* JADX INFO: renamed from: e */
    public void m5966e(InterfaceC2135a interfaceC2135a) {
        if (this.f5674x == interfaceC2135a) {
            this.f5674x = null;
        } else {
            this.f5675y.remove(interfaceC2135a);
        }
    }

    /* JADX INFO: renamed from: l */
    private void m5926l() {
        Bitmap bitmap;
        if (this.f5653c == null && (bitmap = this.f5652b) != null && this.f5669s == EnumC2123b.MOSAIC) {
            int iRound = Math.round(bitmap.getWidth() / 64.0f);
            int iRound2 = Math.round(this.f5652b.getHeight() / 64.0f);
            int iMax = Math.max(iRound, 8);
            int iMax2 = Math.max(iRound2, 8);
            if (this.f5648C == null) {
                Paint paint = new Paint(1);
                this.f5648C = paint;
                paint.setFilterBitmap(false);
                this.f5648C.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
            }
            this.f5653c = Bitmap.createScaledBitmap(this.f5652b, iMax, iMax2, false);
        }
    }

    /* JADX INFO: renamed from: e */
    public void m5965e(Canvas canvas) {
        this.f5650E.setRotate(m5958d(), this.f5656f.centerX(), this.f5656f.centerY());
        this.f5650E.mapRect(this.f5657g, this.f5667q.m6024c() ? this.f5655e : this.f5656f);
        canvas.clipRect(this.f5657g);
    }

    /* JADX INFO: renamed from: g */
    public void m5971g(float f, float f2) {
        b bVar;
        EnumC2123b enumC2123b = this.f5669s;
        if ((enumC2123b == EnumC2123b.DOODLE || enumC2123b == EnumC2123b.MOSAIC) && (bVar = this.f5654d) != null) {
            bVar.mo5897a();
        }
        if (this.f5664n != null) {
            this.f5664n = null;
        }
    }

    /* JADX INFO: renamed from: b */
    public C2133a m5948b(float f, float f2) {
        C2133a c2133a = new C2133a(f, f2, m5962e(), m5967f());
        if (this.f5669s == EnumC2123b.CLIP) {
            RectF rectF = new RectF(this.f5667q.m6011a());
            rectF.offset(f, f2);
            if (this.f5667q.m6030f()) {
                RectF rectF2 = new RectF();
                this.f5650E.setRotate(m5967f(), this.f5656f.centerX(), this.f5656f.centerY());
                this.f5650E.mapRect(rectF2, this.f5656f);
                c2133a.m6035a(C2141b.m6061b(rectF, rectF2));
            } else {
                RectF rectF3 = new RectF();
                if (this.f5667q.m6027d()) {
                    this.f5650E.setRotate(m5967f() - m5958d(), this.f5656f.centerX(), this.f5656f.centerY());
                    this.f5650E.mapRect(rectF3, this.f5667q.m6019b(f, f2));
                    c2133a.m6035a(C2141b.m6062b(rectF, rectF3, this.f5656f.centerX(), this.f5656f.centerY()));
                } else {
                    this.f5650E.setRotate(m5967f(), this.f5656f.centerX(), this.f5656f.centerY());
                    this.f5650E.mapRect(rectF3, this.f5655e);
                    c2133a.m6035a(C2141b.m6056a(rectF, rectF3, this.f5656f.centerX(), this.f5656f.centerY()));
                }
            }
        } else {
            RectF rectF4 = new RectF();
            this.f5650E.setRotate(m5967f(), this.f5656f.centerX(), this.f5656f.centerY());
            this.f5650E.mapRect(rectF4, this.f5656f);
            RectF rectF5 = new RectF(this.f5671u);
            rectF5.offset(f, f2);
            c2133a.m6035a(C2141b.m6057a(rectF5, rectF4, this.f5662l));
            this.f5662l = false;
        }
        return c2133a;
    }

    /* JADX INFO: renamed from: e */
    public void m5964e(float f, float f2) {
        this.f5665o = true;
        m5977m();
        this.f5667q.m6026d(true);
    }

    /* JADX INFO: renamed from: c */
    public int m5954c(Canvas canvas) {
        int iSaveLayer = canvas.saveLayer(this.f5655e, null, 31);
        if (!m5976k()) {
            canvas.save();
            float fM5962e = m5962e();
            RectF rectF = this.f5655e;
            canvas.translate(rectF.left, rectF.top);
            canvas.scale(fM5962e, fM5962e);
            Iterator<C2124c> it = this.f5646A.iterator();
            while (it.hasNext()) {
                it.next().m5995b(canvas, this.f5647B);
            }
            canvas.restore();
        }
        return iSaveLayer;
    }

    /* JADX INFO: renamed from: e */
    public float m5962e() {
        return (this.f5655e.width() * 1.0f) / this.f5652b.getWidth();
    }

    /* JADX INFO: renamed from: d */
    public void m5960d(Canvas canvas) {
        if (this.f5669s == EnumC2123b.CLIP && this.f5665o) {
            this.f5666p.reset();
            Path path = this.f5666p;
            RectF rectF = this.f5655e;
            path.addRect(rectF.left - 2.0f, rectF.top - 2.0f, rectF.right + 2.0f, rectF.bottom + 2.0f, Path.Direction.CW);
            this.f5666p.addRect(this.f5656f, Path.Direction.CCW);
            canvas.drawPath(this.f5666p, this.f5649D);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5942a(EnumC2123b enumC2123b) {
        if (this.f5669s == enumC2123b) {
            return;
        }
        m5921b(this.f5674x);
        EnumC2123b enumC2123b2 = EnumC2123b.CLIP;
        if (enumC2123b == enumC2123b2) {
            m5923c(true);
        }
        this.f5669s = enumC2123b;
        if (enumC2123b == enumC2123b2) {
            m5925g();
            this.f5659i = m5958d();
            this.f5658h.set(this.f5656f);
            float fM5962e = 1.0f / m5962e();
            Matrix matrix = this.f5650E;
            RectF rectF = this.f5655e;
            matrix.setTranslate(-rectF.left, -rectF.top);
            this.f5650E.postScale(fM5962e, fM5962e);
            this.f5650E.mapRect(this.f5658h);
            this.f5667q.m6016a(this.f5656f, m5967f());
            return;
        }
        if (enumC2123b == EnumC2123b.MOSAIC) {
            m5926l();
        }
        this.f5667q.m6018a(false);
    }

    /* JADX INFO: renamed from: d */
    public void m5959d(float f) {
        m5949b(f, this.f5656f.centerX(), this.f5656f.centerY());
    }

    /* JADX INFO: renamed from: f */
    public void m5968f(float f, float f2) {
        b bVar;
        this.f5665o = false;
        m5921b(this.f5674x);
        EnumC2123b enumC2123b = this.f5669s;
        if (enumC2123b == EnumC2123b.CLIP) {
            this.f5664n = this.f5667q.m6012a(f, f2);
            this.f5667q.m6026d(false);
        } else if ((enumC2123b == EnumC2123b.DOODLE || enumC2123b == EnumC2123b.MOSAIC) && (bVar = this.f5654d) != null) {
            bVar.mo5901b();
        }
    }

    /* JADX INFO: renamed from: c */
    private void m5923c(boolean z) {
        if (z != this.f5670t) {
            m5920b(z ? -m5958d() : m5967f());
            this.f5670t = z;
        }
    }

    /* JADX INFO: renamed from: a */
    public C2133a m5930a(float f, float f2) {
        RectF rectFM6019b = this.f5667q.m6019b(f, f2);
        this.f5650E.setRotate(-m5958d(), this.f5656f.centerX(), this.f5656f.centerY());
        this.f5650E.mapRect(this.f5656f, rectFM6019b);
        return new C2133a(f + (this.f5656f.centerX() - rectFM6019b.centerX()), f2 + (this.f5656f.centerY() - rectFM6019b.centerY()), m5962e(), m5958d());
    }

    /* JADX INFO: renamed from: b */
    private void m5921b(InterfaceC2135a interfaceC2135a) {
        if (interfaceC2135a == null) {
            return;
        }
        if (!interfaceC2135a.mo6044b()) {
            if (!this.f5675y.contains(interfaceC2135a)) {
                this.f5675y.add(interfaceC2135a);
            }
            if (this.f5674x == interfaceC2135a) {
                this.f5674x = null;
                return;
            }
            return;
        }
        interfaceC2135a.dismiss();
    }

    /* JADX INFO: renamed from: a */
    public <S extends InterfaceC2135a> void m5944a(S s) {
        if (s != null) {
            m5922c(s);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5943a(C2124c c2124c, float f, float f2) {
        if (c2124c == null) {
            return;
        }
        float fM5962e = 1.0f / m5962e();
        this.f5650E.setTranslate(f, f2);
        this.f5650E.postRotate(-m5958d(), this.f5656f.centerX(), this.f5656f.centerY());
        Matrix matrix = this.f5650E;
        RectF rectF = this.f5655e;
        matrix.postTranslate(-rectF.left, -rectF.top);
        this.f5650E.postScale(fM5962e, fM5962e);
        c2124c.m5992a(this.f5650E);
        int i = a.f5677a[c2124c.m5994b().ordinal()];
        if (i == 1) {
            c2124c.m5989a(c2124c.m5997d() * fM5962e);
            this.f5676z.add(c2124c);
        } else {
            if (i != 2) {
                return;
            }
            c2124c.m5989a(c2124c.m5997d() * fM5962e);
            this.f5646A.add(c2124c);
        }
    }

    /* JADX INFO: renamed from: b */
    public void m5952b(c cVar) {
        List<c> list = this.f5651F;
        if (list != null) {
            list.remove(cVar);
        }
    }

    /* JADX INFO: renamed from: b */
    public void m5951b(Canvas canvas) {
        canvas.clipRect(this.f5667q.m6024c() ? this.f5655e : this.f5656f);
        canvas.drawBitmap(this.f5652b, (Rect) null, this.f5655e, (Paint) null);
    }

    /* JADX INFO: renamed from: b */
    public void m5949b(float f, float f2, float f3) {
        m5933a(f / m5962e(), f2, f3);
    }

    /* JADX INFO: renamed from: a */
    public void m5941a(c cVar) {
        if (this.f5651F == null) {
            this.f5651F = new ArrayList();
        }
        this.f5651F.add(cVar);
    }

    /* JADX INFO: renamed from: b */
    public void m5950b(int i) {
        this.f5667q.m6014a(i);
    }

    /* JADX INFO: renamed from: a */
    private void m5919a() {
        List<c> list = this.f5651F;
        if (list != null) {
            for (c cVar : list) {
                if (cVar != null) {
                    cVar.mo5986a();
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5939a(Canvas canvas, int i) {
        canvas.drawBitmap(this.f5653c, (Rect) null, this.f5655e, this.f5648C);
        canvas.restoreToCount(i);
    }

    /* JADX INFO: renamed from: a */
    public void m5937a(Canvas canvas) {
        if (m5973h()) {
            return;
        }
        canvas.save();
        float fM5962e = m5962e();
        RectF rectF = this.f5655e;
        canvas.translate(rectF.left, rectF.top);
        canvas.scale(fM5962e, fM5962e);
        Iterator<C2124c> it = this.f5676z.iterator();
        while (it.hasNext()) {
            it.next().m5991a(canvas, this.f5647B);
        }
        canvas.restore();
    }

    /* JADX INFO: renamed from: a */
    public void m5938a(Canvas canvas, float f, float f2) {
        if (this.f5669s == EnumC2123b.CLIP) {
            this.f5667q.m6015a(canvas);
        }
    }

    /* JADX INFO: renamed from: a */
    public C2133a m5931a(float f, float f2, float f3, float f4) {
        if (this.f5669s != EnumC2123b.CLIP) {
            return null;
        }
        this.f5667q.m6026d(false);
        InterfaceC2128a.a aVar = this.f5664n;
        if (aVar == null) {
            return null;
        }
        this.f5667q.m6017a(aVar, f3, f4);
        RectF rectF = new RectF();
        this.f5650E.setRotate(m5958d(), this.f5656f.centerX(), this.f5656f.centerY());
        this.f5650E.mapRect(rectF, this.f5655e);
        RectF rectFM6019b = this.f5667q.m6019b(f, f2);
        C2133a c2133a = new C2133a(f, f2, m5962e(), m5967f());
        c2133a.m6035a(C2141b.m6056a(rectFM6019b, rectF, this.f5656f.centerX(), this.f5656f.centerY()));
        return c2133a;
    }

    /* JADX INFO: renamed from: a */
    public void m5934a(int i) {
        this.f5661k = Math.round((this.f5660j + i) / 90.0f) * 90;
        if (this.f5667q.m6029e()) {
            this.f5656f.set(this.f5655e);
        }
        this.f5667q.m6016a(this.f5656f, m5967f());
    }

    /* JADX INFO: renamed from: a */
    public void m5933a(float f, float f2, float f3) {
        if (f == 1.0f) {
            return;
        }
        if (Math.max(this.f5656f.width(), this.f5656f.height()) >= 10000.0f || Math.min(this.f5656f.width(), this.f5656f.height()) <= 500.0f) {
            f += (1.0f - f) / 2.0f;
        }
        this.f5650E.setScale(f, f, f2, f3);
        this.f5650E.mapRect(this.f5655e);
        this.f5650E.mapRect(this.f5656f);
        this.f5655e.contains(this.f5656f);
        for (InterfaceC2135a interfaceC2135a : this.f5675y) {
            this.f5650E.mapRect(interfaceC2135a.getFrame());
            float x = interfaceC2135a.getX() + interfaceC2135a.getPivotX();
            float y = interfaceC2135a.getY() + interfaceC2135a.getPivotY();
            interfaceC2135a.mo6002a(f);
            interfaceC2135a.setX((interfaceC2135a.getX() + interfaceC2135a.getFrame().centerX()) - x);
            interfaceC2135a.setY((interfaceC2135a.getY() + interfaceC2135a.getFrame().centerY()) - y);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5932a(float f) {
        this.f5667q.m6013a(f);
    }

    /* JADX INFO: renamed from: a */
    public boolean m5946a(float f, float f2, boolean z) {
        this.f5668r = true;
        if (this.f5669s != EnumC2123b.CLIP) {
            if (this.f5670t && !this.f5663m) {
                m5923c(false);
            }
            return false;
        }
        boolean z2 = !this.f5663m;
        this.f5667q.m6020b(false);
        this.f5667q.m6018a(true);
        this.f5667q.m6023c(false);
        return z2;
    }

    /* JADX INFO: renamed from: a */
    public void m5945a(boolean z) {
        this.f5663m = true;
        Log.d("IMGImage", "Homing cancel");
    }

    /* JADX INFO: renamed from: a */
    public void m5935a(int i, int i2) {
        C2129b c2129b = this.f5667q;
        if (c2129b != null) {
            c2129b.m6028e(i, i2);
        }
    }
}
