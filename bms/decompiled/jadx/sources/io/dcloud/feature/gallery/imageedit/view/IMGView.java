package io.dcloud.feature.gallery.imageedit.view;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.CornerPathEffect;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Log;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import io.dcloud.feature.gallery.imageedit.p046c.C2122a;
import io.dcloud.feature.gallery.imageedit.p046c.C2124c;
import io.dcloud.feature.gallery.imageedit.p046c.C2125d;
import io.dcloud.feature.gallery.imageedit.p046c.EnumC2123b;
import io.dcloud.feature.gallery.imageedit.p046c.p047f.C2127a;
import io.dcloud.feature.gallery.imageedit.p046c.p050i.C2133a;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2135a;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e;
import io.dcloud.feature.gallery.imageedit.p046c.p052k.C2142c;

/* JADX INFO: loaded from: classes2.dex */
public class IMGView extends FrameLayout implements Runnable, ScaleGestureDetector.OnScaleGestureListener, ValueAnimator.AnimatorUpdateListener, InterfaceC2139e.a, Animator.AnimatorListener {

    /* JADX INFO: renamed from: a */
    private EnumC2123b f5769a;

    /* JADX INFO: renamed from: b */
    private C2122a f5770b;

    /* JADX INFO: renamed from: c */
    private GestureDetector f5771c;

    /* JADX INFO: renamed from: d */
    private ScaleGestureDetector f5772d;

    /* JADX INFO: renamed from: e */
    private C2127a f5773e;

    /* JADX INFO: renamed from: f */
    private C2145c f5774f;

    /* JADX INFO: renamed from: g */
    private int f5775g;

    /* JADX INFO: renamed from: h */
    private Paint f5776h;

    /* JADX INFO: renamed from: i */
    private Paint f5777i;

    /* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.view.IMGView$a */
    class C2143a implements C2122a.c {
        C2143a() {
        }

        @Override // io.dcloud.feature.gallery.imageedit.p046c.C2122a.c
        /* JADX INFO: renamed from: a */
        public void mo5986a() {
            IMGView.this.m6082e();
            IMGView.this.f5770b.m5952b(this);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.view.IMGView$b */
    private class C2144b extends GestureDetector.SimpleOnGestureListener {
        private C2144b() {
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onDown(MotionEvent motionEvent) {
            return true;
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
            return super.onFling(motionEvent, motionEvent2, f, f2);
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
            return IMGView.this.m6076a(f, f2);
        }

        /* synthetic */ C2144b(IMGView iMGView, C2143a c2143a) {
            this();
        }
    }

    public IMGView(Context context) {
        this(context, null, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: e */
    public void m6082e() {
        invalidate();
        m6086j();
        m6074a(this.f5770b.m5956c(getScrollX(), getScrollY()), this.f5770b.m5948b(getScrollX(), getScrollY()));
    }

    /* JADX INFO: renamed from: f */
    private boolean m6085f(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            return m6080b(motionEvent);
        }
        if (actionMasked != 1) {
            if (actionMasked == 2) {
                return m6081c(motionEvent);
            }
            if (actionMasked != 3) {
                return false;
            }
        }
        return this.f5774f.m6103b(motionEvent.getPointerId(0)) && m6084f();
    }

    /* JADX INFO: renamed from: c */
    public void m6093c() {
        if (m6094d()) {
            return;
        }
        this.f5770b.m5934a(-90);
        m6082e();
    }

    /* JADX INFO: renamed from: g */
    boolean m6096g() {
        Log.d("IMGView", "onSteady: isHoming=" + m6094d());
        if (m6094d()) {
            return false;
        }
        this.f5770b.m5964e(getScrollX(), getScrollY());
        m6082e();
        return true;
    }

    public EnumC2123b getMode() {
        return this.f5770b.m5955c();
    }

    /* JADX INFO: renamed from: h */
    public void m6097h() {
        this.f5770b.m5981s();
        m6082e();
    }

    /* JADX INFO: renamed from: i */
    public Bitmap m6098i() {
        this.f5770b.m5982t();
        float fM5962e = 1.0f / this.f5770b.m5962e();
        RectF rectF = new RectF(this.f5770b.m5947b());
        Matrix matrix = new Matrix();
        matrix.setRotate(this.f5770b.m5958d(), rectF.centerX(), rectF.centerY());
        matrix.mapRect(rectF);
        matrix.setScale(fM5962e, fM5962e, rectF.left, rectF.top);
        matrix.mapRect(rectF);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(Math.round(rectF.width()), Math.round(rectF.height()), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.translate(-rectF.left, -rectF.top);
        canvas.scale(fM5962e, fM5962e, rectF.left, rectF.top);
        m6072a(canvas);
        return bitmapCreateBitmap;
    }

    /* JADX INFO: renamed from: k */
    public void m6099k() {
        this.f5770b.m5984w();
        invalidate();
    }

    /* JADX INFO: renamed from: l */
    public void m6100l() {
        this.f5770b.m5985x();
        invalidate();
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationCancel(Animator animator) {
        Log.d("IMGView", "onAnimationCancel");
        this.f5770b.m5945a(this.f5773e.m6004a());
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
        Log.d("IMGView", "onAnimationEnd");
        if (this.f5770b.m5946a(getScrollX(), getScrollY(), this.f5773e.m6004a())) {
            m6073a(this.f5770b.m5930a(getScrollX(), getScrollY()));
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
        Log.d("IMGView", "onAnimationStart");
        this.f5770b.m5953b(this.f5773e.m6004a());
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public void onAnimationUpdate(ValueAnimator valueAnimator) {
        this.f5770b.m5932a(valueAnimator.getAnimatedFraction());
        m6073a((C2133a) valueAnimator.getAnimatedValue());
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        removeCallbacks(this);
        this.f5770b.m5980r();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        m6072a(canvas);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return motionEvent.getActionMasked() == 0 ? m6090a(motionEvent) || super.onInterceptTouchEvent(motionEvent) : super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        if (z) {
            this.f5770b.m5972h(i3 - i, i4 - i2);
        }
    }

    @Override // android.view.ScaleGestureDetector.OnScaleGestureListener
    public void onScaleEnd(ScaleGestureDetector scaleGestureDetector) {
        this.f5770b.m5979q();
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            removeCallbacks(this);
        } else if (actionMasked == 1 || actionMasked == 3) {
            postDelayed(this, 1200L);
        }
        return m6095d(motionEvent);
    }

    @Override // java.lang.Runnable
    public void run() {
        if (m6096g()) {
            return;
        }
        postDelayed(this, 500L);
    }

    public void setDoodleTouchListener(C2122a.b bVar) {
        this.f5770b.m5940a(bVar);
    }

    public void setImageBitmap(Bitmap bitmap) {
        this.f5770b.m5936a(bitmap);
        invalidate();
    }

    public void setMode(EnumC2123b enumC2123b) {
        this.f5769a = this.f5770b.m5955c();
        this.f5770b.m5942a(enumC2123b);
        this.f5774f.m5993a(enumC2123b);
        if (this.f5770b.m5975j()) {
            m6082e();
        } else {
            this.f5770b.m5941a(new C2143a());
        }
    }

    public void setPenColor(int i) {
        this.f5774f.m5990a(i);
    }

    public IMGView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    /* JADX INFO: renamed from: j */
    private void m6086j() {
        C2127a c2127a = this.f5773e;
        if (c2127a != null) {
            c2127a.cancel();
        }
    }

    /* JADX INFO: renamed from: b */
    public void m6091b() {
        this.f5770b.m5930a(getScrollX(), getScrollY());
        setMode(this.f5769a);
        m6082e();
    }

    /* JADX INFO: renamed from: d */
    boolean m6094d() {
        C2127a c2127a = this.f5773e;
        return c2127a != null && c2127a.isRunning();
    }

    @Override // android.view.ScaleGestureDetector.OnScaleGestureListener
    public boolean onScale(ScaleGestureDetector scaleGestureDetector) {
        if (this.f5775g <= 1) {
            return false;
        }
        this.f5770b.m5933a(scaleGestureDetector.getScaleFactor(), getScrollX() + scaleGestureDetector.getFocusX(), getScrollY() + scaleGestureDetector.getFocusY());
        invalidate();
        return true;
    }

    @Override // android.view.ScaleGestureDetector.OnScaleGestureListener
    public boolean onScaleBegin(ScaleGestureDetector scaleGestureDetector) {
        if (this.f5775g <= 1) {
            return false;
        }
        this.f5770b.m5978p();
        return true;
    }

    /* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.view.IMGView$c */
    private static class C2145c extends C2124c {

        /* JADX INFO: renamed from: e */
        private int f5780e;

        private C2145c() {
            this.f5780e = Integer.MIN_VALUE;
        }

        /* JADX INFO: renamed from: a */
        void m6101a(float f, float f2) {
            this.f5683a.lineTo(f, f2);
        }

        /* JADX INFO: renamed from: b */
        void m6102b(float f, float f2) {
            this.f5683a.reset();
            this.f5683a.moveTo(f, f2);
            this.f5780e = Integer.MIN_VALUE;
        }

        /* JADX INFO: renamed from: b */
        boolean m6103b(int i) {
            return this.f5780e == i;
        }

        /* JADX INFO: renamed from: c */
        void m6104c(int i) {
            this.f5780e = i;
        }

        /* JADX INFO: renamed from: e */
        boolean m6105e() {
            return this.f5683a.isEmpty();
        }

        /* JADX INFO: renamed from: f */
        void m6106f() {
            this.f5683a.reset();
            this.f5780e = Integer.MIN_VALUE;
        }

        /* JADX INFO: renamed from: g */
        C2124c m6107g() {
            if (m5994b() == EnumC2123b.DOODLE) {
                m5989a(14.0f);
            } else {
                m5989a(72.0f);
            }
            return new C2124c(new Path(this.f5683a), m5994b(), m5988a(), m5997d());
        }

        /* synthetic */ C2145c(C2143a c2143a) {
            this();
        }
    }

    public IMGView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f5769a = EnumC2123b.NONE;
        this.f5770b = new C2122a();
        this.f5774f = new C2145c(null);
        this.f5775g = 0;
        this.f5776h = new Paint(1);
        this.f5777i = new Paint(1);
        this.f5776h.setStyle(Paint.Style.STROKE);
        this.f5776h.setStrokeWidth(14.0f);
        this.f5776h.setColor(-65536);
        this.f5776h.setPathEffect(new CornerPathEffect(14.0f));
        this.f5776h.setStrokeCap(Paint.Cap.ROUND);
        this.f5776h.setStrokeJoin(Paint.Join.ROUND);
        this.f5777i.setStyle(Paint.Style.STROKE);
        this.f5777i.setStrokeWidth(72.0f);
        this.f5777i.setColor(-16777216);
        this.f5777i.setPathEffect(new CornerPathEffect(72.0f));
        this.f5777i.setStrokeCap(Paint.Cap.ROUND);
        this.f5777i.setStrokeJoin(Paint.Join.ROUND);
        m6071a(context);
        this.f5770b.m5950b(C2142c.m6063a(getContext()));
    }

    /* JADX INFO: renamed from: a */
    private void m6071a(Context context) {
        this.f5774f.m5993a(this.f5770b.m5955c());
        GestureDetector gestureDetector = new GestureDetector(context, new C2144b(this, null));
        this.f5771c = gestureDetector;
        gestureDetector.setIsLongpressEnabled(false);
        this.f5772d = new ScaleGestureDetector(context, this);
    }

    /* JADX INFO: renamed from: d */
    boolean m6095d(MotionEvent motionEvent) {
        boolean zM6083e;
        if (m6094d()) {
            return false;
        }
        this.f5775g = motionEvent.getPointerCount();
        boolean zOnTouchEvent = this.f5772d.onTouchEvent(motionEvent);
        EnumC2123b enumC2123bM5955c = this.f5770b.m5955c();
        if (enumC2123bM5955c == EnumC2123b.NONE || enumC2123bM5955c == EnumC2123b.CLIP) {
            zM6083e = m6083e(motionEvent);
        } else if (this.f5775g > 1) {
            m6084f();
            zM6083e = m6083e(motionEvent);
        } else {
            zM6083e = m6085f(motionEvent);
        }
        boolean z = zOnTouchEvent | zM6083e;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f5770b.m5968f(motionEvent.getX(), motionEvent.getY());
            if (this.f5770b.m5955c() == EnumC2123b.CLIP) {
                invalidate();
            }
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.f5770b.m5971g(getScrollX(), getScrollY());
            m6082e();
        }
        return z;
    }

    /* JADX INFO: renamed from: c */
    private boolean m6081c(MotionEvent motionEvent) {
        if (!this.f5774f.m6103b(motionEvent.getPointerId(0))) {
            return false;
        }
        this.f5774f.m6101a(motionEvent.getX(), motionEvent.getY());
        invalidate();
        return true;
    }

    /* JADX INFO: renamed from: e */
    private boolean m6083e(MotionEvent motionEvent) {
        return this.f5771c.onTouchEvent(motionEvent);
    }

    /* JADX INFO: renamed from: b */
    public void m6092b(int i, int i2) {
        C2122a c2122a = this.f5770b;
        if (c2122a != null) {
            c2122a.m5935a(i, i2);
        }
    }

    /* JADX INFO: renamed from: b */
    private boolean m6080b(MotionEvent motionEvent) {
        this.f5774f.m6102b(motionEvent.getX(), motionEvent.getY());
        this.f5774f.m6104c(motionEvent.getPointerId(0));
        return true;
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e.a
    /* JADX INFO: renamed from: c */
    public <V extends View & InterfaceC2135a> void mo6045c(V v) {
        this.f5770b.m5970f(v);
        invalidate();
    }

    /* JADX INFO: renamed from: a */
    private void m6074a(C2133a c2133a, C2133a c2133a2) {
        if (this.f5773e == null) {
            C2127a c2127a = new C2127a();
            this.f5773e = c2127a;
            c2127a.addUpdateListener(this);
            this.f5773e.addListener(this);
        }
        this.f5773e.m6003a(c2133a, c2133a2);
        this.f5773e.start();
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e.a
    /* JADX INFO: renamed from: b */
    public <V extends View & InterfaceC2135a> void mo6042b(V v) {
        this.f5770b.m5961d(v);
        invalidate();
    }

    /* JADX INFO: renamed from: f */
    private boolean m6084f() {
        if (this.f5774f.m6105e()) {
            return false;
        }
        this.f5770b.m5943a(this.f5774f.m6107g(), getScrollX(), getScrollY());
        this.f5774f.m6106f();
        invalidate();
        return true;
    }

    /* JADX INFO: renamed from: a */
    public void m6087a() {
        this.f5770b.m5983u();
        setMode(this.f5769a);
    }

    /* JADX INFO: renamed from: a */
    private void m6072a(Canvas canvas) {
        canvas.save();
        RectF rectFM5947b = this.f5770b.m5947b();
        canvas.rotate(this.f5770b.m5958d(), rectFM5947b.centerX(), rectFM5947b.centerY());
        this.f5770b.m5951b(canvas);
        if (!this.f5770b.m5976k() || (this.f5770b.m5955c() == EnumC2123b.MOSAIC && !this.f5774f.m6105e())) {
            int iM5954c = this.f5770b.m5954c(canvas);
            if (this.f5770b.m5955c() == EnumC2123b.MOSAIC && !this.f5774f.m6105e()) {
                this.f5776h.setStrokeWidth(72.0f);
                canvas.save();
                RectF rectFM5947b2 = this.f5770b.m5947b();
                canvas.rotate(-this.f5770b.m5958d(), rectFM5947b2.centerX(), rectFM5947b2.centerY());
                canvas.translate(getScrollX(), getScrollY());
                canvas.drawPath(this.f5774f.m5996c(), this.f5776h);
                canvas.restore();
            }
            this.f5770b.m5939a(canvas, iM5954c);
        }
        this.f5770b.m5937a(canvas);
        if (this.f5770b.m5955c() == EnumC2123b.DOODLE && !this.f5774f.m6105e()) {
            this.f5776h.setColor(this.f5774f.m5988a());
            this.f5776h.setStrokeWidth(14.0f);
            canvas.save();
            RectF rectFM5947b3 = this.f5770b.m5947b();
            canvas.rotate(-this.f5770b.m5958d(), rectFM5947b3.centerX(), rectFM5947b3.centerY());
            canvas.translate(getScrollX(), getScrollY());
            canvas.drawPath(this.f5774f.m5996c(), this.f5776h);
            canvas.restore();
        }
        if (this.f5770b.m5974i()) {
            this.f5770b.m5969f(canvas);
        }
        this.f5770b.m5960d(canvas);
        canvas.restore();
        if (!this.f5770b.m5974i()) {
            this.f5770b.m5965e(canvas);
            this.f5770b.m5969f(canvas);
        }
        if (this.f5770b.m5955c() == EnumC2123b.CLIP) {
            canvas.save();
            canvas.translate(getScrollX(), getScrollY());
            this.f5770b.m5938a(canvas, getScrollX(), getScrollY());
            canvas.restore();
        }
    }

    /* JADX INFO: renamed from: a */
    public <V extends View & InterfaceC2135a> void m6088a(V v, FrameLayout.LayoutParams layoutParams) {
        if (v != null) {
            addView(v, layoutParams);
            ((InterfaceC2139e) v).mo6039a(this);
            this.f5770b.m5944a(v);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6089a(C2125d c2125d) {
        IMGStickerTextView iMGStickerTextView = new IMGStickerTextView(getContext());
        iMGStickerTextView.setText(c2125d);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
        layoutParams.gravity = 17;
        iMGStickerTextView.setX(getScrollX());
        iMGStickerTextView.setY(getScrollY());
        m6088a(iMGStickerTextView, layoutParams);
    }

    /* JADX INFO: renamed from: a */
    boolean m6090a(MotionEvent motionEvent) {
        if (!m6094d()) {
            return this.f5770b.m5955c() == EnumC2123b.CLIP;
        }
        m6086j();
        return true;
    }

    /* JADX INFO: renamed from: a */
    private void m6073a(C2133a c2133a) {
        this.f5770b.m5959d(c2133a.f5729c);
        this.f5770b.m5957c(c2133a.f5730d);
        if (m6077a(Math.round(c2133a.f5727a), Math.round(c2133a.f5728b))) {
            return;
        }
        invalidate();
    }

    /* JADX INFO: renamed from: a */
    private boolean m6077a(int i, int i2) {
        if (getScrollX() == i && getScrollY() == i2) {
            return false;
        }
        scrollTo(i, i2);
        return true;
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e.a
    /* JADX INFO: renamed from: a */
    public <V extends View & InterfaceC2135a> boolean mo6041a(V v) {
        C2122a c2122a = this.f5770b;
        if (c2122a != null) {
            c2122a.m5966e(v);
        }
        ((InterfaceC2139e) v).mo6043b(this);
        ViewParent parent = v.getParent();
        if (parent == null) {
            return true;
        }
        ((ViewGroup) parent).removeView(v);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public boolean m6076a(float f, float f2) {
        C2133a c2133aM5931a = this.f5770b.m5931a(getScrollX(), getScrollY(), -f, -f2);
        if (c2133aM5931a != null) {
            m6073a(c2133aM5931a);
            return true;
        }
        return m6077a(getScrollX() + Math.round(f), getScrollY() + Math.round(f2));
    }
}
