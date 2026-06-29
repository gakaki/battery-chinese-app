package io.dcloud.common.core.p031ui;

import android.app.Activity;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.webkit.WebView;
import android.widget.FrameLayout;
import io.dcloud.common.DHInterface.IActivityDelegate;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.core.p031ui.keyboard.DCEditText;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import java.lang.ref.SoftReference;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class DCKeyboardManager {
    public static String SOFT_INPUT_MODE_ADJUST_NOTHING = "nothing";
    public static String SOFT_INPUT_MODE_ADJUST_PAN = "adjustPan";
    public static String SOFT_INPUT_MODE_ADJUST_RESIZE = "adjustResize";
    public static DCKeyboardManager instance;
    private Runnable keyBoardHideRunnable;
    private Runnable keyBoardShowRunnable;
    private View mContentView;
    private C1972a mDHAppRoot;
    private Handler mHandler;
    String mInputMode;
    private ViewTreeObserver.OnGlobalLayoutListener mLayoutChangeListener;
    private View mRootContentView;
    int rootViewVisibleHeight;
    private final String TAG = "DCKeyboardManager";
    private float mFocusTop = 0.0f;
    private boolean isNativeFocus = false;
    private View mNativeView = null;
    private String mFrontInputType = "text";
    private String mActivitySoftInputMode = "";
    int mOrientation = -100;
    private boolean isAdjust = true;
    private IFrameView mInputRootFrame = null;
    boolean isAdministration = false;
    private boolean isAllScreen = false;
    private SoftReference<Activity> mSoftAc = null;
    private float mHtmlInputFT = -1.0f;
    boolean isNativeUpDate = false;
    float mNaiveCursorSpacing = 0.0f;
    String EVENTS_DOCUMENT_KEYBOARD = "javascript:(function(){if(!((window.__html5plus__&&__html5plus__.isReady)?__html5plus__:(navigator.plus&&navigator.plus.isReady)?navigator.plus:window.plus)){window.__load__plus__&&window.__load__plus__();}var e = document.createEvent('HTMLEvents');var evt = '%s';e.initEvent(evt, false, true); e.height = %d;/*console.log('dispatch ' + evt + ' event');*/document.dispatchEvent(e);})();";

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.DCKeyboardManager$a */
    class ViewTreeObserverOnGlobalLayoutListenerC1962a implements ViewTreeObserver.OnGlobalLayoutListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Activity f4846a;

        /* JADX INFO: renamed from: io.dcloud.common.core.ui.DCKeyboardManager$a$a */
        class a implements Runnable {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ int f4848a;

            a(int i) {
                this.f4848a = i;
            }

            @Override // java.lang.Runnable
            public void run() {
                DCKeyboardManager.this.onKeyboardChanged(this.f4848a, true);
                AndroidResources.sIMEAlive = true;
                DeviceInfo.isIMEShow = true;
                DeviceInfo.sInputMethodHeight = Math.abs(this.f4848a);
            }
        }

        /* JADX INFO: renamed from: io.dcloud.common.core.ui.DCKeyboardManager$a$b */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                DCKeyboardManager.this.onKeyboardChanged(-1, AndroidResources.sIMEAlive);
                if (DCKeyboardManager.this.mDHAppRoot != null) {
                    DCKeyboardManager.this.mDHAppRoot.m5297h();
                }
                AndroidResources.sIMEAlive = false;
                DeviceInfo.isIMEShow = false;
            }
        }

        ViewTreeObserverOnGlobalLayoutListenerC1962a(Activity activity) {
            this.f4846a = activity;
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: a */
        public /* synthetic */ void m5259a(Activity activity) {
            int i;
            int height = DCKeyboardManager.this.mRootContentView.getHeight();
            int height2 = ((FrameLayout) DCKeyboardManager.this.mRootContentView).getChildAt(0).getHeight();
            DCKeyboardManager dCKeyboardManager = DCKeyboardManager.this;
            if (dCKeyboardManager.rootViewVisibleHeight == 0) {
                dCKeyboardManager.rootViewVisibleHeight = height;
                return;
            }
            boolean zIsFullScreen = PdrUtil.isFullScreen(activity);
            Rect rect = new Rect();
            DCKeyboardManager.this.mContentView.getWindowVisibleDisplayFrame(rect);
            int iHeight = rect.height();
            if (!zIsFullScreen && (i = DeviceInfo.sStatusBarHeight + iHeight) <= height2) {
                iHeight = i;
            }
            int i2 = DCKeyboardManager.this.isAllScreen ? height / 6 : height / 5;
            DCKeyboardManager dCKeyboardManager2 = DCKeyboardManager.this;
            if (dCKeyboardManager2.rootViewVisibleHeight == iHeight) {
                return;
            }
            int i3 = height2 - iHeight;
            try {
                if (i3 > i2) {
                    if (dCKeyboardManager2.keyBoardShowRunnable != null) {
                        DCKeyboardManager.this.mHandler.removeCallbacks(DCKeyboardManager.this.keyBoardShowRunnable);
                    }
                    DCKeyboardManager.this.keyBoardShowRunnable = new a(i3);
                    DCKeyboardManager.this.mHandler.post(DCKeyboardManager.this.keyBoardShowRunnable);
                } else {
                    if (dCKeyboardManager2.keyBoardHideRunnable != null) {
                        DCKeyboardManager.this.mHandler.removeCallbacks(DCKeyboardManager.this.keyBoardHideRunnable);
                    }
                    DCKeyboardManager.this.keyBoardHideRunnable = new b();
                    DCKeyboardManager.this.mHandler.post(DCKeyboardManager.this.keyBoardHideRunnable);
                }
                DCKeyboardManager.this.rootViewVisibleHeight = iHeight;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            if (DCKeyboardManager.this.mContentView == null) {
                return;
            }
            View view = DCKeyboardManager.this.mContentView;
            final Activity activity = this.f4846a;
            view.post(new Runnable() { // from class: io.dcloud.common.core.ui.DCKeyboardManager$a$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m5259a(activity);
                }
            });
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.DCKeyboardManager$b */
    class RunnableC1963b implements Runnable {
        RunnableC1963b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            DCKeyboardManager.this.onKeyboardChanged(DCKeyboardManager.this.getKeyBoardHeight(), true);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.DCKeyboardManager$c */
    class RunnableC1964c implements Runnable {
        RunnableC1964c() {
        }

        @Override // java.lang.Runnable
        public void run() {
            DCKeyboardManager.this.onKeyboardChanged(DCKeyboardManager.this.getKeyBoardHeight(), true);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.DCKeyboardManager$d */
    class RunnableC1965d implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f4853a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ AdaFrameView f4854b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ View f4855c;

        RunnableC1965d(String str, AdaFrameView adaFrameView, View view) {
            this.f4853a = str;
            this.f4854b = adaFrameView;
            this.f4855c = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.f4853a.equals(DCKeyboardManager.SOFT_INPUT_MODE_ADJUST_PAN)) {
                AdaFrameView adaFrameView = this.f4854b;
                int i = adaFrameView != null ? adaFrameView.obtainFrameOptions().top : 0;
                View view = this.f4855c;
                if (view != null) {
                    view.setTranslationY(i);
                }
            }
            ViewGroup.LayoutParams layoutParams = DCKeyboardManager.this.mContentView.getLayoutParams();
            layoutParams.height = -1;
            layoutParams.width = -1;
            DCKeyboardManager.this.mContentView.setLayoutParams(layoutParams);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.DCKeyboardManager$e */
    class RunnableC1966e implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ int f4857a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ View f4858b;

        RunnableC1966e(int i, View view) {
            this.f4857a = i;
            this.f4858b = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f4858b.setTranslationY(this.f4857a - DCKeyboardManager.this.mFocusTop);
        }
    }

    private void fireKeyboardEvent(IFrameView iFrameView, int i) {
        if (!iFrameView.obtainWebView().isUniWebView()) {
            iFrameView.obtainWebView().loadUrl(StringUtil.format(this.EVENTS_DOCUMENT_KEYBOARD, "keyboardchange", Integer.valueOf((int) (i / iFrameView.obtainWebView().getScale()))));
        }
        if (BaseInfo.isUniAppAppid(iFrameView.obtainApp())) {
            iFrameView.obtainWindowMgr().processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iFrameView.obtainApp(), "weex,io.dcloud.feature.weex.WeexFeature", "onKeyboardHeightChange", new Object[]{"__uniapp__service", Integer.valueOf(i)}});
        }
    }

    private String getActivityInput(Activity activity) {
        int i = activity.getWindow().getAttributes().softInputMode;
        if (i == 16) {
            return SOFT_INPUT_MODE_ADJUST_RESIZE;
        }
        if (i == 32) {
            return SOFT_INPUT_MODE_ADJUST_PAN;
        }
        if (i == 48) {
            return SOFT_INPUT_MODE_ADJUST_NOTHING;
        }
        String metaValue = AndroidResources.getMetaValue("DCLOUD_INPUT_MODE");
        return !TextUtils.isEmpty(metaValue) ? metaValue : SOFT_INPUT_MODE_ADJUST_RESIZE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getKeyBoardHeight() {
        SoftReference<Activity> softReference;
        int i;
        if (this.mContentView == null || (softReference = this.mSoftAc) == null || softReference.get() == null) {
            return 0;
        }
        boolean zIsFullScreen = PdrUtil.isFullScreen(this.mSoftAc.get());
        Rect rect = new Rect();
        this.mContentView.getWindowVisibleDisplayFrame(rect);
        int iHeight = rect.height();
        int height = ((FrameLayout) this.mRootContentView).getChildAt(0).getHeight();
        if (!zIsFullScreen && (i = DeviceInfo.sStatusBarHeight + iHeight) <= height) {
            iHeight = i;
        }
        return height - iHeight;
    }

    private static View getScrollView(View view) {
        if (view instanceof ViewGroup) {
            try {
                if (view.canScrollVertically(1)) {
                    return view;
                }
                for (int i = 0; i < ((ViewGroup) view).getChildCount(); i++) {
                    View scrollView = getScrollView(((ViewGroup) view).getChildAt(i));
                    if (scrollView != null) {
                        return scrollView;
                    }
                }
            } catch (Exception unused) {
            }
        }
        return null;
    }

    private void keyboardShow(View view, int i, String str, boolean z) {
        if (str.equals(SOFT_INPUT_MODE_ADJUST_NOTHING) || !this.isAdjust || DeviceInfo.isIMEShow) {
            return;
        }
        int height = this.mContentView.getHeight();
        if (str.equals(SOFT_INPUT_MODE_ADJUST_RESIZE)) {
            ViewGroup.LayoutParams layoutParams = this.mContentView.getLayoutParams();
            layoutParams.height = height - i;
            this.mContentView.setLayoutParams(layoutParams);
        } else {
            int i2 = height - i;
            if (!z) {
                this.mFocusTop = this.mHtmlInputFT;
            }
            if (i2 < this.mFocusTop - (DeviceInfo.isIMEShow ? 0.0f - view.getTranslationY() : 0.0f)) {
                this.mContentView.post(new RunnableC1966e(i2, view));
            }
        }
    }

    public String getFrontInputType() {
        return this.mFrontInputType;
    }

    public View getNativeInput() {
        return this.mNativeView;
    }

    public boolean isTakeOver() {
        String frameSoftInputMode = getInstance().getFrameSoftInputMode();
        if (frameSoftInputMode != null) {
            return SOFT_INPUT_MODE_ADJUST_PAN.equals(frameSoftInputMode) || SOFT_INPUT_MODE_ADJUST_NOTHING.equals(frameSoftInputMode);
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void onCreate(Activity activity) {
        this.mActivitySoftInputMode = getActivityInput(activity);
        this.isAdministration = true;
        this.mSoftAc = new SoftReference<>(activity);
        this.mHandler = new Handler(Looper.getMainLooper());
        this.mOrientation = activity.getResources().getConfiguration().orientation;
        this.mRootContentView = activity.getWindow().getDecorView();
        IActivityHandler iActivityHandler = DCloudAdapterUtil.getIActivityHandler(activity);
        if (iActivityHandler != null) {
            this.mContentView = iActivityHandler.obtainActivityContentView();
        } else if (activity instanceof IActivityDelegate) {
            this.mContentView = ((IActivityDelegate) activity).obtainActivityContentView();
        }
        this.isAllScreen = PdrUtil.isAllScreenDevice(activity);
        DeviceInfo.updateStatusBarHeight(activity);
        this.mLayoutChangeListener = new ViewTreeObserverOnGlobalLayoutListenerC1962a(activity);
    }

    public void setAdjust(boolean z) {
        this.isAdjust = z;
    }

    public void setContentView(IActivityHandler iActivityHandler) {
        if (iActivityHandler != null) {
            this.mContentView = iActivityHandler.obtainActivityContentView();
        }
    }

    public void setFrontInputType(String str) {
        this.mFrontInputType = str;
    }

    public void setNativeInput(View view, float f) {
        this.mNativeView = view;
        this.mNaiveCursorSpacing = f;
        this.isNativeUpDate = true;
    }

    public static DCKeyboardManager getInstance() {
        if (instance == null) {
            instance = new DCKeyboardManager();
        }
        return instance;
    }

    public String getFrameSoftInputMode() {
        C1972a c1972a = this.mDHAppRoot;
        if (c1972a != null) {
            return c1972a.m5299i().obtainFrameOptions().softinputMode;
        }
        return null;
    }

    public void setHTMLInputRect(IWebview iWebview, String str) {
        try {
            if (this.isAdjust) {
                IFrameView iFrameViewObtainFrameView = iWebview.obtainFrameView();
                this.mInputRootFrame = iFrameViewObtainFrameView;
                if (iFrameViewObtainFrameView == null) {
                    return;
                }
                iFrameViewObtainFrameView.obtainWebView().obtainWindowView().getLocationOnScreen(new int[2]);
                JSONObject jSONObject = new JSONObject(str);
                JSONObject jSONObject2 = jSONObject.getJSONObject("position");
                String strOptString = jSONObject.optString("mode");
                this.mInputMode = strOptString;
                if (strOptString.equals(SOFT_INPUT_MODE_ADJUST_NOTHING)) {
                    return;
                }
                float f = PdrUtil.parseFloat(jSONObject2.optString("top"), 0.0f, 0.0f, iWebview.getScale()) + PdrUtil.parseFloat(jSONObject2.optString("height"), 0.0f, 0.0f, iWebview.getScale()) + r2[1];
                this.mHtmlInputFT = f;
                this.mFocusTop = f;
                if (DeviceInfo.isIMEShow) {
                    Runnable runnable = this.keyBoardShowRunnable;
                    if (runnable != null) {
                        this.mHandler.removeCallbacks(runnable);
                    }
                    RunnableC1963b runnableC1963b = new RunnableC1963b();
                    this.keyBoardShowRunnable = runnableC1963b;
                    this.mHandler.post(runnableC1963b);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            this.mInputMode = null;
            this.mFocusTop = 0.0f;
            this.mHtmlInputFT = 0.0f;
        }
    }

    private void keyboardHide(AdaFrameView adaFrameView, View view, String str) {
        if (this.isAdjust) {
            this.mFocusTop = 0.0f;
            this.mContentView.post(new RunnableC1965d(str, adaFrameView, view));
        }
    }

    public void dhAppRootIsReady(C1972a c1972a) {
        if (this.isAdministration) {
            this.mDHAppRoot = c1972a;
            this.mContentView.getViewTreeObserver().addOnGlobalLayoutListener(this.mLayoutChangeListener);
        }
    }

    public void onStop() {
        if (this.isAdministration) {
            this.mRootContentView.getViewTreeObserver().removeOnGlobalLayoutListener(this.mLayoutChangeListener);
        }
    }

    public void onKeyboardChanged(int i, boolean z) {
        C1973b c1973bM5299i;
        View viewObtainMainView;
        View view;
        if (this.isAdjust && this.mDHAppRoot != null && this.mActivitySoftInputMode.equals(SOFT_INPUT_MODE_ADJUST_RESIZE) && (c1973bM5299i = this.mDHAppRoot.m5299i()) != null) {
            if (TextUtils.isEmpty(this.mInputMode)) {
                this.mInputMode = getFrameSoftInputMode();
            }
            if (z) {
                IFrameView iFrameView = this.mInputRootFrame;
                if (iFrameView != null && iFrameView.obtainWebView() != null) {
                    fireKeyboardEvent(this.mInputRootFrame, i);
                } else if (c1973bM5299i.obtainWebView() != null) {
                    fireKeyboardEvent(c1973bM5299i, i);
                }
            }
            if (i > 1 && this.mInputMode.equals(SOFT_INPUT_MODE_ADJUST_NOTHING)) {
                View view2 = this.mNativeView;
                if (view2 == null || !(view2 instanceof DCEditText) || ((DCEditText) view2).getKeyboardHeightChangeListener() == null) {
                    return;
                }
                ((DCEditText) this.mNativeView).getKeyboardHeightChangeListener().onChange(true, i);
                return;
            }
            int height = this.mContentView.getHeight();
            IFrameView iFrameView2 = this.mInputRootFrame;
            if (iFrameView2 != null) {
                if (iFrameView2.obtainWebView() == null) {
                    this.mInputRootFrame = null;
                    return;
                }
                viewObtainMainView = this.mInputRootFrame.obtainWebView().obtainWindowView();
            } else {
                viewObtainMainView = c1973bM5299i.getChilds().size() > 1 ? c1973bM5299i.obtainMainView() : c1973bM5299i.obtainWebView().obtainWindowView();
            }
            try {
                if (i <= 0) {
                    View view3 = this.mNativeView;
                    if ((view3 instanceof DCEditText) && ((DCEditText) view3).getKeyboardHeightChangeListener() != null) {
                        ((DCEditText) this.mNativeView).getKeyboardHeightChangeListener().onChange(false, i);
                    }
                    if (this.mInputRootFrame != null || c1973bM5299i.getChilds().size() <= 1) {
                        c1973bM5299i = null;
                    }
                    keyboardHide(c1973bM5299i, viewObtainMainView, this.mInputMode);
                    this.isNativeUpDate = true;
                    return;
                }
                if (this.isNativeFocus && (view = this.mNativeView) != null) {
                    if (this.isNativeUpDate) {
                        view.getLocationOnScreen(new int[2]);
                        float height2 = r5[1] + this.mNativeView.getHeight() + this.mNaiveCursorSpacing;
                        this.mFocusTop = height2;
                        float f = height;
                        if (height2 > f) {
                            int i2 = (int) (height2 - f);
                            View scrollView = getScrollView(viewObtainMainView);
                            if (scrollView != null) {
                                scrollView.scrollBy(0, i2);
                            }
                            this.mFocusTop = f;
                        }
                        this.isNativeUpDate = false;
                    }
                    View view4 = this.mNativeView;
                    if ((view4 instanceof DCEditText) && ((DCEditText) view4).getKeyboardHeightChangeListener() != null) {
                        ((DCEditText) this.mNativeView).getKeyboardHeightChangeListener().onChange(true, i);
                    }
                    keyboardShow(viewObtainMainView, i, this.mInputMode, true);
                    return;
                }
                this.mNativeView = null;
                this.isNativeUpDate = true;
                if (this.mInputMode.equals(SOFT_INPUT_MODE_ADJUST_PAN)) {
                    float f2 = this.mHtmlInputFT;
                    float f3 = height;
                    if (f2 > f3) {
                        int i3 = (int) (f2 - f3);
                        if (viewObtainMainView instanceof WebView) {
                            viewObtainMainView.scrollBy(0, i3);
                        }
                        this.mHtmlInputFT = f3;
                    }
                }
                keyboardShow(viewObtainMainView, i, this.mInputMode, false);
            } catch (Exception unused) {
                this.mInputMode = null;
                this.mNativeView = null;
            }
        }
    }

    public void nativeEditTextFocus(String str, View view, boolean z, String str2, float f) {
        this.isNativeFocus = z;
        this.isNativeUpDate = true;
        this.mInputRootFrame = null;
        this.mInputMode = str2;
        if (z) {
            this.mNativeView = view;
            this.mNaiveCursorSpacing = f;
            if (this.mDHAppRoot != null && !TextUtils.isEmpty(str)) {
                C1973b c1973bM5299i = this.mDHAppRoot.m5299i();
                if (c1973bM5299i == null) {
                    return;
                }
                Object objProcessEvent = c1973bM5299i.obtainWindowMgr().processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{c1973bM5299i.obtainApp(), "weex,io.dcloud.feature.weex.WeexFeature", "findWebviewByInstanceId", new Object[]{str}});
                if (objProcessEvent != null && (objProcessEvent instanceof IWebview)) {
                    this.mInputRootFrame = ((IWebview) objProcessEvent).obtainFrameView();
                }
            }
            if (!str2.equals(SOFT_INPUT_MODE_ADJUST_NOTHING) && DeviceInfo.isIMEShow) {
                Runnable runnable = this.keyBoardShowRunnable;
                if (runnable != null) {
                    this.mHandler.removeCallbacks(runnable);
                }
                RunnableC1964c runnableC1964c = new RunnableC1964c();
                this.keyBoardShowRunnable = runnableC1964c;
                this.mHandler.post(runnableC1964c);
            }
        }
    }
}
