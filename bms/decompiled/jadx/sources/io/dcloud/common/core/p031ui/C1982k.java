package io.dcloud.common.core.p031ui;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import com.dcloud.android.p019v4.view.ViewCompat;
import com.taobao.weex.common.Constants;
import io.dcloud.PdrR;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.p029ui.DHImageView;
import io.dcloud.common.adapter.p029ui.FrameSwitchView;
import io.dcloud.common.adapter.util.ViewOptions;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.core.p031ui.C1981j;
import io.dcloud.common.util.BaseInfo;
import java.util.ArrayList;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.k */
/* JADX INFO: loaded from: classes2.dex */
public class C1982k extends FrameLayout {

    /* JADX INFO: renamed from: a */
    private int f5081a;

    /* JADX INFO: renamed from: b */
    private float f5082b;

    /* JADX INFO: renamed from: c */
    private boolean f5083c;

    /* JADX INFO: renamed from: d */
    private View f5084d;

    /* JADX INFO: renamed from: e */
    private C1981j f5085e;

    /* JADX INFO: renamed from: f */
    private float f5086f;

    /* JADX INFO: renamed from: g */
    private b f5087g;

    /* JADX INFO: renamed from: h */
    private Drawable f5088h;

    /* JADX INFO: renamed from: i */
    private float f5089i;

    /* JADX INFO: renamed from: j */
    private Rect f5090j;

    /* JADX INFO: renamed from: k */
    DHImageView f5091k;

    /* JADX INFO: renamed from: l */
    DHImageView f5092l;

    /* JADX INFO: renamed from: m */
    C1972a f5093m;

    /* JADX INFO: renamed from: n */
    private C1973b f5094n;

    /* JADX INFO: renamed from: o */
    private C1973b f5095o;

    /* JADX INFO: renamed from: p */
    private final int f5096p;

    /* JADX INFO: renamed from: q */
    private final int f5097q;

    /* JADX INFO: renamed from: r */
    private int f5098r;

    /* JADX INFO: renamed from: s */
    private int f5099s;

    /* JADX INFO: renamed from: t */
    private boolean f5100t;

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.k$b */
    public interface b {
        /* JADX INFO: renamed from: a */
        void m5508a();

        /* JADX INFO: renamed from: a */
        void m5509a(int i);

        /* JADX INFO: renamed from: a */
        void m5510a(int i, float f);
    }

    public C1982k(Context context, C1972a c1972a) {
        super(context);
        this.f5082b = 0.3f;
        this.f5083c = true;
        this.f5090j = new Rect();
        this.f5093m = null;
        this.f5096p = 1;
        this.f5097q = 2;
        this.f5098r = 1;
        this.f5100t = false;
        float f = getResources().getDisplayMetrics().density * 400.0f;
        this.f5093m = c1972a;
        C1981j c1981j = new C1981j(this, new c(), c1972a);
        this.f5085e = c1981j;
        c1981j.m5455b(f);
        setEdgeTrackingEnabled(1);
        this.f5091k = new DHImageView(context);
        this.f5092l = new DHImageView(context);
        addView(this.f5091k, new FrameLayout.LayoutParams(-1, -1));
        addView(this.f5092l, new FrameLayout.LayoutParams(-1, -1));
        m5504a(PdrR.DRAWEBL_SHADOW_LEFT, 1);
        this.f5092l.setVisibility(8);
        this.f5091k.setVisibility(8);
    }

    public DHImageView getLeftImageView() {
        return this.f5091k;
    }

    public DHImageView getRightImageView() {
        return this.f5092l;
    }

    public void setEdgeSize(int i) {
        this.f5085e.m5463e(i);
    }

    public void setEnableGesture(boolean z) {
        this.f5083c = z;
    }

    public void setSwipeListener(b bVar) {
        this.f5087g = bVar;
    }

    @Override // android.view.View
    public void computeScroll() {
        this.f5089i = 1.0f - this.f5086f;
        if (this.f5085e.m5454a(true)) {
            ViewCompat.postInvalidateOnAnimation(this);
        }
    }

    @Override // android.view.ViewGroup
    protected boolean drawChild(Canvas canvas, View view, long j) {
        boolean z = view == this.f5084d;
        boolean zDrawChild = super.drawChild(canvas, view, j);
        if (this.f5089i > 0.0f && z && this.f5085e.m5457c() != 0) {
            m5485a(canvas, view);
        }
        return zDrawChild;
    }

    @Override // android.view.View, android.view.ViewParent
    public void requestLayout() {
        C1981j c1981j = this.f5085e;
        if (c1981j == null) {
            super.requestLayout();
        } else if (c1981j.m5457c() == 0) {
            super.requestLayout();
        }
    }

    public void setEdgeTrackingEnabled(int i) {
        this.f5081a = i;
        this.f5085e.m5465f(i);
    }

    public void setScrollThresHold(float f) {
        if (f >= 1.0f || f <= 0.0f) {
            throw new IllegalArgumentException("Threshold value should be between 0 and 1.0");
        }
        this.f5082b = f;
    }

    /* JADX INFO: renamed from: c */
    public void m5507c() {
        DHImageView dHImageView = this.f5091k;
        if (dHImageView != null && dHImageView.getParent() == null) {
            addView(this.f5091k, new FrameLayout.LayoutParams(-1, -1));
        }
        DHImageView dHImageView2 = this.f5092l;
        if (dHImageView2 == null || dHImageView2.getParent() != null) {
            return;
        }
        addView(this.f5092l, new FrameLayout.LayoutParams(-1, -1));
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!this.f5083c) {
            return false;
        }
        C1973b c1973b = this.f5094n;
        if (c1973b == null || c1973b.obtainMainView() == null) {
            return true;
        }
        try {
            this.f5085e.m5451a(motionEvent);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m5489b() {
        C1973b c1973b = this.f5095o;
        if (c1973b != null) {
            c1973b.obtainMainView().setTranslationX(0.0f);
        }
        C1973b c1973b2 = this.f5094n;
        if (c1973b2 != null) {
            c1973b2.obtainMainView().setLeft(0);
            this.f5094n.obtainMainView().setTranslationX(0.0f);
        }
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (!this.f5083c) {
            return false;
        }
        try {
            return this.f5085e.m5460c(motionEvent);
        } catch (Exception unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5505a(Drawable drawable, int i) {
        if ((i & 1) != 0) {
            this.f5088h = drawable;
        }
        invalidate();
    }

    /* JADX INFO: renamed from: a */
    public void m5504a(int i, int i2) {
        m5505a(getResources().getDrawable(i), i2);
    }

    /* JADX INFO: renamed from: a */
    private void m5485a(Canvas canvas, View view) {
        Rect rect = this.f5090j;
        view.getHitRect(rect);
        if ((this.f5081a & 1) != 0) {
            Drawable drawable = this.f5088h;
            double d = rect.left;
            double intrinsicWidth = drawable.getIntrinsicWidth();
            Double.isNaN(intrinsicWidth);
            Double.isNaN(d);
            drawable.setBounds((int) (d - (intrinsicWidth * 0.6d)), rect.top, rect.left, rect.bottom);
            this.f5088h.setAlpha((int) (this.f5089i * 190.0f));
            this.f5088h.draw(canvas);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5486a(C1973b c1973b) {
        if (c1973b != null) {
            View viewObtainMainView = c1973b.obtainMainView();
            double d = this.f5086f;
            Double.isNaN(d);
            double width = viewObtainMainView.getWidth();
            Double.isNaN(width);
            float f = (float) ((d - 0.95d) * 0.4210526315789474d * width);
            if (f > 0.0f) {
                f = 0.0f;
            }
            viewObtainMainView.setTranslationX(f);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.k$c */
    private class c extends C1981j.c {

        /* JADX INFO: renamed from: a */
        private boolean f5101a;

        private c() {
        }

        @Override // io.dcloud.common.core.p031ui.C1981j.c
        /* JADX INFO: renamed from: a */
        public int mo5467a(View view) {
            return 1;
        }

        @Override // io.dcloud.common.core.p031ui.C1981j.c
        /* JADX INFO: renamed from: a */
        public void mo5472a(View view, int i, int i2, int i3, int i4) {
            super.mo5472a(view, i, i2, i3, i4);
            if (C1982k.this.f5098r == 1) {
                return;
            }
            if ((C1982k.this.f5099s & 1) != 0) {
                C1982k.this.f5086f = Math.abs(i / (r1.f5084d.getWidth() + C1982k.this.f5088h.getIntrinsicWidth()));
            }
            C1982k.this.invalidate();
            if (C1982k.this.f5086f < C1982k.this.f5082b && !this.f5101a) {
                this.f5101a = true;
            }
            if (C1982k.this.f5087g != null && C1982k.this.f5085e.m5457c() == 1 && C1982k.this.f5086f >= C1982k.this.f5082b && this.f5101a) {
                this.f5101a = false;
                C1982k.this.f5087g.m5508a();
            }
            C1982k c1982k = C1982k.this;
            c1982k.m5486a(c1982k.f5095o);
        }

        @Override // io.dcloud.common.core.p031ui.C1981j.c
        /* JADX INFO: renamed from: b */
        public int mo5474b(View view) {
            return 1;
        }

        @Override // io.dcloud.common.core.p031ui.C1981j.c
        /* JADX INFO: renamed from: b */
        public boolean mo5477b(View view, int i) {
            C1982k.this.f5084d = view;
            if (C1982k.this.f5085e.m5462d(C1982k.this.f5081a, i)) {
                if (C1982k.this.f5085e.m5462d(1, i)) {
                    C1982k.this.f5099s = 1;
                }
                if (C1982k.this.f5087g != null) {
                    C1982k.this.f5087g.m5509a(C1982k.this.f5099s);
                }
                this.f5101a = true;
            }
            return true;
        }

        @Override // io.dcloud.common.core.p031ui.C1981j.c
        /* JADX INFO: renamed from: c */
        public void mo5478c(int i) {
            super.mo5478c(i);
            if (C1982k.this.f5087g != null) {
                C1982k.this.f5087g.m5510a(i, C1982k.this.f5086f);
            }
            if (i == 0) {
                C1982k c1982k = C1982k.this;
                c1982k.m5506a(c1982k.f5094n, "end", Boolean.valueOf(C1982k.this.f5086f >= 1.0f));
                C1982k.this.requestLayout();
                C1982k.this.m5489b();
                if (C1982k.this.f5086f >= 1.0f) {
                    if (C1982k.this.f5095o != null) {
                        C1982k.this.f5095o.setSlipping(false);
                    }
                    if (C1982k.this.f5094n != null) {
                        C1982k.this.f5094n.setSlipping(false);
                    }
                    C1982k.this.m5484a();
                } else if (C1982k.this.f5098r == 1 && C1982k.this.f5086f == 0.0f && C1982k.this.f5094n != null && C1982k.this.f5094n.obtainWebView().canGoBack()) {
                    C1982k.this.f5094n.obtainWebView().goBackOrForward(-1);
                }
                C1982k.this.f5094n = null;
                C1982k.this.f5095o = null;
            }
        }

        @Override // io.dcloud.common.core.p031ui.C1981j.c
        /* JADX INFO: renamed from: a */
        public void mo5470a(View view, float f, float f2) {
            if (C1982k.this.f5098r == 1) {
                return;
            }
            C1982k.this.f5085e.m5464e(((C1982k.this.f5099s & 1) == 0 || (f <= 0.0f && (f != 0.0f || C1982k.this.f5086f <= C1982k.this.f5082b))) ? 0 : view.getWidth() + C1982k.this.f5088h.getIntrinsicWidth() + 10, 0);
            C1982k.this.invalidate();
        }

        @Override // io.dcloud.common.core.p031ui.C1981j.c
        /* JADX INFO: renamed from: a */
        public int mo5468a(View view, int i, int i2) {
            if (C1982k.this.f5098r == 1) {
                return 0;
            }
            return Math.min(view.getWidth(), Math.max(i, 0));
        }

        @Override // io.dcloud.common.core.p031ui.C1981j.c
        /* JADX INFO: renamed from: a */
        public boolean mo5473a(C1973b c1973b) {
            int i;
            int i2;
            if (c1973b == null || 2 == c1973b.getFrameType() || BaseInfo.sDoingAnimation || !C1982k.this.f5100t) {
                return false;
            }
            Rect rect = new Rect();
            c1973b.obtainWebView().obtainWindowView().getGlobalVisibleRect(rect);
            ViewOptions viewOptionsObtainFrameOptions = c1973b.obtainFrameOptions();
            C1982k.this.f5094n = c1973b;
            int height = C1982k.this.getHeight();
            if (c1973b.obtainApp() != null && c1973b.obtainApp().obtainStatusBarMgr() != null && c1973b.obtainApp().obtainStatusBarMgr().isHandledWhiteScreen) {
                height--;
            }
            if (rect.left != 0 || (((i = viewOptionsObtainFrameOptions.width) != -1 && i < C1982k.this.getWidth()) || (((i2 = viewOptionsObtainFrameOptions.height) != -1 && i2 < height) || c1973b.obtainFrameOptions().popGesture.equals("none")))) {
                return false;
            }
            if ((c1973b.obtainFrameOptions().historyBack.equals("all") || c1973b.obtainFrameOptions().historyBack.equals("popGesture")) && c1973b.obtainWebView() != null && c1973b.obtainWebView().canGoBack()) {
                C1982k.this.f5098r = 1;
                return true;
            }
            C1982k.this.m5507c();
            ArrayList<C1973b> arrayList = new ArrayList<>();
            C1982k.this.f5093m.m5275a(c1973b, arrayList);
            c1973b.mWindowMgr.processEvent(IMgr.MgrType.WindowMgr, 28, arrayList);
            C1982k.this.f5095o = null;
            if (arrayList.size() == 1) {
                C1982k.this.f5095o = arrayList.get(0);
            }
            if (arrayList.size() > 0) {
                if (C1982k.this.f5095o != null) {
                    C1982k.this.f5095o.setSlipping(true);
                    C1982k.this.f5095o.obtainMainView().setVisibility(0);
                    C1982k.this.f5095o.obtainMainView().bringToFront();
                }
                c1973b.setSlipping(true);
                c1973b.obtainMainView().setVisibility(0);
                c1973b.obtainMainView().bringToFront();
                C1982k.this.f5098r = 2;
                FrameSwitchView frameSwitchView = FrameSwitchView.getInstance();
                if (frameSwitchView != null) {
                    frameSwitchView.endRefreshView();
                }
                C1982k.this.m5506a(c1973b, "start", Constants.Name.UNDEFINED);
                return true;
            }
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5484a() {
        C1973b c1973b = this.f5094n;
        if (c1973b != null) {
            String str = c1973b.obtainFrameOptions().popGesture;
            if (str.equals("hide")) {
                this.f5094n.dispatchFrameViewEvents(AbsoluteConst.EVENTS_WEBAPP_SLIDE_HIDE, null);
                C1973b c1973b2 = this.f5094n;
                c1973b2.mWindowMgr.m5543c(c1973b2);
            } else if (str.equals(AbsoluteConst.EVENTS_CLOSE)) {
                this.f5094n.dispatchFrameViewEvents(AbsoluteConst.EVENTS_WEBAPP_SLIDE_CLOSE, null);
                C1973b c1973b3 = this.f5094n;
                c1973b3.mWindowMgr.m5537a(c1973b3);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5506a(AdaFrameView adaFrameView, String str, Object obj) {
        adaFrameView.dispatchFrameViewEvents("popGesture", new Object[]{str, obj, this.f5094n});
    }
}
