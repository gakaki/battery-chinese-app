package io.dcloud.feature.gallery.imageedit.view;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.ImageView;
import io.dcloud.base.C1853R;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.C2137c;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.C2138d;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2135a;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e;
import io.dcloud.feature.gallery.imageedit.p046c.p051j.ViewOnTouchListenerC2136b;

/* JADX INFO: loaded from: classes2.dex */
public abstract class IMGStickerView extends ViewGroup implements InterfaceC2135a, View.OnClickListener {

    /* JADX INFO: renamed from: a */
    private View f5757a;

    /* JADX INFO: renamed from: b */
    private float f5758b;

    /* JADX INFO: renamed from: c */
    private int f5759c;

    /* JADX INFO: renamed from: d */
    private C2138d f5760d;

    /* JADX INFO: renamed from: e */
    private C2137c<IMGStickerView> f5761e;

    /* JADX INFO: renamed from: f */
    private ImageView f5762f;

    /* JADX INFO: renamed from: g */
    private ImageView f5763g;

    /* JADX INFO: renamed from: h */
    private float f5764h;

    /* JADX INFO: renamed from: i */
    private Paint f5765i;

    /* JADX INFO: renamed from: j */
    private Matrix f5766j;

    /* JADX INFO: renamed from: k */
    private RectF f5767k;

    /* JADX INFO: renamed from: l */
    private Rect f5768l;

    public IMGStickerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    private ViewGroup.LayoutParams getAnchorLayoutParams() {
        return new ViewGroup.LayoutParams(48, 48);
    }

    private ViewGroup.LayoutParams getContentLayoutParams() {
        return new ViewGroup.LayoutParams(-2, -2);
    }

    /* JADX INFO: renamed from: a */
    public abstract View mo6067a(Context context);

    @Override // io.dcloud.feature.gallery.imageedit.p046c.InterfaceC2126e
    /* JADX INFO: renamed from: a */
    public void mo6002a(float f) {
        setScale(getScale() * f);
    }

    /* JADX INFO: renamed from: b */
    public void mo6068b(Context context) {
        setBackgroundColor(0);
        View viewMo6067a = mo6067a(context);
        this.f5757a = viewMo6067a;
        addView(viewMo6067a, getContentLayoutParams());
        ImageView imageView = new ImageView(context);
        this.f5762f = imageView;
        imageView.setScaleType(ImageView.ScaleType.FIT_XY);
        this.f5762f.setImageResource(C1853R.mipmap.image_ic_delete);
        addView(this.f5762f, getAnchorLayoutParams());
        this.f5762f.setOnClickListener(this);
        ImageView imageView2 = new ImageView(context);
        this.f5763g = imageView2;
        imageView2.setScaleType(ImageView.ScaleType.FIT_XY);
        this.f5763g.setImageResource(C1853R.mipmap.image_ic_adjust);
        addView(this.f5763g, getAnchorLayoutParams());
        new ViewOnTouchListenerC2136b(this, this.f5763g);
        this.f5761e = new C2137c<>(this);
        this.f5760d = new C2138d(this);
    }

    /* JADX INFO: renamed from: c */
    public void mo6069c() {
    }

    /* JADX INFO: renamed from: d */
    public void m6070d() {
        this.f5761e.m6046c();
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    public boolean dismiss() {
        return this.f5761e.dismiss();
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        if (mo6044b()) {
            canvas.drawRect(24.0f, 24.0f, getWidth() - 24, getHeight() - 24, this.f5765i);
        }
        super.draw(canvas);
    }

    @Override // android.view.ViewGroup
    protected boolean drawChild(Canvas canvas, View view, long j) {
        return mo6044b() && super.drawChild(canvas, view, j);
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    public RectF getFrame() {
        return this.f5761e.getFrame();
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.InterfaceC2126e
    public float getScale() {
        return this.f5758b;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (mo6044b() || motionEvent.getAction() != 0) {
            return mo6044b() && super.onInterceptTouchEvent(motionEvent);
        }
        this.f5759c = 0;
        mo6040a();
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        this.f5767k.set(i, i2, i3, i4);
        if (getChildCount() == 0) {
            return;
        }
        ImageView imageView = this.f5762f;
        imageView.layout(0, 0, imageView.getMeasuredWidth(), this.f5762f.getMeasuredHeight());
        ImageView imageView2 = this.f5763g;
        int i5 = i3 - i;
        int i6 = i4 - i2;
        imageView2.layout(i5 - imageView2.getMeasuredWidth(), i6 - this.f5763g.getMeasuredHeight(), i5, i6);
        int i7 = i5 >> 1;
        int i8 = i6 >> 1;
        int measuredWidth = this.f5757a.getMeasuredWidth() >> 1;
        int measuredHeight = this.f5757a.getMeasuredHeight() >> 1;
        this.f5757a.layout(i7 - measuredWidth, i8 - measuredHeight, i7 + measuredWidth, i8 + measuredHeight);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int childCount = getChildCount();
        int iRound = 0;
        int iCombineMeasuredStates = 0;
        int iRound2 = 0;
        for (int i3 = 0; i3 < childCount; i3++) {
            View childAt = getChildAt(i3);
            if (childAt.getVisibility() != 8) {
                childAt.measure(i, i2);
                iRound2 = Math.round(Math.max(iRound2, childAt.getMeasuredWidth() * childAt.getScaleX()));
                iRound = Math.round(Math.max(iRound, childAt.getMeasuredHeight() * childAt.getScaleY()));
                iCombineMeasuredStates = ViewGroup.combineMeasuredStates(iCombineMeasuredStates, childAt.getMeasuredState());
            }
        }
        setMeasuredDimension(ViewGroup.resolveSizeAndState(Math.max(iRound2, getSuggestedMinimumWidth()), i, iCombineMeasuredStates), ViewGroup.resolveSizeAndState(Math.max(iRound, getSuggestedMinimumHeight()), i2, iCombineMeasuredStates << 16));
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean zM6047a = this.f5760d.m6047a(this, motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f5759c++;
        } else if (actionMasked == 1 && this.f5759c > 1 && motionEvent.getEventTime() - motionEvent.getDownTime() < ViewConfiguration.getTapTimeout()) {
            mo6069c();
            return true;
        }
        return super.onTouchEvent(motionEvent) | zM6047a;
    }

    public IMGStickerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f5758b = 1.0f;
        this.f5759c = 0;
        this.f5764h = 4.0f;
        this.f5766j = new Matrix();
        this.f5767k = new RectF();
        this.f5768l = new Rect();
        Paint paint = new Paint(1);
        this.f5765i = paint;
        paint.setColor(-1);
        this.f5765i.setStyle(Paint.Style.STROKE);
        this.f5765i.setStrokeWidth(3.0f);
        mo6068b(context);
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    /* JADX INFO: renamed from: a */
    public boolean mo6040a() {
        return this.f5761e.mo6040a();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.f5762f) {
            m6070d();
        }
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    /* JADX INFO: renamed from: a */
    public void mo6048a(Canvas canvas) {
        canvas.translate(this.f5757a.getX(), this.f5757a.getY());
        this.f5757a.draw(canvas);
    }

    public void setScale(float f) {
        this.f5758b = f;
        this.f5757a.setScaleX(f);
        this.f5757a.setScaleY(this.f5758b);
        float left = (getLeft() + getRight()) >> 1;
        float top = (getTop() + getBottom()) >> 1;
        this.f5767k.set(left, top, left, top);
        this.f5767k.inset(-(this.f5757a.getMeasuredWidth() >> 1), -(this.f5757a.getMeasuredHeight() >> 1));
        Matrix matrix = this.f5766j;
        float f2 = this.f5758b;
        matrix.setScale(f2, f2, this.f5767k.centerX(), this.f5767k.centerY());
        this.f5766j.mapRect(this.f5767k);
        this.f5767k.round(this.f5768l);
        Rect rect = this.f5768l;
        layout(rect.left, rect.top, rect.right, rect.bottom);
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    /* JADX INFO: renamed from: a */
    public void mo6039a(InterfaceC2139e.a aVar) {
        this.f5761e.mo6039a(aVar);
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    /* JADX INFO: renamed from: b */
    public boolean mo6044b() {
        return this.f5761e.mo6044b();
    }

    @Override // io.dcloud.feature.gallery.imageedit.p046c.p051j.InterfaceC2139e
    /* JADX INFO: renamed from: b */
    public void mo6043b(InterfaceC2139e.a aVar) {
        this.f5761e.mo6043b(aVar);
    }
}
