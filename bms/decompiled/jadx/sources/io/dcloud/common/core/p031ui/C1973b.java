package io.dcloud.common.core.p031ui;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.dcloud.android.widget.AbsoluteLayout;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWebAppRootView;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.p029ui.AdaWebViewParent;
import io.dcloud.common.adapter.p029ui.AdaWebview;
import io.dcloud.common.adapter.util.AnimOptions;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.ViewOptions;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.nineoldandroids.animation.Animator;
import io.dcloud.nineoldandroids.view.ViewHelper;
import io.dcloud.p036e.p038c.C2062a;
import java.util.ArrayList;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.b */
/* JADX INFO: loaded from: classes2.dex */
class C1973b extends AdaFrameView {

    /* JADX INFO: renamed from: a */
    public static int f4932a = 0;

    /* JADX INFO: renamed from: b */
    public static int f4933b = 0;

    /* JADX INFO: renamed from: c */
    public static int f4934c = 1;

    /* JADX INFO: renamed from: d */
    public static int f4935d = 2;

    /* JADX INFO: renamed from: e */
    public static int f4936e = 3;

    /* JADX INFO: renamed from: A */
    boolean f4937A;

    /* JADX INFO: renamed from: B */
    private boolean f4938B;

    /* JADX INFO: renamed from: f */
    boolean f4939f;

    /* JADX INFO: renamed from: g */
    ArrayList<C1973b> f4940g;

    /* JADX INFO: renamed from: h */
    ArrayList<C1973b> f4941h;

    /* JADX INFO: renamed from: i */
    boolean f4942i;

    /* JADX INFO: renamed from: j */
    private boolean f4943j;

    /* JADX INFO: renamed from: k */
    private boolean f4944k;

    /* JADX INFO: renamed from: l */
    boolean f4945l;

    /* JADX INFO: renamed from: m */
    boolean f4946m;

    /* JADX INFO: renamed from: n */
    boolean f4947n;

    /* JADX INFO: renamed from: o */
    IApp f4948o;

    /* JADX INFO: renamed from: p */
    C1972a f4949p;

    /* JADX INFO: renamed from: q */
    AdaWebview f4950q;

    /* JADX INFO: renamed from: r */
    AdaWebViewParent f4951r;

    /* JADX INFO: renamed from: s */
    byte f4952s;

    /* JADX INFO: renamed from: t */
    private boolean f4953t;

    /* JADX INFO: renamed from: u */
    ViewOptions f4954u;

    /* JADX INFO: renamed from: v */
    private Boolean f4955v;

    /* JADX INFO: renamed from: w */
    private int f4956w;

    /* JADX INFO: renamed from: x */
    boolean f4957x;

    /* JADX INFO: renamed from: y */
    Animator.AnimatorListener f4958y;

    /* JADX INFO: renamed from: z */
    boolean f4959z;

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.b$a */
    class a implements Animator.AnimatorListener {

        /* JADX INFO: renamed from: io.dcloud.common.core.ui.b$a$a, reason: collision with other inner class name */
        class RunnableC3466a implements Runnable {
            RunnableC3466a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                a aVar = a.this;
                if (C1973b.this.mWindowMgr != null) {
                    aVar.m5345a();
                }
            }
        }

        a() {
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationCancel(Animator animator) {
            BaseInfo.sDoingAnimation = false;
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            Logger.m5247e("DHFrameView", "---------------------onAnimationEnd");
            AnimOptions animOptions = C1973b.this.getAnimOptions();
            C1973b.this.f4955v = Boolean.FALSE;
            byte b = animOptions.mOption;
            if (b == 1) {
                C1973b.this.setVisibility(AdaFrameItem.GONE);
            } else if (b == 3) {
                C1973b.this.m5336m();
            }
            BaseInfo.sDoingAnimation = false;
            if (C1973b.this.obtainMainView() == null) {
                return;
            }
            C1973b.this.obtainMainView().post(new RunnableC3466a());
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationRepeat(Animator animator) {
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            Logger.m5247e("DHFrameView", "---------------------onAnimationStart");
            BaseInfo.sDoingAnimation = true;
            ((AdaFrameView) C1973b.this).mAnimationStarted = true;
            if (C1973b.this.getAnimOptions().mOption == 2) {
                C1973b.m5313a(C1973b.this.obtainMainView(), ((AdaFrameItem) C1973b.this).mViewOptions.left, ((AdaFrameItem) C1973b.this).mViewOptions.top, "onAnimationStart");
            } else if (BaseInfo.isUniAppAppid(C1973b.this.obtainApp())) {
                C1973b.this.obtainWebView().setIWebViewFocusable(false);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: a */
        public void m5345a() {
            C1973b c1973b = C1973b.this;
            if (c1973b.mWindowMgr == null) {
                return;
            }
            byte b = c1973b.getAnimOptions().mOption;
            if (b == 0) {
                View view = C1980i.f5045a;
                if (view != null) {
                    view.clearAnimation();
                }
                C1973b.this.m5338o();
            } else if (b == 1) {
                C1973b.this.m5333j();
            } else if (b == 2) {
                C1973b.this.m5339p();
            } else if (b == 3) {
                C1973b.this.m5335l();
            } else if (b == 4) {
                View view2 = C1980i.f5045a;
                if (view2 != null) {
                    view2.clearAnimation();
                }
                C1973b.this.m5337n();
            }
            C1973b.this.mWindowMgr.processEvent(IMgr.MgrType.WindowMgr, 70, null);
        }
    }

    C1973b(Context context, C1983l c1983l, IApp iApp, C1972a c1972a, int i, Object obj) {
        super(context, i, obj);
        this.f4939f = false;
        this.f4942i = false;
        this.f4943j = true;
        this.f4944k = false;
        this.f4945l = false;
        this.f4946m = false;
        this.f4947n = false;
        this.f4948o = null;
        this.f4949p = null;
        this.f4950q = null;
        this.f4951r = null;
        this.f4952s = (byte) 2;
        this.f4953t = true;
        this.f4954u = null;
        this.f4955v = Boolean.FALSE;
        this.f4956w = f4933b;
        this.f4957x = false;
        this.f4958y = new a();
        this.f4959z = false;
        this.f4937A = true;
        this.f4938B = false;
        this.lastShowTime = System.currentTimeMillis();
        f4932a++;
        Logger.m5251i("dhframeview", "construction Count=" + f4932a);
        this.mWindowMgr = c1983l;
        this.f4948o = iApp;
        this.f4949p = c1972a;
        c1972a.m5289d().add(this);
        this.f4943j = iApp.isVerticalScreen();
        this.f4944k = iApp.isFullScreen();
    }

    /* JADX INFO: renamed from: b */
    private void m5317b() {
        this.f4940g = null;
        this.f4941h = null;
        this.f4942i = false;
    }

    /* JADX INFO: renamed from: a */
    public void m5318a(int i) {
        this.f4956w = i;
    }

    /* JADX INFO: renamed from: c */
    public void m5325c(boolean z) {
        this.f4949p.m5303l();
        if (!this.isChildOfFrameView) {
            this.f4949p.m5285b(this);
            onPushToStack(isAutoPop());
            C1972a c1972a = this.f4949p;
            if (c1972a != null) {
                if (c1972a.m5292e().contains(this)) {
                    c1972a.m5304m();
                } else {
                    c1972a.m5291e(this);
                }
            }
        } else if (getParentFrameItem() != null) {
            this.f4949p.m5298h(this);
        }
        m5321a(z);
    }

    /* JADX INFO: renamed from: d */
    public int m5326d() {
        return this.f4956w;
    }

    /* JADX INFO: renamed from: d */
    public void m5327d(boolean z) {
        this.f4938B = z;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.adapter.p029ui.AdaContainerFrameItem, io.dcloud.common.adapter.p029ui.AdaFrameItem
    public void dispose() {
        Logger.m5247e("DHFrameView", "dispose");
        super.dispose();
        if (this.f4949p != null) {
            int frameType = getFrameType();
            if (frameType == 2) {
                this.f4949p.f4875f = null;
            } else if (frameType == 4) {
                this.f4949p.f4876g = null;
            } else if (frameType == 5) {
                this.f4949p.f4874e = null;
            }
            this.f4949p.m5292e().remove(this);
            m5342s();
        }
        this.mWindowMgr = null;
        this.f4948o = null;
        this.mParentFrameItem = null;
        this.f4949p = null;
        this.f4950q = null;
        this.f4958y = null;
    }

    /* JADX INFO: renamed from: e */
    boolean m5328e() {
        ArrayList<C1973b> arrayList = this.f4941h;
        return arrayList != null && arrayList.size() > 0;
    }

    /* JADX INFO: renamed from: f */
    boolean m5329f() {
        ArrayList<C1973b> arrayList = this.f4940g;
        return arrayList != null && arrayList.size() > 0;
    }

    /* JADX INFO: renamed from: g */
    public boolean m5330g() {
        return this.f4938B;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameItem
    public AdaFrameItem getParent() {
        return this.f4949p;
    }

    /* JADX INFO: renamed from: h */
    boolean m5331h() {
        AnimOptions animOptions = getAnimOptions();
        return (animOptions == null || animOptions.mOption == 1) ? false : true;
    }

    /* JADX INFO: renamed from: i */
    void m5332i() {
        if (this.f4943j == this.f4948o.isVerticalScreen() && this.f4944k == this.f4948o.isFullScreen()) {
            return;
        }
        StringBuilder sb = new StringBuilder("onPushToStack frame ");
        sb.append(this.f4943j ? "调整为横屏状态" : "调整为竖屏状态");
        sb.append(this);
        Logger.m5244d(Logger.ANIMATION_TAG, sb.toString());
        resize();
        this.f4943j = this.f4948o.isVerticalScreen();
        this.f4944k = this.f4948o.isFullScreen();
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView
    protected void initMainView(Context context, int i, Object obj) {
        if (i != 1) {
            setMainView(new AbsoluteLayout(context, this, this.f4948o));
        }
    }

    /* JADX INFO: renamed from: j */
    void m5333j() {
        setVisibility(AdaFrameItem.GONE);
        if (BaseInfo.isUniAppAppid(obtainApp())) {
            obtainWebView().setIWebViewFocusable(false);
        }
        m5334k();
        m5341r();
        m5317b();
        clearAnimInfo();
        Logger.m5244d(Logger.ANIMATION_TAG, "onCloseAnimationEnd;" + this);
    }

    /* JADX INFO: renamed from: k */
    public void m5334k() {
        m5323b(true);
    }

    /* JADX INFO: renamed from: l */
    void m5335l() {
        if (BaseInfo.isUniAppAppid(obtainApp())) {
            obtainWebView().setIWebViewFocusable(false);
        }
        dispatchFrameViewEvents("hide", null);
        if (!this.mViewOptions.hasBackground() && !this.isChildOfFrameView && obtainMainView() != null) {
            ViewHelper.setX(obtainMainView(), this.mViewOptions.left);
            ViewHelper.setY(obtainMainView(), this.mViewOptions.top);
            ViewHelper.setScaleX(obtainMainView(), 1.0f);
            ViewHelper.setScaleY(obtainMainView(), 1.0f);
            if (!this.mViewOptions.hasTransparentValue()) {
                ViewHelper.setAlpha(obtainMainView(), 1.0f);
            }
        }
        ViewOptions viewOptions = this.mViewOptions_animate;
        if (viewOptions != null) {
            updateFrameRelViewRect(viewOptions);
            this.mViewOptions_animate = null;
        }
        m5334k();
        this.f4946m = false;
        m5317b();
        clearAnimInfo();
        Logger.m5244d(Logger.ANIMATION_TAG, "onHideAnimationEnd;" + toString());
    }

    /* JADX INFO: renamed from: m */
    void m5336m() {
        setVisible(false, true);
    }

    /* JADX INFO: renamed from: n */
    void m5337n() {
        if (BaseInfo.isUniAppAppid(obtainApp())) {
            obtainWebView().setIWebViewFocusable(true);
        }
        if (BaseInfo.isUniAppAppid(obtainApp()) && !obtainWebView().isUniWebView()) {
            obtainWebView().obtainWindowView().requestFocus();
        }
        dispatchFrameViewEvents(AbsoluteConst.EVENTS_SHOW_ANIMATION_END, null);
        ViewOptions viewOptions = this.mViewOptions_animate;
        if (viewOptions != null) {
            updateFrameRelViewRect(viewOptions);
            this.mViewOptions_animate = null;
        }
        View viewObtainMainView = obtainMainView();
        ViewOptions viewOptions2 = this.mViewOptions;
        m5313a(viewObtainMainView, viewOptions2.left, viewOptions2.top, "onHideShowAnimationEnd");
        m5334k();
        this.inStack = true;
        m5317b();
        clearAnimInfo();
        Logger.m5244d(Logger.ANIMATION_TAG, "onHideShowAnimationEnd;" + toString());
    }

    /* JADX INFO: renamed from: o */
    void m5338o() {
        if (BaseInfo.isUniAppAppid(obtainApp())) {
            obtainWebView().setIWebViewFocusable(true);
        }
        if (BaseInfo.isUniAppAppid(obtainApp()) && !obtainWebView().isUniWebView()) {
            obtainWebView().obtainWindowView().requestFocus();
        }
        dispatchFrameViewEvents(AbsoluteConst.EVENTS_SHOW_ANIMATION_END, null);
        ViewOptions viewOptions = this.mViewOptions_animate;
        if (viewOptions != null) {
            updateFrameRelViewRect(viewOptions);
            this.mViewOptions_animate = null;
        }
        m5334k();
        this.inStack = true;
        m5317b();
        clearAnimInfo();
        Logger.m5244d(Logger.ANIMATION_TAG, "onShowAnimationEnd;" + this);
        if (SDK.isUniMPSDK() || BaseInfo.isUniAppAppid(this.f4948o)) {
            return;
        }
        C2062a.m5724f().m5725a(this.f4948o.getActivity());
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameView
    public IApp obtainApp() {
        return this.f4948o;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView
    public String obtainPrePlusreadyJs() {
        C1983l c1983l = this.mWindowMgr;
        return c1983l != null ? (String) c1983l.processEvent(IMgr.MgrType.FeatureMgr, 2, new Object[]{this.f4948o, this}) : "";
    }

    @Override // io.dcloud.common.DHInterface.IFrameView
    public IWebAppRootView obtainWebAppRootView() {
        return this.f4949p;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameView
    public IWebview obtainWebView() {
        return this.f4950q;
    }

    @Override // io.dcloud.common.DHInterface.IFrameView
    public AdaWebViewParent obtainWebviewParent() {
        return this.f4951r;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameView
    public AbsMgr obtainWindowMgr() {
        return this.mWindowMgr;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView
    public void onConfigurationChanged() {
        super.onConfigurationChanged();
        resize();
        this.f4943j = this.f4948o.isVerticalScreen();
        this.f4944k = this.f4948o.isFullScreen();
        Logger.m5245d(Logger.Android_System_TAG, "onConfigurationChanged", this);
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameViewStatus
    public void onDestroy() {
        super.onDestroy();
        f4932a--;
        Logger.m5251i("dhframeview", "onDestroy Count=" + f4932a);
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.adapter.p029ui.AdaContainerFrameItem, io.dcloud.common.adapter.p029ui.AdaFrameItem
    public boolean onDispose() {
        if (getParentFrameItem() != null && (getParentFrameItem() instanceof C1974c)) {
            ((C1974c) getParentFrameItem()).removeFrameView(this);
        }
        return super.onDispose();
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameViewStatus
    public void onInit() {
        super.onInit();
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameViewStatus
    public void onLoading() {
        super.onLoading();
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaContainerFrameItem, io.dcloud.common.adapter.p029ui.AdaFrameItem
    public void onPopFromStack(boolean z) {
        super.onPopFromStack(z);
        IApp iApp = this.f4948o;
        if (iApp == null) {
            StringBuilder sb = new StringBuilder("已经提前出栈了 ");
            sb.append(this.f4943j ? "竖屏出栈" : "横屏出栈");
            sb.append(this);
            Logger.m5244d(Logger.ANIMATION_TAG, sb.toString());
            return;
        }
        this.f4943j = iApp.isVerticalScreen();
        this.f4944k = this.f4948o.isFullScreen();
        StringBuilder sb2 = new StringBuilder("onPopFromStack ");
        sb2.append(this.f4943j ? "竖屏出栈" : "横屏出栈");
        sb2.append(this);
        Logger.m5244d(Logger.ANIMATION_TAG, sb2.toString());
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameViewStatus
    public void onPreLoading() {
        super.onPreLoading();
        if (this.f4952s == 0) {
            m5344u();
        }
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameViewStatus
    public void onPreShow(IFrameView iFrameView) {
        super.onPreShow(iFrameView);
    }

    /* JADX INFO: renamed from: p */
    void m5339p() {
        AdaWebViewParent adaWebViewParentObtainWebviewParent = obtainFrameOptions().hasBackground() ? obtainWebviewParent() : this;
        ViewOptions viewOptionsObtainFrameOptions_Animate = adaWebViewParentObtainWebviewParent.obtainFrameOptions_Animate();
        if (viewOptionsObtainFrameOptions_Animate != null) {
            updateFrameRelViewRect(viewOptionsObtainFrameOptions_Animate);
            adaWebViewParentObtainWebviewParent.setFrameOptions_Animate(null);
        }
        View viewObtainMainView = obtainMainView();
        ViewOptions viewOptions = this.mViewOptions;
        m5313a(viewObtainMainView, viewOptions.left, viewOptions.top, "onStyleChangedAnimationEnd");
        m5334k();
        m5317b();
        clearAnimInfo();
        Logger.m5244d(Logger.ANIMATION_TAG, "onStyleChangedAnimationEnd;" + adaWebViewParentObtainWebviewParent.toString());
    }

    @Override // io.dcloud.common.DHInterface.IFrameView
    public void popFromViewStack() {
        if (this.isChildOfFrameView || !this.inStack) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(this);
        this.mWindowMgr.processEvent(IMgr.MgrType.WindowMgr, 27, arrayList);
    }

    @Override // io.dcloud.common.DHInterface.IFrameView
    public void pushToViewStack() {
        if (this.isChildOfFrameView || this.inStack) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(this);
        this.mWindowMgr.processEvent(IMgr.MgrType.WindowMgr, 28, arrayList);
    }

    @Override // io.dcloud.common.DHInterface.IFrameView
    public void setNeedRender(boolean z) {
        this.f4939f = z;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameView
    public void setVisible(boolean z, boolean z2) {
        super.setVisible(z, z2);
        if (z && (getParentFrameItem() instanceof C1974c)) {
            ((C1974c) getParentFrameItem()).m5348d(this);
        }
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.adapter.p029ui.AdaFrameItem
    public void startAnimator(int i) {
        chkUseCaptureAnimation(false, hashCode(), this.mSnapshot != null);
        super.startAnimator(i);
    }

    /* JADX INFO: renamed from: t */
    void m5343t() {
        setAnimatorLinstener(this.f4958y);
    }

    public String toString() {
        AdaWebview adaWebview = this.f4950q;
        return adaWebview != null ? adaWebview.toString() : super.toString();
    }

    /* JADX INFO: renamed from: u */
    void m5344u() {
        m5343t();
    }

    /* JADX INFO: renamed from: b */
    void m5322b(ViewOptions viewOptions, AdaFrameItem adaFrameItem, AdaFrameItem adaFrameItem2, AdaFrameItem adaFrameItem3) {
        if (DeviceInfo.sDeviceSdkVer >= 11 && viewOptions.opacity != -1.0f) {
            adaFrameItem.obtainMainView().setAlpha(viewOptions.opacity);
        }
        if (viewOptions.webviewBGTransparent) {
            adaFrameItem3.setBgcolor(0);
        }
        if (viewOptions.isTabItem.booleanValue() && !PdrUtil.isEmpty(viewOptions.strTabBG)) {
            adaFrameItem.setBgcolor(PdrUtil.stringToColor(viewOptions.strTabBG));
            return;
        }
        if (viewOptions.hasBackground()) {
            adaFrameItem.setBgcolor(viewOptions.background);
        } else if (viewOptions.isTransparent()) {
            adaFrameItem2.setBgcolor(0);
            adaFrameItem3.setBgcolor(0);
            adaFrameItem.setBgcolor(0);
        }
    }

    /* JADX INFO: renamed from: q */
    public void m5340q() {
        this.f4959z = true;
        Logger.m5244d(Logger.ANIMATION_TAG, "onWillDoAnimation " + this);
        C1972a c1972a = this.f4949p;
        if (c1972a != null) {
            c1972a.f4883n.m5306a(this);
        }
        if (this.f4942i) {
            ViewOptions viewOptionsObtainFrameOptions_Animate = obtainFrameOptions_Animate();
            ViewOptions viewOptions = this.mViewOptions;
            viewOptions.opacity = viewOptionsObtainFrameOptions_Animate.opacity;
            viewOptions.background = viewOptionsObtainFrameOptions_Animate.background;
            viewOptions.strBackground = viewOptionsObtainFrameOptions_Animate.strBackground;
            m5322b(viewOptions, this, obtainWebviewParent(), (AdaFrameItem) obtainWebView());
        }
    }

    /* JADX INFO: renamed from: r */
    void m5341r() {
        C1972a c1972a = this.f4949p;
        if (c1972a != null) {
            c1972a.m5296g(this);
        }
    }

    /* JADX INFO: renamed from: s */
    public void m5342s() {
        C1972a c1972a = this.f4949p;
        if (c1972a != null) {
            c1972a.m5289d().remove(this);
        }
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.DHInterface.IFrameView
    public void transition(byte b) {
        if (this.f4952s == b && b == 2) {
            m5344u();
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5321a(boolean z) {
        boolean z2 = true;
        boolean z3 = obtainMainView().getVisibility() == 0;
        setVisible(true, false);
        m5340q();
        this.f4955v = Boolean.TRUE;
        this.f4957x = false;
        int i = obtainApp().getInt(0);
        int i2 = obtainApp().getInt(1);
        if ((i != obtainFrameOptions().width || obtainFrameOptions().height + 1 < i2) && (obtainFrameOptions().width != -1 || obtainFrameOptions().height != -1)) {
            z2 = false;
        }
        if ((z || BaseInfo.isDefaultAim) && !this.isChildOfFrameView && !z3) {
            if (z2 && PdrUtil.isEquals(getAnimOptions().mAnimType, AnimOptions.ANIM_POP_IN)) {
                C1980i.m5426a(this, 0);
            }
            if (z) {
                m5343t();
                startAnimator(0);
            } else {
                m5338o();
            }
        } else if (z && PdrUtil.isEquals(getAnimOptions().mAnimType, AnimOptions.ANIM_FADE_IN)) {
            m5343t();
            startAnimator(0);
        } else {
            m5338o();
        }
        this.f4949p.m5300i(this);
    }

    /* JADX INFO: renamed from: b */
    public void m5323b(boolean z) {
        this.f4959z = false;
        this.mAnimationStarted = true;
        Logger.m5244d(Logger.ANIMATION_TAG, "onDoneAnimation " + this);
        C1972a c1972a = this.f4949p;
        if (c1972a != null) {
            this.f4940g = null;
            if (c1972a.f4883n.m5305a() >= 1) {
                if (this.f4937A) {
                    this.f4949p.m5285b(this);
                }
                this.f4937A = true;
                if (!this.isChildOfFrameView) {
                    if (m5329f()) {
                        Logger.m5244d(Logger.ANIMATION_TAG, "on_Done_Animation 动画完后存在窗口入栈；" + this);
                        C1983l c1983l = this.mWindowMgr;
                        if (c1983l != null) {
                            c1983l.processEvent(IMgr.MgrType.WindowMgr, 28, this.f4940g);
                        }
                    }
                    if (m5328e()) {
                        Logger.m5244d(Logger.ANIMATION_TAG, "on_Done_Animation 动画完后存在窗口出栈；" + this);
                        m5314a(this.f4941h);
                    } else {
                        ICallBack iCallBack = this.f4949p.f4870a;
                        if (iCallBack != null) {
                            iCallBack.onCallBack(-1, null);
                        }
                    }
                }
            }
            this.f4949p.f4883n.m5307b(this);
            this.f4941h = null;
            if (z) {
                this.f4949p.m5301j();
            }
        }
        if (obtainApp() == null || !obtainApp().needRefreshApp()) {
            return;
        }
        obtainApp().obtainMgrData(IMgr.MgrType.FeatureMgr, 1, new Object[]{obtainWebView(), "UI", "updateAppFrameViews", null});
    }

    /* JADX INFO: renamed from: c */
    protected void m5324c() {
        View viewM5310a;
        try {
            viewM5310a = m5310a(obtainMainView());
        } catch (Exception e) {
            e.printStackTrace();
            viewM5310a = null;
        }
        if (viewM5310a != null) {
            if (viewM5310a instanceof RecyclerView) {
                ((RecyclerView) viewM5310a).scrollToPosition(0);
            } else {
                viewM5310a.scrollTo(0, 0);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: a */
    void m5320a(ViewOptions viewOptions, AdaFrameItem adaFrameItem, AdaFrameItem adaFrameItem2, AdaFrameItem adaFrameItem3) {
        this.f4954u = viewOptions;
        ((IWebview) adaFrameItem3).setScrollIndicator(viewOptions.getScrollIndicator());
        m5322b(viewOptions, adaFrameItem, adaFrameItem2, adaFrameItem3);
    }

    /* JADX INFO: renamed from: a */
    static void m5313a(View view, int i, int i2, String str) {
        if (DeviceInfo.sDeviceSdkVer <= 10) {
            view.layout(i, i2, view.getRight() + i, view.getBottom() + i2);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5314a(ArrayList<C1973b> arrayList) {
        Logger.m5244d(Logger.ANIMATION_TAG, "removeFrameViewFromViewStack DoAnimation Frame=" + this + ";Will PopFrames=" + arrayList);
        this.mWindowMgr.processEvent(IMgr.MgrType.WindowMgr, 27, arrayList);
        ICallBack iCallBack = this.f4949p.f4870a;
        if (iCallBack != null) {
            iCallBack.onCallBack(-1, null);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5319a(int i, int i2) {
        ViewGroup.LayoutParams layoutParams = obtainMainView().getLayoutParams();
        if (layoutParams == null) {
            obtainMainView().setLayoutParams(new ViewGroup.LayoutParams(i, i2));
        } else {
            layoutParams.width = i;
            layoutParams.height = i2;
        }
    }

    /* JADX INFO: renamed from: a */
    private View m5310a(View view) throws Exception {
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        if (view.canScrollVertically(-1)) {
            return view;
        }
        int i = 0;
        while (true) {
            ViewGroup viewGroup = (ViewGroup) view;
            if (i >= viewGroup.getChildCount()) {
                return null;
            }
            View viewM5310a = m5310a(viewGroup.getChildAt(i));
            if (viewM5310a != null) {
                return viewM5310a;
            }
            i++;
        }
    }
}
