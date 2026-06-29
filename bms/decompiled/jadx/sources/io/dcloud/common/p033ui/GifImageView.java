package io.dcloud.common.p033ui;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Movie;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.View;
import io.dcloud.PdrR;
import io.dcloud.common.DHInterface.IReflectAble;
import java.math.BigDecimal;

/* JADX INFO: loaded from: classes2.dex */
public class GifImageView extends View implements IReflectAble {

    /* JADX INFO: renamed from: a */
    private float f5168a;

    /* JADX INFO: renamed from: b */
    private float f5169b;

    /* JADX INFO: renamed from: c */
    private float f5170c;

    /* JADX INFO: renamed from: d */
    private Movie f5171d;

    /* JADX INFO: renamed from: e */
    private long f5172e;

    /* JADX INFO: renamed from: f */
    private long f5173f;

    /* JADX INFO: renamed from: g */
    private long f5174g;

    /* JADX INFO: renamed from: h */
    float f5175h;

    /* JADX INFO: renamed from: i */
    private int f5176i;

    /* JADX INFO: renamed from: j */
    private volatile boolean f5177j;

    /* JADX INFO: renamed from: k */
    private volatile boolean f5178k;

    /* JADX INFO: renamed from: l */
    private volatile boolean f5179l;

    /* JADX INFO: renamed from: m */
    private boolean f5180m;

    /* JADX INFO: renamed from: n */
    private InterfaceC1986a f5181n;

    /* JADX INFO: renamed from: o */
    private int f5182o;

    /* JADX INFO: renamed from: p */
    private int f5183p;

    /* JADX INFO: renamed from: q */
    private int f5184q;

    /* JADX INFO: renamed from: r */
    private float f5185r;

    /* JADX INFO: renamed from: s */
    private float f5186s;

    /* JADX INFO: renamed from: io.dcloud.common.ui.GifImageView$a */
    public interface InterfaceC1986a {
        /* JADX INFO: renamed from: a */
        void mo5549a();

        /* JADX INFO: renamed from: a */
        void mo5550a(float f);

        /* JADX INFO: renamed from: a */
        void mo5551a(boolean z);

        /* JADX INFO: renamed from: b */
        void mo5552b();

        /* JADX INFO: renamed from: c */
        void mo5553c();
    }

    public GifImageView(Context context) {
        this(context, null);
    }

    /* JADX INFO: renamed from: a */
    private void m5545a(Context context, AttributeSet attributeSet, int i) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, PdrR.STYLE_GIFVIEW, i, 0);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(PdrR.STYLE_GIFVIEW_gifSrc, 0);
        boolean z = typedArrayObtainStyledAttributes.getBoolean(PdrR.STYLE_GIFVIEW_authPlay, true);
        this.f5176i = typedArrayObtainStyledAttributes.getInt(PdrR.STYLE_GIFVIEW_playCount, -1);
        if (resourceId > 0) {
            setGifResource(resourceId, (InterfaceC1986a) null);
            if (z) {
                play(this.f5176i);
            }
        }
        typedArrayObtainStyledAttributes.recycle();
        setLayerType(1, null);
    }

    public boolean isPaused() {
        return this.f5178k;
    }

    public boolean isPlaying() {
        return !this.f5178k && this.f5179l;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.f5171d != null) {
            if (this.f5178k || !this.f5179l) {
                m5546a(canvas);
                return;
            }
            if (this.f5177j) {
                this.f5171d.setTime(this.f5182o - getCurrentFrameTime());
            } else {
                this.f5171d.setTime(getCurrentFrameTime());
            }
            m5546a(canvas);
            m5547b();
        }
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        this.f5185r = (getWidth() - this.f5183p) / 2.0f;
        this.f5186s = (getHeight() - this.f5184q) / 2.0f;
        this.f5180m = getVisibility() == 0;
    }

    @Override // android.view.View
    public void onScreenStateChanged(int i) {
        super.onScreenStateChanged(i);
        this.f5180m = i == 1;
        m5547b();
    }

    @Override // android.view.View
    protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
        this.f5180m = i == 0;
        m5547b();
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        this.f5180m = i == 0;
        m5547b();
    }

    public void setOnPlayListener(InterfaceC1986a interfaceC1986a) {
        this.f5181n = interfaceC1986a;
    }

    public GifImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, -1);
    }

    /* JADX INFO: renamed from: b */
    private void m5547b() {
        if (this.f5180m) {
            postInvalidateOnAnimation();
        }
    }

    /* JADX INFO: renamed from: c */
    private void m5548c() {
        this.f5177j = false;
        this.f5172e = SystemClock.uptimeMillis();
        this.f5178k = false;
        this.f5179l = true;
        this.f5173f = 0L;
        this.f5174g = 0L;
    }

    public int getDuration() {
        Movie movie = this.f5171d;
        if (movie != null) {
            return movie.duration();
        }
        return 0;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        Movie movie = this.f5171d;
        if (movie == null) {
            setMeasuredDimension(getSuggestedMinimumWidth(), getSuggestedMinimumHeight());
            return;
        }
        int iWidth = movie.width();
        int iHeight = this.f5171d.height();
        int size = View.MeasureSpec.getSize(i);
        float f = 1.0f / (iWidth / size);
        this.f5170c = f;
        this.f5183p = size;
        int i3 = (int) (iHeight * f);
        this.f5184q = i3;
        setMeasuredDimension(size, i3);
    }

    public void play(int i) {
        this.f5176i = i;
        m5548c();
        InterfaceC1986a interfaceC1986a = this.f5181n;
        if (interfaceC1986a != null) {
            interfaceC1986a.mo5549a();
        }
        invalidate();
    }

    public void playOver() {
        if (this.f5171d != null) {
            play(-1);
        }
    }

    public void playReverse() {
        if (this.f5171d != null) {
            m5548c();
            this.f5177j = true;
            InterfaceC1986a interfaceC1986a = this.f5181n;
            if (interfaceC1986a != null) {
                interfaceC1986a.mo5549a();
            }
            invalidate();
        }
    }

    public GifImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f5168a = 1.0f;
        this.f5169b = 1.0f;
        this.f5170c = 1.0f;
        this.f5176i = -1;
        this.f5177j = false;
        this.f5180m = true;
        m5545a(context, attributeSet, i);
    }

    private int getCurrentFrameTime() {
        if (this.f5182o == 0) {
            return 0;
        }
        long jUptimeMillis = SystemClock.uptimeMillis() - this.f5174g;
        int i = (int) ((jUptimeMillis - this.f5172e) / ((long) this.f5182o));
        int i2 = this.f5176i;
        if (i2 != -1 && i >= i2) {
            this.f5179l = false;
            InterfaceC1986a interfaceC1986a = this.f5181n;
            if (interfaceC1986a != null) {
                interfaceC1986a.mo5553c();
            }
        }
        long j = jUptimeMillis - this.f5172e;
        int i3 = this.f5182o;
        float f = j % ((long) i3);
        this.f5175h = f / i3;
        if (this.f5181n != null && this.f5179l) {
            double dDoubleValue = new BigDecimal(this.f5175h).setScale(2, 4).doubleValue();
            if (dDoubleValue == 0.99d) {
                dDoubleValue = 1.0d;
            }
            this.f5181n.mo5550a((float) dDoubleValue);
        }
        return (int) f;
    }

    public void pause() {
        if (this.f5171d == null || this.f5178k || !this.f5179l) {
            InterfaceC1986a interfaceC1986a = this.f5181n;
            if (interfaceC1986a != null) {
                interfaceC1986a.mo5551a(false);
                return;
            }
            return;
        }
        this.f5178k = true;
        invalidate();
        this.f5173f = SystemClock.uptimeMillis();
        InterfaceC1986a interfaceC1986a2 = this.f5181n;
        if (interfaceC1986a2 != null) {
            interfaceC1986a2.mo5551a(true);
        }
    }

    public void setGifResource(int i, InterfaceC1986a interfaceC1986a) {
        if (interfaceC1986a != null) {
            this.f5181n = interfaceC1986a;
        }
        m5548c();
        Movie movieDecodeStream = Movie.decodeStream(getResources().openRawResource(i));
        this.f5171d = movieDecodeStream;
        this.f5182o = movieDecodeStream.duration() == 0 ? 1000 : this.f5171d.duration();
        requestLayout();
    }

    public void setPercent(float f) {
        int i;
        Movie movie = this.f5171d;
        if (movie == null || (i = this.f5182o) <= 0) {
            return;
        }
        this.f5175h = f;
        movie.setTime((int) (i * f));
        m5547b();
        InterfaceC1986a interfaceC1986a = this.f5181n;
        if (interfaceC1986a != null) {
            interfaceC1986a.mo5550a(f);
        }
    }

    public void setGifResource(int i) {
        setGifResource(i, (InterfaceC1986a) null);
    }

    public void setGifResource(String str, InterfaceC1986a interfaceC1986a) {
        this.f5171d = Movie.decodeFile(str);
        this.f5181n = interfaceC1986a;
        m5548c();
        this.f5182o = this.f5171d.duration() == 0 ? 1000 : this.f5171d.duration();
        requestLayout();
        InterfaceC1986a interfaceC1986a2 = this.f5181n;
        if (interfaceC1986a2 != null) {
            interfaceC1986a2.mo5549a();
        }
    }

    public void play() {
        if (this.f5171d == null) {
            return;
        }
        if (!this.f5179l) {
            play(this.f5176i);
            return;
        }
        if (!this.f5178k || this.f5173f <= 0) {
            return;
        }
        this.f5178k = false;
        this.f5174g = (this.f5174g + SystemClock.uptimeMillis()) - this.f5173f;
        invalidate();
        InterfaceC1986a interfaceC1986a = this.f5181n;
        if (interfaceC1986a != null) {
            interfaceC1986a.mo5552b();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5546a(Canvas canvas) {
        canvas.save();
        float f = this.f5170c;
        canvas.scale(f, f);
        Movie movie = this.f5171d;
        float f2 = this.f5185r;
        float f3 = this.f5170c;
        movie.draw(canvas, f2 / f3, this.f5186s / f3);
        canvas.restore();
    }
}
