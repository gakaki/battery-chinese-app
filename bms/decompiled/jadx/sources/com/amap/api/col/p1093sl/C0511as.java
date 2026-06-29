package com.amap.api.col.p1093sl;

import android.content.Context;
import android.util.DisplayMetrics;
import android.view.MotionEvent;
import android.view.ViewConfiguration;

/* JADX INFO: renamed from: com.amap.api.col.3sl.as */
/* JADX INFO: compiled from: ScaleGestureDetector.java */
/* JADX INFO: loaded from: classes.dex */
public class C0511as {

    /* JADX INFO: renamed from: a */
    private final Context f262a;

    /* JADX INFO: renamed from: b */
    private final a f263b;

    /* JADX INFO: renamed from: c */
    private boolean f264c;

    /* JADX INFO: renamed from: d */
    private MotionEvent f265d;

    /* JADX INFO: renamed from: e */
    private MotionEvent f266e;

    /* JADX INFO: renamed from: f */
    private float f267f;

    /* JADX INFO: renamed from: g */
    private float f268g;

    /* JADX INFO: renamed from: h */
    private float f269h;

    /* JADX INFO: renamed from: i */
    private float f270i;

    /* JADX INFO: renamed from: j */
    private float f271j;

    /* JADX INFO: renamed from: k */
    private float f272k;

    /* JADX INFO: renamed from: l */
    private float f273l;

    /* JADX INFO: renamed from: m */
    private float f274m;

    /* JADX INFO: renamed from: n */
    private float f275n;

    /* JADX INFO: renamed from: o */
    private float f276o;

    /* JADX INFO: renamed from: p */
    private float f277p;

    /* JADX INFO: renamed from: q */
    private long f278q;

    /* JADX INFO: renamed from: r */
    private final float f279r;

    /* JADX INFO: renamed from: s */
    private float f280s;

    /* JADX INFO: renamed from: t */
    private float f281t;

    /* JADX INFO: renamed from: u */
    private boolean f282u;

    /* JADX INFO: renamed from: v */
    private boolean f283v;

    /* JADX INFO: renamed from: w */
    private int f284w;

    /* JADX INFO: renamed from: x */
    private int f285x;

    /* JADX INFO: renamed from: y */
    private boolean f286y;

    /* JADX INFO: renamed from: z */
    private int f287z = 0;

    /* JADX INFO: renamed from: A */
    private int f261A = 0;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.as$a */
    /* JADX INFO: compiled from: ScaleGestureDetector.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        boolean mo908a(C0511as c0511as);

        /* JADX INFO: renamed from: b */
        boolean mo909b(C0511as c0511as);

        /* JADX INFO: renamed from: c */
        void mo910c(C0511as c0511as);
    }

    /* JADX INFO: renamed from: a */
    public final MotionEvent m897a() {
        return this.f266e;
    }

    /* JADX INFO: renamed from: a */
    public final void m898a(int i, int i2) {
        this.f287z = i;
        this.f261A = i2;
    }

    /* JADX INFO: renamed from: b */
    public final float m900b() {
        return this.f267f;
    }

    /* JADX INFO: renamed from: c */
    public final float m901c() {
        return this.f268g;
    }

    /* JADX INFO: renamed from: d */
    public final float m902d() {
        return this.f271j;
    }

    /* JADX INFO: renamed from: e */
    public final float m903e() {
        return this.f272k;
    }

    /* JADX INFO: renamed from: f */
    public final float m904f() {
        return this.f269h;
    }

    /* JADX INFO: renamed from: g */
    public final float m905g() {
        return this.f270i;
    }

    /* JADX INFO: renamed from: i */
    public final long m907i() {
        return this.f278q;
    }

    public C0511as(Context context, a aVar) {
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.f262a = context;
        this.f263b = aVar;
        this.f279r = viewConfiguration.getScaledEdgeSlop();
    }

    /* JADX WARN: Removed duplicated region for block: B:144:0x027a  */
    /* JADX WARN: Removed duplicated region for block: B:152:0x02b4  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final boolean m899a(MotionEvent motionEvent) {
        int iM891a;
        int iM891a2;
        int i;
        int iM891a3;
        int action = motionEvent.getAction() & 255;
        if (action == 0) {
            m894j();
        }
        boolean z = false;
        if (this.f283v) {
            return false;
        }
        if (this.f264c) {
            if (action == 1) {
                m894j();
            } else if (action == 2) {
                m893b(motionEvent);
                if (this.f276o / this.f277p > 0.67f && this.f263b.mo908a(this)) {
                    this.f265d.recycle();
                    this.f265d = MotionEvent.obtain(motionEvent);
                }
            } else if (action == 3) {
                this.f263b.mo910c(this);
                m894j();
            } else if (action == 5) {
                this.f263b.mo910c(this);
                int i2 = this.f284w;
                int i3 = this.f285x;
                m894j();
                this.f265d = MotionEvent.obtain(motionEvent);
                if (!this.f286y) {
                    i2 = i3;
                }
                this.f284w = i2;
                this.f285x = motionEvent.getPointerId(motionEvent.getActionIndex());
                this.f286y = false;
                int iFindPointerIndex = motionEvent.findPointerIndex(this.f284w);
                if (iFindPointerIndex < 0 || this.f284w == this.f285x) {
                    int i4 = this.f284w;
                    int i5 = this.f285x;
                    this.f284w = motionEvent.getPointerId(m891a(motionEvent, i4 != i5 ? i5 : -1, iFindPointerIndex));
                }
                m893b(motionEvent);
                this.f264c = this.f263b.mo909b(this);
            } else if (action == 6) {
                int pointerCount = motionEvent.getPointerCount();
                int actionIndex = motionEvent.getActionIndex();
                int pointerId = motionEvent.getPointerId(actionIndex);
                if (pointerCount <= 2) {
                    m893b(motionEvent);
                    int i6 = this.f284w;
                    if (pointerId == i6) {
                        i6 = this.f285x;
                    }
                    int iFindPointerIndex2 = motionEvent.findPointerIndex(i6);
                    this.f267f = motionEvent.getX(iFindPointerIndex2);
                    this.f268g = motionEvent.getY(iFindPointerIndex2);
                    this.f263b.mo910c(this);
                    m894j();
                    this.f284w = i6;
                    this.f286y = true;
                } else {
                    int i7 = this.f284w;
                    if (pointerId == i7) {
                        int iM891a4 = m891a(motionEvent, this.f285x, actionIndex);
                        if (iM891a4 >= 0) {
                            this.f263b.mo910c(this);
                            this.f284w = motionEvent.getPointerId(iM891a4);
                            this.f286y = true;
                            this.f265d = MotionEvent.obtain(motionEvent);
                            m893b(motionEvent);
                            this.f264c = this.f263b.mo909b(this);
                        } else {
                            z = true;
                        }
                        this.f265d.recycle();
                        this.f265d = MotionEvent.obtain(motionEvent);
                        m893b(motionEvent);
                        if (z) {
                        }
                    } else {
                        if (pointerId == this.f285x) {
                            int iM891a5 = m891a(motionEvent, i7, actionIndex);
                            if (iM891a5 >= 0) {
                                this.f263b.mo910c(this);
                                this.f285x = motionEvent.getPointerId(iM891a5);
                                this.f286y = false;
                                this.f265d = MotionEvent.obtain(motionEvent);
                                m893b(motionEvent);
                                this.f264c = this.f263b.mo909b(this);
                            }
                        }
                        this.f265d.recycle();
                        this.f265d = MotionEvent.obtain(motionEvent);
                        m893b(motionEvent);
                        if (z) {
                        }
                    }
                }
            }
        } else if (action == 0) {
            this.f284w = motionEvent.getPointerId(0);
            this.f286y = true;
        } else if (action == 1) {
            m894j();
        } else if (action != 2) {
            if (action == 5) {
                int i8 = this.f287z;
                if (i8 == 0 || (i = this.f261A) == 0) {
                    DisplayMetrics displayMetrics = this.f262a.getResources().getDisplayMetrics();
                    this.f280s = displayMetrics.widthPixels - this.f279r;
                    this.f281t = displayMetrics.heightPixels - this.f279r;
                } else {
                    float f = this.f279r;
                    this.f280s = i8 - f;
                    this.f281t = i - f;
                }
                MotionEvent motionEvent2 = this.f265d;
                if (motionEvent2 != null) {
                    motionEvent2.recycle();
                }
                this.f265d = MotionEvent.obtain(motionEvent);
                this.f278q = 0L;
                int actionIndex2 = motionEvent.getActionIndex();
                int iFindPointerIndex3 = motionEvent.findPointerIndex(this.f284w);
                int pointerId2 = motionEvent.getPointerId(actionIndex2);
                this.f285x = pointerId2;
                if (iFindPointerIndex3 < 0 || iFindPointerIndex3 == actionIndex2) {
                    iFindPointerIndex3 = m891a(motionEvent, iFindPointerIndex3 != actionIndex2 ? pointerId2 : -1, iFindPointerIndex3);
                    this.f284w = motionEvent.getPointerId(iFindPointerIndex3);
                }
                this.f286y = false;
                m893b(motionEvent);
                float f2 = this.f279r;
                float f3 = this.f280s;
                float f4 = this.f281t;
                float fM890a = m890a(motionEvent, iFindPointerIndex3);
                float fM892b = m892b(motionEvent, iFindPointerIndex3);
                float fM890a2 = m890a(motionEvent, actionIndex2);
                float fM892b2 = m892b(motionEvent, actionIndex2);
                boolean z2 = fM890a < f2 || fM892b < f2 || fM890a > f3 || fM892b > f4;
                boolean z3 = fM890a2 < f2 || fM892b2 < f2 || fM890a2 > f3 || fM892b2 > f4;
                if (z2 && z3) {
                    this.f267f = -1.0f;
                    this.f268g = -1.0f;
                    this.f282u = true;
                } else if (z2) {
                    this.f267f = motionEvent.getX(actionIndex2);
                    this.f268g = motionEvent.getY(actionIndex2);
                    this.f282u = true;
                } else if (z3) {
                    this.f267f = motionEvent.getX(iFindPointerIndex3);
                    this.f268g = motionEvent.getY(iFindPointerIndex3);
                    this.f282u = true;
                } else {
                    this.f282u = false;
                    this.f264c = this.f263b.mo909b(this);
                }
            } else if (action == 6 && this.f282u) {
                int pointerCount2 = motionEvent.getPointerCount();
                int actionIndex3 = motionEvent.getActionIndex();
                int pointerId3 = motionEvent.getPointerId(actionIndex3);
                if (pointerCount2 > 2) {
                    int i9 = this.f284w;
                    if (pointerId3 == i9) {
                        int iM891a6 = m891a(motionEvent, this.f285x, actionIndex3);
                        if (iM891a6 >= 0) {
                            this.f284w = motionEvent.getPointerId(iM891a6);
                        }
                    } else if (pointerId3 == this.f285x && (iM891a3 = m891a(motionEvent, i9, actionIndex3)) >= 0) {
                        this.f285x = motionEvent.getPointerId(iM891a3);
                    }
                } else {
                    int i10 = this.f284w;
                    if (pointerId3 == i10) {
                        i10 = this.f285x;
                    }
                    int iFindPointerIndex4 = motionEvent.findPointerIndex(i10);
                    if (iFindPointerIndex4 < 0) {
                        this.f283v = true;
                        if (this.f264c) {
                            this.f263b.mo910c(this);
                        }
                        return false;
                    }
                    this.f284w = motionEvent.getPointerId(iFindPointerIndex4);
                    this.f286y = true;
                    this.f285x = -1;
                    this.f267f = motionEvent.getX(iFindPointerIndex4);
                    this.f268g = motionEvent.getY(iFindPointerIndex4);
                }
            }
        } else if (this.f282u) {
            float f5 = this.f279r;
            float f6 = this.f280s;
            float f7 = this.f281t;
            int iFindPointerIndex5 = motionEvent.findPointerIndex(this.f284w);
            int iFindPointerIndex6 = motionEvent.findPointerIndex(this.f285x);
            float fM890a3 = m890a(motionEvent, iFindPointerIndex5);
            float fM892b3 = m892b(motionEvent, iFindPointerIndex5);
            float fM890a4 = m890a(motionEvent, iFindPointerIndex6);
            float fM892b4 = m892b(motionEvent, iFindPointerIndex6);
            boolean z4 = fM890a3 < f5 || fM892b3 < f5 || fM890a3 > f6 || fM892b3 > f7;
            boolean z5 = fM890a4 < f5 || fM892b4 < f5 || fM890a4 > f6 || fM892b4 > f7;
            if (z4 && (iM891a2 = m891a(motionEvent, this.f285x, iFindPointerIndex5)) >= 0) {
                this.f284w = motionEvent.getPointerId(iM891a2);
                m890a(motionEvent, iM891a2);
                m892b(motionEvent, iM891a2);
                iFindPointerIndex5 = iM891a2;
                z4 = false;
            }
            if (z5 && (iM891a = m891a(motionEvent, this.f284w, iFindPointerIndex6)) >= 0) {
                this.f285x = motionEvent.getPointerId(iM891a);
                m890a(motionEvent, iM891a);
                m892b(motionEvent, iM891a);
                iFindPointerIndex6 = iM891a;
                z5 = false;
            }
            if (z4 && z5) {
                this.f267f = -1.0f;
                this.f268g = -1.0f;
            } else if (z4) {
                this.f267f = motionEvent.getX(iFindPointerIndex6);
                this.f268g = motionEvent.getY(iFindPointerIndex6);
            } else if (z5) {
                this.f267f = motionEvent.getX(iFindPointerIndex5);
                this.f268g = motionEvent.getY(iFindPointerIndex5);
            } else {
                this.f282u = false;
                this.f264c = this.f263b.mo909b(this);
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: a */
    private int m891a(MotionEvent motionEvent, int i, int i2) {
        int pointerCount = motionEvent.getPointerCount();
        int iFindPointerIndex = motionEvent.findPointerIndex(i);
        for (int i3 = 0; i3 < pointerCount; i3++) {
            if (i3 != i2 && i3 != iFindPointerIndex) {
                float f = this.f279r;
                float f2 = this.f280s;
                float f3 = this.f281t;
                float fM890a = m890a(motionEvent, i3);
                float fM892b = m892b(motionEvent, i3);
                if (fM890a >= f && fM892b >= f && fM890a <= f2 && fM892b <= f3) {
                    return i3;
                }
            }
        }
        return -1;
    }

    /* JADX INFO: renamed from: a */
    private static float m890a(MotionEvent motionEvent, int i) {
        if (i < 0) {
            return Float.MIN_VALUE;
        }
        if (i == 0) {
            return motionEvent.getRawX();
        }
        return motionEvent.getX(i) + (motionEvent.getRawX() - motionEvent.getX());
    }

    /* JADX INFO: renamed from: b */
    private static float m892b(MotionEvent motionEvent, int i) {
        if (i < 0) {
            return Float.MIN_VALUE;
        }
        if (i == 0) {
            return motionEvent.getRawY();
        }
        return motionEvent.getY(i) + (motionEvent.getRawY() - motionEvent.getY());
    }

    /* JADX INFO: renamed from: b */
    private void m893b(MotionEvent motionEvent) {
        MotionEvent motionEvent2 = this.f266e;
        if (motionEvent2 != null) {
            motionEvent2.recycle();
        }
        this.f266e = MotionEvent.obtain(motionEvent);
        this.f273l = -1.0f;
        this.f274m = -1.0f;
        this.f275n = -1.0f;
        MotionEvent motionEvent3 = this.f265d;
        int iFindPointerIndex = motionEvent3.findPointerIndex(this.f284w);
        int iFindPointerIndex2 = motionEvent3.findPointerIndex(this.f285x);
        int iFindPointerIndex3 = motionEvent.findPointerIndex(this.f284w);
        int iFindPointerIndex4 = motionEvent.findPointerIndex(this.f285x);
        if (iFindPointerIndex < 0 || iFindPointerIndex2 < 0 || iFindPointerIndex3 < 0 || iFindPointerIndex4 < 0) {
            this.f283v = true;
            if (this.f264c) {
                this.f263b.mo910c(this);
                return;
            }
            return;
        }
        float x = motionEvent3.getX(iFindPointerIndex);
        float y = motionEvent3.getY(iFindPointerIndex);
        float x2 = motionEvent3.getX(iFindPointerIndex2);
        float y2 = motionEvent3.getY(iFindPointerIndex2);
        float x3 = motionEvent.getX(iFindPointerIndex3);
        float y3 = motionEvent.getY(iFindPointerIndex3);
        float x4 = motionEvent.getX(iFindPointerIndex4) - x3;
        float y4 = motionEvent.getY(iFindPointerIndex4) - y3;
        this.f269h = x2 - x;
        this.f270i = y2 - y;
        this.f271j = x4;
        this.f272k = y4;
        this.f267f = x3 + (x4 * 0.5f);
        this.f268g = y3 + (y4 * 0.5f);
        this.f278q = motionEvent.getEventTime() - motionEvent3.getEventTime();
        this.f276o = motionEvent.getPressure(iFindPointerIndex3) + motionEvent.getPressure(iFindPointerIndex4);
        this.f277p = motionEvent3.getPressure(iFindPointerIndex) + motionEvent3.getPressure(iFindPointerIndex2);
    }

    /* JADX INFO: renamed from: j */
    private void m894j() {
        MotionEvent motionEvent = this.f265d;
        if (motionEvent != null) {
            motionEvent.recycle();
            this.f265d = null;
        }
        MotionEvent motionEvent2 = this.f266e;
        if (motionEvent2 != null) {
            motionEvent2.recycle();
            this.f266e = null;
        }
        this.f282u = false;
        this.f264c = false;
        this.f284w = -1;
        this.f285x = -1;
        this.f283v = false;
    }

    /* JADX INFO: renamed from: k */
    private float m895k() {
        if (this.f273l == -1.0f) {
            float f = this.f271j;
            float f2 = this.f272k;
            this.f273l = (float) Math.sqrt((f * f) + (f2 * f2));
        }
        return this.f273l;
    }

    /* JADX INFO: renamed from: l */
    private float m896l() {
        if (this.f274m == -1.0f) {
            float f = this.f269h;
            float f2 = this.f270i;
            this.f274m = (float) Math.sqrt((f * f) + (f2 * f2));
        }
        return this.f274m;
    }

    /* JADX INFO: renamed from: h */
    public final float m906h() {
        if (this.f275n == -1.0f) {
            this.f275n = m895k() / m896l();
        }
        return this.f275n;
    }
}
