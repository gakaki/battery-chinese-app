package io.dcloud.common.core.p031ui;

import android.content.Context;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import androidx.core.view.VelocityTrackerCompat;
import com.autonavi.base.p001ae.gmap.glyph.FontStyle;
import com.dcloud.android.p019v4.view.MotionEventCompat;
import com.dcloud.android.p019v4.widget.ScrollerCompat;
import com.dcloud.android.widget.AbsoluteLayout;
import com.taobao.weex.p023el.parse.Operators;
import java.util.Arrays;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.j */
/* JADX INFO: loaded from: classes2.dex */
public class C1981j {

    /* JADX INFO: renamed from: a */
    private static final Interpolator f5053a = new a();

    /* JADX INFO: renamed from: A */
    private int f5054A;

    /* JADX INFO: renamed from: b */
    private int f5055b;

    /* JADX INFO: renamed from: c */
    private int f5056c;

    /* JADX INFO: renamed from: d */
    private int f5057d;

    /* JADX INFO: renamed from: e */
    private float[] f5058e;

    /* JADX INFO: renamed from: f */
    private float[] f5059f;

    /* JADX INFO: renamed from: g */
    private float[] f5060g;

    /* JADX INFO: renamed from: h */
    private float[] f5061h;

    /* JADX INFO: renamed from: i */
    private int[] f5062i;

    /* JADX INFO: renamed from: j */
    private int[] f5063j;

    /* JADX INFO: renamed from: k */
    private int[] f5064k;

    /* JADX INFO: renamed from: l */
    private int f5065l;

    /* JADX INFO: renamed from: m */
    private VelocityTracker f5066m;

    /* JADX INFO: renamed from: n */
    private float f5067n;

    /* JADX INFO: renamed from: o */
    private float f5068o;

    /* JADX INFO: renamed from: p */
    private int f5069p;

    /* JADX INFO: renamed from: q */
    private int f5070q;

    /* JADX INFO: renamed from: r */
    private ScrollerCompat f5071r;

    /* JADX INFO: renamed from: s */
    private final c f5072s;

    /* JADX INFO: renamed from: t */
    private View f5073t;

    /* JADX INFO: renamed from: u */
    private boolean f5074u;

    /* JADX INFO: renamed from: v */
    private final ViewGroup f5075v;

    /* JADX INFO: renamed from: w */
    private int f5076w;

    /* JADX INFO: renamed from: x */
    private C1973b f5077x;

    /* JADX INFO: renamed from: y */
    private C1972a f5078y;

    /* JADX INFO: renamed from: z */
    private final Runnable f5079z;

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.j$a */
    class a implements Interpolator {
        a() {
        }

        @Override // android.animation.TimeInterpolator
        public float getInterpolation(float f) {
            float f2 = f - 1.0f;
            return (f2 * f2 * f2 * f2 * f2) + 1.0f;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.j$b */
    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            C1981j.this.m5461d(0);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.j$c */
    public static abstract class c {
        /* JADX INFO: renamed from: a */
        public int m5466a(int i) {
            return i;
        }

        /* JADX INFO: renamed from: a */
        public abstract int mo5467a(View view);

        /* JADX INFO: renamed from: a */
        public abstract int mo5468a(View view, int i, int i2);

        /* JADX INFO: renamed from: a */
        public void m5469a(int i, int i2) {
        }

        /* JADX INFO: renamed from: a */
        public abstract void mo5470a(View view, float f, float f2);

        /* JADX INFO: renamed from: a */
        public void m5471a(View view, int i) {
        }

        /* JADX INFO: renamed from: a */
        public void mo5472a(View view, int i, int i2, int i3, int i4) {
        }

        /* JADX INFO: renamed from: a */
        public abstract boolean mo5473a(C1973b c1973b);

        /* JADX INFO: renamed from: b */
        public abstract int mo5474b(View view);

        /* JADX INFO: renamed from: b */
        public void m5475b(int i, int i2) {
        }

        /* JADX INFO: renamed from: b */
        public boolean m5476b(int i) {
            return false;
        }

        /* JADX INFO: renamed from: b */
        public abstract boolean mo5477b(View view, int i);

        /* JADX INFO: renamed from: c */
        public void mo5478c(int i) {
        }
    }

    public C1981j(ViewGroup viewGroup, c cVar, C1972a c1972a) {
        this(viewGroup.getContext(), viewGroup, cVar, c1972a);
    }

    /* JADX INFO: renamed from: a */
    public void m5452a(View view, int i) {
        if (view.getParent() != this.f5075v) {
            throw new IllegalArgumentException("captureChildView: parameter must be a descendant of the SwipeBackHelper's tracked parent view (" + this.f5075v + Operators.BRACKET_END_STR);
        }
        this.f5073t = view;
        this.f5057d = i;
        this.f5072s.m5471a(view, i);
        m5461d(1);
    }

    /* JADX INFO: renamed from: b */
    public void m5455b(float f) {
        this.f5068o = f;
    }

    /* JADX INFO: renamed from: c */
    public int m5457c() {
        return this.f5055b;
    }

    /* JADX INFO: renamed from: c */
    public boolean m5458c(int i) {
        return ((1 << i) & this.f5065l) != 0;
    }

    /* JADX INFO: renamed from: e */
    public void m5463e(int i) {
        this.f5069p = i;
    }

    /* JADX INFO: renamed from: f */
    public void m5465f(int i) {
        this.f5070q = i;
    }

    public C1981j(Context context, ViewGroup viewGroup, c cVar, C1972a c1972a) {
        this.f5057d = -1;
        this.f5076w = 170;
        this.f5078y = null;
        this.f5079z = new b();
        this.f5054A = 0;
        if (viewGroup == null) {
            throw new IllegalArgumentException("Parent view may not be null");
        }
        if (cVar == null) {
            throw new IllegalArgumentException("Callback may not be null");
        }
        this.f5078y = c1972a;
        this.f5075v = viewGroup;
        this.f5072s = cVar;
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.f5069p = (int) ((context.getResources().getDisplayMetrics().density * 20.0f) + 0.5f);
        this.f5056c = viewConfiguration.getScaledTouchSlop();
        this.f5067n = viewConfiguration.getScaledMaximumFlingVelocity();
        this.f5068o = viewConfiguration.getScaledMinimumFlingVelocity();
        this.f5071r = ScrollerCompat.create(context, f5053a);
    }

    /* JADX INFO: renamed from: b */
    private boolean m5447b(int i, int i2, int i3, int i4) {
        int left = this.f5073t.getLeft();
        int top = this.f5073t.getTop();
        int i5 = i - left;
        int i6 = i2 - top;
        if (i5 == 0 && i6 == 0) {
            this.f5071r.abortAnimation();
            m5461d(0);
            return false;
        }
        this.f5071r.startScroll(left, top, i5, i6, m5434a(this.f5073t, i5, i6, i3, i4));
        m5461d(2);
        return true;
    }

    /* JADX WARN: Removed duplicated region for block: B:63:0x00f1  */
    /* JADX INFO: renamed from: c */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean m5460c(MotionEvent motionEvent) {
        C1973b c1973b;
        View viewM5449a;
        View viewM5449a2;
        int actionMasked = MotionEventCompat.getActionMasked(motionEvent);
        int actionIndex = MotionEventCompat.getActionIndex(motionEvent);
        if (actionMasked == 0) {
            m5450a();
        }
        if (this.f5066m == null) {
            this.f5066m = VelocityTracker.obtain();
        }
        this.f5066m.addMovement(motionEvent);
        if (actionMasked == 0) {
            this.f5054A = 0;
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            int pointerId = MotionEventCompat.getPointerId(motionEvent, 0);
            m5444b(x, y, pointerId);
            View viewM5449a3 = m5449a((int) x, (int) y);
            if (viewM5449a3 == this.f5073t && this.f5055b == 2) {
                m5456b(viewM5449a3, pointerId);
            }
            int i = this.f5062i[pointerId] & this.f5070q;
            if (i != 0) {
                this.f5072s.m5475b(i, pointerId);
            }
        } else if (actionMasked == 1) {
            this.f5054A = 1;
            m5450a();
        } else if (actionMasked == 2) {
            if (motionEvent.getX() > this.f5076w || (c1973b = this.f5077x) == null || c1973b.obtainMainView() == null) {
                return false;
            }
            int i2 = this.f5054A;
            if ((i2 == 0 || i2 == 6) && !this.f5072s.mo5473a(this.f5077x)) {
                return false;
            }
            this.f5054A = 2;
            int pointerCount = MotionEventCompat.getPointerCount(motionEvent);
            for (int i3 = 0; i3 < pointerCount; i3++) {
                int pointerId2 = MotionEventCompat.getPointerId(motionEvent, i3);
                float x2 = MotionEventCompat.getX(motionEvent, i3);
                float y2 = MotionEventCompat.getY(motionEvent, i3);
                float f = x2 - this.f5058e[pointerId2];
                float f2 = y2 - this.f5059f[pointerId2];
                if (Math.abs(f) < Math.abs(f2) || f < 0.0f) {
                    return false;
                }
                m5436a(f, f2, pointerId2);
                if (this.f5055b == 1 || ((viewM5449a = m5449a((int) x2, (int) y2)) != null && m5440a(viewM5449a, f, f2) && m5456b(viewM5449a, pointerId2))) {
                    break;
                }
            }
            m5446b(motionEvent);
        } else if (actionMasked != 3) {
            if (actionMasked == 5) {
                this.f5054A = 0;
                int pointerId3 = MotionEventCompat.getPointerId(motionEvent, actionIndex);
                float x3 = MotionEventCompat.getX(motionEvent, actionIndex);
                float y3 = MotionEventCompat.getY(motionEvent, actionIndex);
                m5444b(x3, y3, pointerId3);
                int i4 = this.f5055b;
                if (i4 == 0) {
                    int i5 = this.f5062i[pointerId3] & this.f5070q;
                    if (i5 != 0) {
                        this.f5072s.m5475b(i5, pointerId3);
                    }
                } else if (i4 == 2 && (viewM5449a2 = m5449a((int) x3, (int) y3)) == this.f5073t) {
                    m5456b(viewM5449a2, pointerId3);
                }
            } else if (actionMasked == 6) {
                this.f5054A = 6;
                m5437a(MotionEventCompat.getPointerId(motionEvent, actionIndex));
            }
        }
        return this.f5055b == 1;
    }

    /* JADX INFO: renamed from: d */
    void m5461d(int i) {
        if (this.f5055b != i) {
            this.f5055b = i;
            this.f5072s.mo5478c(i);
            if (i == 0) {
                this.f5073t = null;
            }
        }
    }

    /* JADX INFO: renamed from: d */
    public boolean m5462d(int i, int i2) {
        return m5458c(i2) && (i & this.f5062i[i2]) != 0;
    }

    /* JADX INFO: renamed from: d */
    private void m5448d() {
        this.f5066m.computeCurrentVelocity(1000, this.f5067n);
        m5435a(m5432a(VelocityTrackerCompat.getXVelocity(this.f5066m, this.f5057d), this.f5068o, this.f5067n), m5432a(VelocityTrackerCompat.getYVelocity(this.f5066m, this.f5057d), this.f5068o, this.f5067n));
    }

    /* JADX INFO: renamed from: e */
    public boolean m5464e(int i, int i2) {
        if (this.f5074u) {
            return m5447b(i, i2, (int) VelocityTrackerCompat.getXVelocity(this.f5066m, this.f5057d), (int) VelocityTrackerCompat.getYVelocity(this.f5066m, this.f5057d));
        }
        throw new IllegalStateException("Cannot settleCapturedViewAt outside of a call to Callback#onViewReleased");
    }

    /* JADX INFO: renamed from: a */
    public void m5450a() {
        this.f5057d = -1;
        m5443b();
        VelocityTracker velocityTracker = this.f5066m;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f5066m = null;
        }
    }

    /* JADX INFO: renamed from: a */
    private int m5434a(View view, int i, int i2, int i3, int i4) {
        float f;
        float f2;
        float f3;
        float f4;
        int iM5433a = m5433a(i3, (int) this.f5068o, (int) this.f5067n);
        int iM5433a2 = m5433a(i4, (int) this.f5068o, (int) this.f5067n);
        int iAbs = Math.abs(i);
        int iAbs2 = Math.abs(i2);
        int iAbs3 = Math.abs(iM5433a);
        int iAbs4 = Math.abs(iM5433a2);
        int i5 = iAbs3 + iAbs4;
        int i6 = iAbs + iAbs2;
        if (iM5433a != 0) {
            f = iAbs3;
            f2 = i5;
        } else {
            f = iAbs;
            f2 = i6;
        }
        float f5 = f / f2;
        if (iM5433a2 != 0) {
            f3 = iAbs4;
            f4 = i5;
        } else {
            f3 = iAbs2;
            f4 = i6;
        }
        return (int) ((m5442b(i, iM5433a, this.f5072s.mo5467a(view)) * f5) + (m5442b(i2, iM5433a2, this.f5072s.mo5474b(view)) * (f3 / f4)));
    }

    /* JADX INFO: renamed from: b */
    private int m5442b(int i, int i2, int i3) {
        int iAbs;
        if (i == 0) {
            return 0;
        }
        int width = this.f5075v.getWidth();
        float f = width / 2;
        float fM5431a = f + (m5431a(Math.min(1.0f, Math.abs(i) / width)) * f);
        int iAbs2 = Math.abs(i2);
        if (iAbs2 > 0) {
            iAbs = Math.round(Math.abs(fM5431a / iAbs2) * 1000.0f) * 4;
        } else {
            iAbs = (int) (((Math.abs(i) / i3) + 1.0f) * 256.0f);
        }
        return Math.min(iAbs, FontStyle.WEIGHT_SEMI_BOLD);
    }

    /* JADX INFO: renamed from: a */
    private int m5433a(int i, int i2, int i3) {
        int iAbs = Math.abs(i);
        if (iAbs < i2) {
            return 0;
        }
        return iAbs > i3 ? i > 0 ? i3 : -i3 : i;
    }

    /* JADX INFO: renamed from: a */
    private float m5432a(float f, float f2, float f3) {
        float fAbs = Math.abs(f);
        if (fAbs < f2) {
            return 0.0f;
        }
        return fAbs > f3 ? f > 0.0f ? f3 : -f3 : f;
    }

    /* JADX INFO: renamed from: a */
    private float m5431a(float f) {
        Double.isNaN(f - 0.5f);
        return (float) Math.sin((float) (r0 * 0.4712389167638204d));
    }

    /* JADX INFO: renamed from: b */
    private void m5443b() {
        float[] fArr = this.f5058e;
        if (fArr == null) {
            return;
        }
        Arrays.fill(fArr, 0.0f);
        Arrays.fill(this.f5059f, 0.0f);
        Arrays.fill(this.f5060g, 0.0f);
        Arrays.fill(this.f5061h, 0.0f);
        Arrays.fill(this.f5062i, 0);
        Arrays.fill(this.f5063j, 0);
        Arrays.fill(this.f5064k, 0);
        this.f5065l = 0;
    }

    /* JADX INFO: renamed from: a */
    public boolean m5454a(boolean z) {
        if (this.f5055b == 2) {
            boolean zComputeScrollOffset = this.f5071r.computeScrollOffset();
            int currX = this.f5071r.getCurrX();
            int currY = this.f5071r.getCurrY();
            int left = currX - this.f5073t.getLeft();
            int top = currY - this.f5073t.getTop();
            if (left != 0) {
                this.f5073t.offsetLeftAndRight(left);
            }
            if (left != 0 || top != 0) {
                this.f5072s.mo5472a(this.f5073t, currX, currY, left, top);
            }
            if (zComputeScrollOffset && currX == this.f5071r.getFinalX() && currY == this.f5071r.getFinalY()) {
                this.f5071r.abortAnimation();
                zComputeScrollOffset = this.f5071r.isFinished();
            }
            if (!zComputeScrollOffset) {
                if (z) {
                    this.f5075v.post(this.f5079z);
                } else {
                    m5461d(0);
                }
            }
        }
        return this.f5055b == 2;
    }

    /* JADX INFO: renamed from: b */
    private void m5445b(int i) {
        float[] fArr = this.f5058e;
        if (fArr == null || fArr.length <= i) {
            int i2 = i + 1;
            float[] fArr2 = new float[i2];
            float[] fArr3 = new float[i2];
            float[] fArr4 = new float[i2];
            float[] fArr5 = new float[i2];
            int[] iArr = new int[i2];
            int[] iArr2 = new int[i2];
            int[] iArr3 = new int[i2];
            if (fArr != null) {
                System.arraycopy(fArr, 0, fArr2, 0, fArr.length);
                float[] fArr6 = this.f5059f;
                System.arraycopy(fArr6, 0, fArr3, 0, fArr6.length);
                float[] fArr7 = this.f5060g;
                System.arraycopy(fArr7, 0, fArr4, 0, fArr7.length);
                float[] fArr8 = this.f5061h;
                System.arraycopy(fArr8, 0, fArr5, 0, fArr8.length);
                int[] iArr4 = this.f5062i;
                System.arraycopy(iArr4, 0, iArr, 0, iArr4.length);
                int[] iArr5 = this.f5063j;
                System.arraycopy(iArr5, 0, iArr2, 0, iArr5.length);
                int[] iArr6 = this.f5064k;
                System.arraycopy(iArr6, 0, iArr3, 0, iArr6.length);
            }
            this.f5058e = fArr2;
            this.f5059f = fArr3;
            this.f5060g = fArr4;
            this.f5061h = fArr5;
            this.f5062i = iArr;
            this.f5063j = iArr2;
            this.f5064k = iArr3;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5435a(float f, float f2) {
        this.f5074u = true;
        this.f5072s.mo5470a(this.f5073t, f, f2);
        this.f5074u = false;
        if (this.f5055b == 1) {
            m5461d(0);
        }
    }

    /* JADX INFO: renamed from: b */
    private void m5444b(float f, float f2, int i) {
        m5445b(i);
        float[] fArr = this.f5058e;
        this.f5060g[i] = f;
        fArr[i] = f;
        float[] fArr2 = this.f5059f;
        this.f5061h[i] = f2;
        fArr2[i] = f2;
        this.f5062i[i] = m5441b((int) f, (int) f2);
        this.f5065l |= 1 << i;
        this.f5077x = this.f5078y.m5299i();
    }

    /* JADX INFO: renamed from: b */
    private void m5446b(MotionEvent motionEvent) {
        int pointerCount = MotionEventCompat.getPointerCount(motionEvent);
        for (int i = 0; i < pointerCount; i++) {
            int pointerId = MotionEventCompat.getPointerId(motionEvent, i);
            float x = MotionEventCompat.getX(motionEvent, i);
            float y = MotionEventCompat.getY(motionEvent, i);
            this.f5060g[pointerId] = x;
            this.f5061h[pointerId] = y;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5437a(int i) {
        float[] fArr = this.f5058e;
        if (fArr == null) {
            return;
        }
        fArr[i] = 0.0f;
        this.f5059f[i] = 0.0f;
        this.f5060g[i] = 0.0f;
        this.f5061h[i] = 0.0f;
        this.f5062i[i] = 0;
        this.f5063j[i] = 0;
        this.f5064k[i] = 0;
        this.f5065l = ((1 << i) ^ (-1)) & this.f5065l;
    }

    /* JADX INFO: renamed from: a */
    public void m5451a(MotionEvent motionEvent) {
        int actionMasked = MotionEventCompat.getActionMasked(motionEvent);
        int actionIndex = MotionEventCompat.getActionIndex(motionEvent);
        if (actionMasked == 0) {
            m5450a();
        }
        if (this.f5066m == null) {
            this.f5066m = VelocityTracker.obtain();
        }
        this.f5066m.addMovement(motionEvent);
        int i = 0;
        if (actionMasked == 0) {
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            int pointerId = MotionEventCompat.getPointerId(motionEvent, 0);
            View viewM5449a = m5449a((int) x, (int) y);
            m5444b(x, y, pointerId);
            m5456b(viewM5449a, pointerId);
            int i2 = this.f5062i[pointerId] & this.f5070q;
            if (i2 != 0) {
                this.f5072s.m5475b(i2, pointerId);
                return;
            }
            return;
        }
        if (actionMasked == 1) {
            if (this.f5055b == 1) {
                m5448d();
            }
            m5450a();
            return;
        }
        if (actionMasked == 2) {
            C1973b c1973b = this.f5077x;
            if (c1973b == null || c1973b.obtainMainView() == null) {
                return;
            }
            if (this.f5055b == 1) {
                int iFindPointerIndex = MotionEventCompat.findPointerIndex(motionEvent, this.f5057d);
                float x2 = MotionEventCompat.getX(motionEvent, iFindPointerIndex);
                float y2 = MotionEventCompat.getY(motionEvent, iFindPointerIndex);
                float[] fArr = this.f5060g;
                int i3 = this.f5057d;
                int i4 = (int) (x2 - fArr[i3]);
                int i5 = (int) (y2 - this.f5061h[i3]);
                m5438a(this.f5073t.getLeft() + i4, this.f5073t.getTop() + i5, i4, i5);
                m5446b(motionEvent);
                return;
            }
            int pointerCount = MotionEventCompat.getPointerCount(motionEvent);
            while (i < pointerCount) {
                int pointerId2 = MotionEventCompat.getPointerId(motionEvent, i);
                float x3 = MotionEventCompat.getX(motionEvent, i);
                float y3 = MotionEventCompat.getY(motionEvent, i);
                float f = x3 - this.f5058e[pointerId2];
                float f2 = y3 - this.f5059f[pointerId2];
                m5436a(f, f2, pointerId2);
                if (this.f5055b != 1) {
                    View viewM5449a2 = m5449a((int) x3, (int) y3);
                    if (m5440a(viewM5449a2, f, f2) && m5456b(viewM5449a2, pointerId2)) {
                        break;
                    } else {
                        i++;
                    }
                } else {
                    break;
                }
            }
            m5446b(motionEvent);
            return;
        }
        if (actionMasked == 3) {
            if (this.f5055b == 1) {
                m5435a(0.0f, 0.0f);
            }
            m5450a();
            return;
        }
        if (actionMasked == 5) {
            int pointerId3 = MotionEventCompat.getPointerId(motionEvent, actionIndex);
            float x4 = MotionEventCompat.getX(motionEvent, actionIndex);
            float y4 = MotionEventCompat.getY(motionEvent, actionIndex);
            m5444b(x4, y4, pointerId3);
            if (this.f5055b == 0) {
                m5456b(m5449a((int) x4, (int) y4), pointerId3);
                int i6 = this.f5062i[pointerId3] & this.f5070q;
                if (i6 != 0) {
                    this.f5072s.m5475b(i6, pointerId3);
                    return;
                }
                return;
            }
            if (m5459c((int) x4, (int) y4)) {
                m5456b(this.f5073t, pointerId3);
                return;
            }
            return;
        }
        if (actionMasked != 6) {
            return;
        }
        int pointerId4 = MotionEventCompat.getPointerId(motionEvent, actionIndex);
        if (this.f5055b == 1 && pointerId4 == this.f5057d) {
            int pointerCount2 = MotionEventCompat.getPointerCount(motionEvent);
            while (true) {
                if (i >= pointerCount2) {
                    break;
                }
                int pointerId5 = MotionEventCompat.getPointerId(motionEvent, i);
                if (pointerId5 != this.f5057d) {
                    View viewM5449a3 = m5449a((int) MotionEventCompat.getX(motionEvent, i), (int) MotionEventCompat.getY(motionEvent, i));
                    View view = this.f5073t;
                    if (viewM5449a3 == view && m5456b(view, pointerId5)) {
                        if (this.f5057d == -1) {
                            break;
                        }
                    }
                }
                i++;
            }
            m5448d();
        }
        m5437a(pointerId4);
    }

    /* JADX INFO: renamed from: b */
    boolean m5456b(View view, int i) {
        if (view == this.f5073t && this.f5057d == i) {
            return true;
        }
        if (view == null || !this.f5072s.mo5477b(view, i)) {
            return false;
        }
        this.f5057d = i;
        m5452a(view, i);
        return true;
    }

    /* JADX INFO: renamed from: b */
    private int m5441b(int i, int i2) {
        int i3 = i < this.f5075v.getLeft() + this.f5069p ? 1 : 0;
        if (i2 < this.f5075v.getTop() + this.f5069p) {
            i3 |= 4;
        }
        if (i > this.f5075v.getRight() - this.f5069p) {
            i3 |= 2;
        }
        return i2 > this.f5075v.getBottom() - this.f5069p ? i3 | 8 : i3;
    }

    /* JADX INFO: renamed from: c */
    public boolean m5459c(int i, int i2) {
        return m5453a(this.f5073t, i, i2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3, types: [io.dcloud.common.core.ui.j$c] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    /* JADX INFO: renamed from: a */
    private void m5436a(float f, float f2, int i) {
        boolean zM5439a = m5439a(f, f2, i, 1);
        ?? r0 = zM5439a;
        if (m5439a(f2, f, i, 4)) {
            r0 = (zM5439a ? 1 : 0) | 4;
        }
        ?? r02 = r0;
        if (m5439a(f, f2, i, 2)) {
            r02 = (r0 == true ? 1 : 0) | 2;
        }
        ?? r03 = r02;
        if (m5439a(f2, f, i, 8)) {
            r03 = (r02 == true ? 1 : 0) | 8;
        }
        if (r03 != 0) {
            int[] iArr = this.f5063j;
            iArr[i] = iArr[i] | r03;
            this.f5072s.m5469a(r03, i);
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m5439a(float f, float f2, int i, int i2) {
        float fAbs = Math.abs(f);
        float fAbs2 = Math.abs(f2);
        if ((this.f5062i[i] & i2) != i2 || (this.f5070q & i2) == 0 || (this.f5064k[i] & i2) == i2 || (this.f5063j[i] & i2) == i2) {
            return false;
        }
        float f3 = this.f5056c;
        if (fAbs <= f3 && fAbs2 <= f3) {
            return false;
        }
        if (fAbs >= fAbs2 * 0.5f || !this.f5072s.m5476b(i2)) {
            return (this.f5063j[i] & i2) == 0 && fAbs > ((float) this.f5056c);
        }
        int[] iArr = this.f5064k;
        iArr[i] = iArr[i] | i2;
        return false;
    }

    /* JADX INFO: renamed from: a */
    private boolean m5440a(View view, float f, float f2) {
        if (view == null) {
            return false;
        }
        boolean z = this.f5072s.mo5467a(view) > 0;
        boolean z2 = this.f5072s.mo5474b(view) > 0;
        if (!z || !z2) {
            return z ? Math.abs(f) > ((float) this.f5056c) : z2 && Math.abs(f2) > ((float) this.f5056c);
        }
        float f3 = (f * f) + (f2 * f2);
        int i = this.f5056c;
        return f3 > ((float) (i * i));
    }

    /* JADX INFO: renamed from: a */
    private void m5438a(int i, int i2, int i3, int i4) {
        int left = this.f5073t.getLeft();
        int top = this.f5073t.getTop();
        if (i3 != 0) {
            i = this.f5072s.mo5468a(this.f5073t, i, i3);
            this.f5073t.offsetLeftAndRight(i - left);
        }
        int i5 = i;
        if (i3 == 0 && i4 == 0) {
            return;
        }
        this.f5072s.mo5472a(this.f5073t, i5, i2, i5 - left, i2 - top);
    }

    /* JADX INFO: renamed from: a */
    public boolean m5453a(View view, int i, int i2) {
        return view != null && i >= view.getLeft() && i < view.getRight() && i2 >= view.getTop() && i2 < view.getBottom();
    }

    /* JADX INFO: renamed from: a */
    public View m5449a(int i, int i2) {
        C1973b c1973b = this.f5077x;
        if (c1973b != null && c1973b.obtainMainView() != null) {
            return this.f5077x.obtainMainView();
        }
        for (int childCount = this.f5075v.getChildCount() - 1; childCount >= 0; childCount--) {
            View childAt = this.f5075v.getChildAt(this.f5072s.m5466a(childCount));
            if ((childAt instanceof AbsoluteLayout) && i >= childAt.getLeft() && i < childAt.getRight() && i2 >= childAt.getTop() && i2 < childAt.getBottom()) {
                return childAt;
            }
        }
        return null;
    }
}
