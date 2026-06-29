package io.dcloud.common.core.p031ui;

import android.os.Build;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.TranslateAnimation;
import com.autonavi.amap.mapcore.tools.GlMapUtil;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.ITypeofAble;
import io.dcloud.common.adapter.p029ui.DHImageView;
import io.dcloud.common.adapter.util.AnimOptions;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.ViewOptions;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.nineoldandroids.view.ViewHelper;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.i */
/* JADX INFO: loaded from: classes2.dex */
public class C1980i {

    /* JADX INFO: renamed from: a */
    public static View f5045a = null;

    /* JADX INFO: renamed from: b */
    public static DHImageView f5046b = null;

    /* JADX INFO: renamed from: c */
    private static boolean f5047c = false;

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.i$a */
    class a implements Animation.AnimationListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5048a;

        a(C1973b c1973b) {
            this.f5048a = c1973b;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
            BaseInfo.sDoingAnimation = false;
            DHImageView dHImageView = C1980i.f5046b;
            if (dHImageView == null || dHImageView.isNativeView()) {
                DHImageView dHImageView2 = C1980i.f5046b;
                if (dHImageView2 == null || !dHImageView2.isNativeView()) {
                    return;
                }
                this.f5048a.handleNativeViewByAction(C1980i.f5046b, 0);
                C1980i.f5046b = null;
                return;
            }
            DHImageView dHImageView3 = C1980i.f5046b;
            if (dHImageView3 != null) {
                dHImageView3.setIntercept(false);
                C1980i.f5046b.clearAnimation();
                C1980i.f5046b.setVisibility(4);
                C1980i.f5046b.setImageBitmap(null);
                C1980i.f5046b = null;
            }
            View view = C1980i.f5045a;
            if (view != null) {
                view.clearAnimation();
                C1980i.f5045a = null;
            }
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
            DHImageView dHImageView = C1980i.f5046b;
            if (dHImageView != null) {
                dHImageView.setIntercept(true);
            }
            BaseInfo.sDoingAnimation = true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.i$b */
    class b implements Animation.AnimationListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5049a;

        /* JADX INFO: renamed from: io.dcloud.common.core.ui.i$b$a */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                DHImageView dHImageView = C1980i.f5046b;
                if (dHImageView != null) {
                    dHImageView.clearAnimation();
                    C1980i.f5046b.setVisibility(4);
                    if (C1980i.f5046b.isNativeView()) {
                        b.this.f5049a.handleNativeViewByAction(C1980i.f5046b, 1);
                    }
                    C1980i.f5046b.removeNativeView();
                    C1980i.f5046b.setImageBitmap(null);
                    C1980i.f5046b.setTag(0);
                    C1980i.f5046b = null;
                }
                View view = C1980i.f5045a;
                if (view != null) {
                    view.clearAnimation();
                    C1980i.f5045a = null;
                }
            }
        }

        b(C1973b c1973b) {
            this.f5049a = c1973b;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
            DHImageView dHImageView = C1980i.f5046b;
            if (dHImageView != null) {
                dHImageView.setIntercept(false);
                C1980i.f5046b.setNativeAnimationRuning(false);
            }
            BaseInfo.sDoingAnimation = false;
            DHImageView dHImageView2 = C1980i.f5046b;
            int i = (dHImageView2 == null || !dHImageView2.isNativeView()) ? GlMapUtil.DEVICE_DISPLAY_DPI_HIGH : 0;
            View viewObtainMainView = C1980i.f5045a;
            if (viewObtainMainView == null) {
                viewObtainMainView = this.f5049a.obtainMainView();
            }
            viewObtainMainView.postDelayed(new a(), i);
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
            DHImageView dHImageView = C1980i.f5046b;
            if (dHImageView != null) {
                dHImageView.setIntercept(true);
                C1980i.f5046b.setNativeAnimationRuning(true);
            }
            BaseInfo.sDoingAnimation = true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.i$c */
    class c implements Animation.AnimationListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5051a;

        c(C1973b c1973b) {
            this.f5051a = c1973b;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
            C1980i.m5430c(this.f5051a);
            View view = C1980i.f5045a;
            if (view != null) {
                ViewHelper.setX(view, this.f5051a.obtainFrameOptions().left);
                ViewHelper.setY(C1980i.f5045a, this.f5051a.obtainFrameOptions().top);
                C1980i.f5045a.clearAnimation();
                C1980i.f5045a = null;
            }
            BaseInfo.sDoingAnimation = false;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
            BaseInfo.sDoingAnimation = true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.i$d */
    class d implements Animation.AnimationListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5052a;

        d(C1973b c1973b) {
            this.f5052a = c1973b;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
            C1980i.m5430c(this.f5052a);
            View view = C1980i.f5045a;
            if (view != null) {
                ViewHelper.setX(view, this.f5052a.obtainFrameOptions().left);
                ViewHelper.setY(C1980i.f5045a, this.f5052a.obtainFrameOptions().top);
                C1980i.f5045a.clearAnimation();
                C1980i.f5045a = null;
            }
            BaseInfo.sDoingAnimation = false;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
            BaseInfo.sDoingAnimation = true;
        }
    }

    /* JADX INFO: renamed from: b */
    public static boolean m5429b(C1973b c1973b) {
        ViewGroup viewGroup = (ViewGroup) c1973b.obtainMainView();
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            if (viewGroup.getChildAt(i) instanceof ITypeofAble) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public static void m5430c(C1973b c1973b) {
        if (c1973b == null || c1973b.f4949p == null) {
            return;
        }
        c1973b.mWindowMgr.processEvent(IMgr.MgrType.WindowMgr, 70, null);
        c1973b.f4949p.obtainMainView().setBackgroundColor(-1);
        for (C1973b c1973b2 : c1973b.f4949p.m5292e()) {
            if (c1973b2.m5330g()) {
                c1973b2.m5327d(false);
                c1973b2.obtainMainView().setVisibility(0);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m5426a(C1973b c1973b, int i) {
        String str = c1973b.getAnimOptions().mAnimType;
        String str2 = c1973b.getAnimOptions().mAnimType_close;
        C1973b c1973b2 = (C1973b) c1973b.f4949p.findFrameViewB(c1973b);
        if (c1973b2 == null) {
            return;
        }
        if (i == 1) {
            String closeAnimType = AnimOptions.getCloseAnimType(str2);
            if (c1973b.mAccelerationType.equals("auto") && PdrUtil.isContains(closeAnimType, "slide")) {
                return;
            }
            if (c1973b.mAccelerationType.equals("auto") && !PdrUtil.isEquals(closeAnimType, AnimOptions.ANIM_POP_OUT) && !BaseInfo.isDefaultAim && c1973b2.mSnapshot == null) {
                return;
            }
            if (c1973b.mAccelerationType.equals("none") && !PdrUtil.isEquals(closeAnimType, AnimOptions.ANIM_POP_OUT) && c1973b2.mSnapshot == null) {
                return;
            }
            if (!c1973b.mAccelerationType.equals("none") && c1973b2.mSnapshot == null) {
                BaseInfo.sOpenedCount--;
            }
        } else {
            if (c1973b.mAccelerationType.equals("auto") && PdrUtil.isContains(str2, "slide")) {
                return;
            }
            if (c1973b.mAccelerationType.equals("auto") && !PdrUtil.isEquals(str, AnimOptions.ANIM_POP_IN) && !BaseInfo.isDefaultAim && c1973b2.mSnapshot == null) {
                return;
            }
            if (c1973b.mAccelerationType.equals("none") && !PdrUtil.isEquals(str2, AnimOptions.ANIM_POP_IN) && c1973b2.mSnapshot == null) {
                return;
            }
            if (!c1973b.mAccelerationType.equals("none") && c1973b2.mSnapshot == null) {
                int i2 = BaseInfo.sOpenedCount + 1;
                BaseInfo.sOpenedCount = i2;
                f5047c = i2 > 1;
            }
        }
        f5045a = c1973b2.obtainMainView();
        c1973b2.f4949p.m5279a(c1973b2, c1973b);
        c1973b2.chkUseCaptureAnimation(true, c1973b2.hashCode(), c1973b2.mSnapshot != null);
        if (c1973b2.mAnimationCapture && BaseInfo.sAnimationCaptureB && !m5429b(c1973b2)) {
            Logger.m5247e("mabo", "B页面是否启用截图动画方案:true | " + c1973b2.getAnimOptions().mAnimType);
            m5424a(i, c1973b2, c1973b);
        } else {
            Logger.m5247e("mabo", "B页面是否启用截图动画方案:false | " + c1973b2.getAnimOptions().mAnimType);
            m5428b(i, c1973b2, c1973b);
        }
        if (BaseInfo.sOpenedCount == 0) {
            f5047c = false;
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m5428b(int i, C1973b c1973b, C1973b c1973b2) {
        Animation translateAnimation;
        int i2 = c1973b2.obtainApp().getInt(0);
        if (i == 0) {
            if (!PdrUtil.isEquals(c1973b2.getAnimOptions().mAnimType, AnimOptions.ANIM_POP_IN)) {
                translateAnimation = new TranslateAnimation(0.0f, 0.0f, 0.0f, 0.0f);
                translateAnimation.setDuration(c1973b2.getAnimOptions().duration_show);
            } else if (Build.VERSION.SDK_INT >= 23) {
                translateAnimation = AnimationUtils.loadAnimation(c1973b.getContext(), C1853R.anim.dcloud_page_open_exit);
                m5427a(c1973b, c1973b2);
            } else {
                translateAnimation = new TranslateAnimation(c1973b.obtainFrameOptions().left, (-i2) / 4, 0.0f, 0.0f);
                translateAnimation.setDuration(c1973b2.getAnimOptions().duration_show);
                translateAnimation.setInterpolator(new DecelerateInterpolator());
            }
            translateAnimation.setAnimationListener(new c(c1973b));
        } else {
            if (!PdrUtil.isEquals(AnimOptions.getCloseAnimType(c1973b2.getAnimOptions().mAnimType_close), AnimOptions.ANIM_POP_OUT)) {
                translateAnimation = new TranslateAnimation(0.0f, 0.0f, 0.0f, 0.0f);
                translateAnimation.setDuration(c1973b2.getAnimOptions().duration_close);
            } else if (Build.VERSION.SDK_INT >= 23) {
                translateAnimation = AnimationUtils.loadAnimation(c1973b.getContext(), C1853R.anim.dcloud_page_close_enter);
                m5427a(c1973b, c1973b2);
            } else {
                translateAnimation = new TranslateAnimation((-i2) / 4, c1973b2.obtainFrameOptions().left, 0.0f, 0.0f);
                translateAnimation.setDuration(c1973b2.getAnimOptions().duration_close);
                translateAnimation.setInterpolator(new DecelerateInterpolator());
            }
            translateAnimation.setAnimationListener(new d(c1973b));
        }
        View view = f5046b;
        if (view == null) {
            view = f5045a;
        }
        view.startAnimation(translateAnimation);
        c1973b.f4949p.m5294f(c1973b);
    }

    /* JADX INFO: renamed from: a */
    private static void m5424a(int i, C1973b c1973b, C1973b c1973b2) {
        TranslateAnimation translateAnimation;
        int i2 = c1973b2.obtainApp().getInt(0);
        DHImageView dHImageViewM5271a = c1973b2.f4949p.m5271a(c1973b, i, f5047c);
        f5046b = dHImageViewM5271a;
        if (dHImageViewM5271a == null) {
            m5428b(i, c1973b, c1973b2);
            return;
        }
        if (i == 0) {
            dHImageViewM5271a.setTag(Integer.valueOf(c1973b.hashCode()));
            if (PdrUtil.isEquals(c1973b2.getAnimOptions().mAnimType, AnimOptions.ANIM_POP_IN)) {
                translateAnimation = new TranslateAnimation(c1973b.obtainFrameOptions().left, (-i2) / 4, 0.0f, 0.0f);
                translateAnimation.setFillAfter(true);
                translateAnimation.setDuration(300L);
            } else {
                translateAnimation = new TranslateAnimation(0.0f, 0.0f, 0.0f, 0.0f);
                translateAnimation.setDuration(c1973b2.getAnimOptions().duration_show);
            }
            translateAnimation.setInterpolator(new DecelerateInterpolator());
            translateAnimation.setAnimationListener(new a(c1973b));
        } else {
            if (PdrUtil.isEquals(AnimOptions.getCloseAnimType(c1973b2.getAnimOptions().mAnimType_close), AnimOptions.ANIM_POP_OUT)) {
                translateAnimation = new TranslateAnimation((-i2) / 4, c1973b.obtainFrameOptions().left, 0.0f, 0.0f);
                translateAnimation.setFillAfter(true);
                translateAnimation.setDuration(360L);
            } else {
                translateAnimation = new TranslateAnimation(0.0f, 0.0f, 0.0f, 0.0f);
                translateAnimation.setDuration(c1973b2.getAnimOptions().duration_close);
            }
            translateAnimation.setInterpolator(new DecelerateInterpolator());
            translateAnimation.setAnimationListener(new b(c1973b));
        }
        View view = f5046b;
        if (view == null) {
            view = f5045a;
        }
        view.startAnimation(translateAnimation);
        c1973b.f4949p.m5294f(c1973b);
    }

    /* JADX INFO: renamed from: a */
    private static void m5427a(C1973b c1973b, C1973b c1973b2) {
        ViewOptions viewOptionsObtainFrameOptions;
        if (c1973b == null || c1973b.f4949p == null) {
            return;
        }
        if (c1973b instanceof C1974c) {
            C1974c c1974c = (C1974c) c1973b;
            if (c1974c.m5349v() != null && (viewOptionsObtainFrameOptions = c1974c.m5349v().obtainFrameOptions()) != null && !PdrUtil.isEmpty(viewOptionsObtainFrameOptions.animationAlphaBackground)) {
                c1973b.f4949p.obtainMainView().setBackgroundColor(PdrUtil.stringToColor(viewOptionsObtainFrameOptions.animationAlphaBackground));
            }
        } else if (c1973b.obtainFrameOptions() != null && !PdrUtil.isEmpty(c1973b.obtainFrameOptions().animationAlphaBackground)) {
            c1973b.f4949p.obtainMainView().setBackgroundColor(PdrUtil.stringToColor(c1973b.obtainFrameOptions().animationAlphaBackground));
        }
        for (C1973b c1973b3 : c1973b.f4949p.m5292e()) {
            if (c1973b3 != c1973b && c1973b2 != c1973b3 && c1973b3.obtainMainView().getVisibility() == 0) {
                c1973b3.m5327d(true);
                c1973b3.obtainMainView().setVisibility(4);
            }
        }
    }
}
