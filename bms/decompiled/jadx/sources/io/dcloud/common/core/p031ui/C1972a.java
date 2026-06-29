package io.dcloud.common.core.p031ui;

import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Region;
import android.text.TextUtils;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import com.dcloud.android.graphics.Region;
import com.dcloud.android.widget.AbsoluteLayout;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.C1849a;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.FeatureMessageDispatcher;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IOnCreateSplashView;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebAppRootView;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaContainerFrameItem;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.p029ui.AdaUniWebView;
import io.dcloud.common.adapter.p029ui.AdaWebview;
import io.dcloud.common.adapter.p029ui.CustomeizedInputConnection;
import io.dcloud.common.adapter.p029ui.DHImageView;
import io.dcloud.common.adapter.p029ui.RecordView;
import io.dcloud.common.adapter.p029ui.WebParentView;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.AnimOptions;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.EventActionInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.adapter.util.ViewOptions;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.core.permission.PermissionControler;
import io.dcloud.common.p033ui.C2004c;
import io.dcloud.common.p033ui.blur.AppEventForBlurManager;
import io.dcloud.common.p033ui.blur.DCBlurDraweeView;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.AppStatus;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.TestUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Stack;
import java.util.Vector;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.a */
/* JADX INFO: loaded from: classes2.dex */
class C1972a extends AdaContainerFrameItem implements ISysEventListener, IWebAppRootView {

    /* JADX INFO: renamed from: A */
    protected String f4867A;

    /* JADX INFO: renamed from: B */
    protected String f4868B;

    /* JADX INFO: renamed from: C */
    private DHImageView f4869C;

    /* JADX INFO: renamed from: a */
    ICallBack f4870a;

    /* JADX INFO: renamed from: b */
    private Stack<C1973b> f4871b;

    /* JADX INFO: renamed from: c */
    private ArrayList<C1973b> f4872c;

    /* JADX INFO: renamed from: d */
    C1973b f4873d;

    /* JADX INFO: renamed from: e */
    C1973b f4874e;

    /* JADX INFO: renamed from: f */
    C1973b f4875f;

    /* JADX INFO: renamed from: g */
    C1973b f4876g;

    /* JADX INFO: renamed from: h */
    boolean f4877h;

    /* JADX INFO: renamed from: i */
    String f4878i;

    /* JADX INFO: renamed from: j */
    IApp f4879j;

    /* JADX INFO: renamed from: k */
    public boolean f4880k;

    /* JADX INFO: renamed from: l */
    private final int f4881l;

    /* JADX INFO: renamed from: m */
    IActivityHandler f4882m;

    /* JADX INFO: renamed from: n */
    k f4883n;

    /* JADX INFO: renamed from: o */
    ICallBack f4884o;

    /* JADX INFO: renamed from: p */
    long f4885p;

    /* JADX INFO: renamed from: q */
    boolean f4886q;

    /* JADX INFO: renamed from: r */
    boolean f4887r;

    /* JADX INFO: renamed from: s */
    private boolean f4888s;

    /* JADX INFO: renamed from: t */
    int f4889t;

    /* JADX INFO: renamed from: u */
    private boolean f4890u;

    /* JADX INFO: renamed from: v */
    private ArrayList<ICallBack> f4891v;

    /* JADX INFO: renamed from: w */
    m f4892w;

    /* JADX INFO: renamed from: x */
    private n f4893x;

    /* JADX INFO: renamed from: y */
    private o f4894y;

    /* JADX INFO: renamed from: z */
    protected byte f4895z;

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$a */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f4896a;

        static {
            int[] iArr = new int[ISysEventListener.SysEventType.values().length];
            f4896a = iArr;
            try {
                iArr[ISysEventListener.SysEventType.onPause.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onResume.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onSimStateChanged.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onDeviceNetChanged.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onNewIntent.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onConfigurationChanged.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onKeyboardShow.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onKeyboardHide.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onWebAppBackground.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onWebAppForeground.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onWebAppTrimMemory.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f4896a[ISysEventListener.SysEventType.onSplashclosed.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$b */
    class b implements ICallBack {
        b() {
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            C1973b c1973bM5299i;
            String strValueOf = String.valueOf(obj);
            if (TextUtils.isEmpty(strValueOf) || !strValueOf.equals("com.huawei.intent.action.CLICK_STATUSBAR") || C1972a.this.obtainMainView().getParent() == null || (c1973bM5299i = C1972a.this.m5299i()) == null) {
                return null;
            }
            c1973bM5299i.m5324c();
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$c */
    class c implements MessageHandler.IMessages {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f4898a;

        c(C1973b c1973b) {
            this.f4898a = c1973b;
        }

        @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
        public void execute(Object obj) {
            if (C1972a.this.f4871b == null || this.f4898a == null) {
                return;
            }
            Logger.m5243d("DHAppRootView.popFrameView frame" + this.f4898a);
            C1972a.this.f4871b.remove(this.f4898a);
            C1972a.this.m5278a(this.f4898a);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$d */
    class d implements MessageHandler.IMessages {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ ArrayList f4900a;

        d(ArrayList arrayList) {
            this.f4900a = arrayList;
        }

        @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
        public void execute(Object obj) {
            try {
                if (C1972a.this.f4871b != null) {
                    for (int size = C1972a.this.f4871b.size() - 1; size >= 0; size--) {
                        C1973b c1973b = (C1973b) C1972a.this.f4871b.get(size);
                        if (!this.f4900a.contains(c1973b)) {
                            C1983l c1983l = c1973b.mWindowMgr;
                            if (c1983l != null) {
                                c1983l.processEvent(IMgr.MgrType.WindowMgr, 22, c1973b);
                            }
                            c1973b.f4946m = true;
                        }
                    }
                }
            } catch (Exception e) {
                Logger.m5254w("DHAppRootView onConfigurationChanged", e);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$e */
    class e implements Runnable {
        e() {
        }

        @Override // java.lang.Runnable
        public void run() {
            IActivityHandler iActivityHandler = C1972a.this.f4882m;
            if (iActivityHandler != null) {
                iActivityHandler.showSplashWaiting();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$f */
    class f implements MessageHandler.IMessages {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ boolean f4903a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ C1972a f4904b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ int f4905c;

        f(boolean z, C1972a c1972a, int i) {
            this.f4903a = z;
            this.f4904b = c1972a;
            this.f4905c = i;
        }

        @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
        public void execute(Object obj) {
            Logger.m5244d("approotview", "closeSplashScreen1;autoClose=" + this.f4903a + ";mAppid" + C1972a.this.f4878i);
            C1972a.this.m5276a(this.f4904b, this.f4905c);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$g */
    class g implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1972a f4907a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ int f4908b;

        g(C1972a c1972a, int i) {
            this.f4907a = c1972a;
            this.f4908b = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            C1972a.this.f4888s = false;
            C1972a.this.m5276a(this.f4907a, this.f4908b);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$h */
    class h implements ICallBack {
        h() {
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            IApp iApp;
            C1972a.this.f4879j.onSplashClosed();
            C1972a c1972a = C1972a.this;
            if (!c1972a.f4886q || (iApp = c1972a.f4879j) == null) {
                c1972a.f4887r = true;
                return null;
            }
            iApp.callSysEventListener(ISysEventListener.SysEventType.onSplashclosed, this);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$i */
    class i implements ViewTreeObserver.OnGlobalLayoutListener {
        i() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            View viewObtainMainView = C1972a.this.obtainMainView();
            C1972a.this.onRootViewGlobalLayout(viewObtainMainView);
            if (viewObtainMainView == null || DeviceInfo.sDeviceSdkVer < 16 || viewObtainMainView.getViewTreeObserver() == null) {
                return;
            }
            viewObtainMainView.getViewTreeObserver().removeOnGlobalLayoutListener(this);
            viewObtainMainView.getViewTreeObserver().addOnGlobalLayoutListener(this);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$j */
    class j implements MessageHandler.IMessages {
        j() {
        }

        @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
        public void execute(Object obj) {
            Iterator it = C1972a.this.f4891v.iterator();
            while (it.hasNext()) {
                ((ICallBack) it.next()).onCallBack(-1, null);
            }
            C1972a.this.f4891v.clear();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$k */
    class k {

        /* JADX INFO: renamed from: a */
        int f4913a = 0;

        /* JADX INFO: renamed from: b */
        Vector<C1973b> f4914b = new Vector<>();

        /* JADX INFO: renamed from: c */
        private boolean f4915c = false;

        k() {
        }

        /* JADX INFO: renamed from: a */
        int m5305a() {
            return this.f4913a;
        }

        /* JADX INFO: renamed from: a */
        void m5306a(C1973b c1973b) {
            this.f4914b.add(c1973b);
            int i = this.f4913a + 1;
            this.f4913a = i;
            if (i > 1) {
                this.f4915c = true;
            } else {
                this.f4913a = 1;
                this.f4915c = false;
            }
        }

        /* JADX INFO: renamed from: b */
        void m5307b(C1973b c1973b) {
            this.f4914b.remove(c1973b);
            this.f4913a--;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$l */
    class l extends C1982k {

        /* JADX INFO: renamed from: A */
        c f4917A;

        /* JADX INFO: renamed from: u */
        Paint f4919u;

        /* JADX INFO: renamed from: v */
        int f4920v;

        /* JADX INFO: renamed from: w */
        int f4921w;

        /* JADX INFO: renamed from: x */
        int f4922x;

        /* JADX INFO: renamed from: y */
        int f4923y;

        /* JADX INFO: renamed from: z */
        String f4924z;

        /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$l$a */
        class a implements ICallBack {
            a() {
            }

            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                l.this.f5093m.m5288c();
                C1972a.this.f4870a = null;
                return null;
            }
        }

        /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$l$b */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (C1972a.this.f4872c != null) {
                    for (C1973b c1973b : C1972a.this.f4872c) {
                        if (!c1973b.isChildOfFrameView) {
                            c1973b.resize();
                        }
                    }
                }
            }
        }

        @Override // android.view.ViewGroup, android.view.View
        public void dispatchConfigurationChanged(Configuration configuration) {
            super.dispatchConfigurationChanged(configuration);
            if (!BaseInfo.sDoingAnimation) {
                this.f5093m.m5288c();
            } else {
                C1972a.this.f4870a = new a();
            }
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void dispatchDraw(Canvas canvas) {
            super.dispatchDraw(canvas);
            if (C1972a.this.f4879j.getMaskLayerCount() <= 0) {
                this.f4917A.f4928b = false;
                return;
            }
            c cVar = this.f4917A;
            if (!cVar.f4928b) {
                cVar.f4928b = true;
                cVar.run();
            }
            canvas.drawColor(-2013265920);
            canvas.drawText(this.f4924z, this.f4922x, this.f4923y, this.f4919u);
            int i = this.f4917A.f4927a;
            if (i == 1) {
                canvas.drawText(Operators.DOT_STR, this.f4922x + this.f4920v, this.f4923y, this.f4919u);
            } else if (i == 2) {
                canvas.drawText(PdrUtil.FILE_PATH_ENTRY_BACK, this.f4922x + this.f4920v, this.f4923y, this.f4919u);
            } else if (i == 3) {
                canvas.drawText("...", this.f4922x + this.f4920v, this.f4923y, this.f4919u);
            }
        }

        @Override // android.view.ViewGroup, android.view.View
        public boolean dispatchTouchEvent(MotionEvent motionEvent) {
            if (C1972a.this.f4879j.getMaskLayerCount() > 0) {
                return true;
            }
            return super.dispatchTouchEvent(motionEvent);
        }

        @Override // android.view.View
        protected void onConfigurationChanged(Configuration configuration) {
            super.onConfigurationChanged(configuration);
            ((AdaFrameItem) C1972a.this).mViewOptions.onScreenChanged();
            PlatformUtil.RESET_H_W();
        }

        @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
        protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
            super.onLayout(z, i, i2, i3, i4);
        }

        @Override // android.widget.FrameLayout, android.view.View
        protected void onMeasure(int i, int i2) {
            super.onMeasure(i, i2);
            this.f4922x = ((C1972a.this.f4879j.getInt(0) - this.f4920v) - this.f4921w) / 2;
            double d = C1972a.this.f4879j.getInt(2);
            Double.isNaN(d);
            this.f4923y = (int) (d * 0.8d);
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            super.onSizeChanged(i, i2, i3, i4);
            if (AdaWebview.sCustomeizedInputConnection != null && i2 != 0 && i4 != 0) {
                int i5 = getResources().getDisplayMetrics().heightPixels;
                int i6 = getResources().getDisplayMetrics().heightPixels / 4;
                if (Math.abs(i2 - i5) > i6 || Math.abs(i2 - i4) > i6) {
                    if (i2 <= i4 || Math.abs(i2 - i4) <= i6) {
                        AdaWebview.sCustomeizedInputConnection.showRecordView(i2, true);
                    } else {
                        AdaWebview.sCustomeizedInputConnection.closeRecordView();
                    }
                }
            }
            C1972a.this.f4879j.updateScreenInfo(6);
            C1972a.this.f4879j.callSysEventListener(ISysEventListener.SysEventType.onSizeChanged, new int[]{i, i2, i3, i4});
            ((AdaFrameItem) C1972a.this).mViewOptions.onScreenChanged(i, i2);
            post(new b());
        }

        /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$l$c */
        class c implements Runnable {

            /* JADX INFO: renamed from: a */
            int f4927a = 0;

            /* JADX INFO: renamed from: b */
            boolean f4928b = false;

            c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (!this.f4928b) {
                    this.f4927a = 0;
                    return;
                }
                this.f4927a++;
                l.this.invalidate();
                this.f4927a %= 4;
                l.this.postDelayed(this, 500L);
            }
        }

        public l(Context context, C1972a c1972a) {
            super(context, c1972a);
            this.f4919u = new Paint();
            this.f4924z = "";
            this.f4917A = new c();
            Double.isNaN(DeviceInfo.DEFAULT_FONT_SIZE * DeviceInfo.sDensity);
            this.f4919u.setColor(-13421773);
            this.f4919u.setTextSize((int) (r0 * 1.2d));
            setTag("AppRootView");
            String string = context.getString(C1853R.string.dcloud_common_in_the_buffer);
            this.f4924z = string;
            this.f4920v = (int) this.f4919u.measureText(string);
            this.f4921w = (int) this.f4919u.measureText("...");
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$m */
    class m implements Runnable {
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$n */
    class n implements Comparator<C1973b> {
        n() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(C1973b c1973b, C1973b c1973b2) {
            if (c1973b.getFrameType() == 3) {
                return 1;
            }
            if (c1973b2.getFrameType() == 3) {
                return -1;
            }
            int i = c1973b.mZIndex - c1973b2.mZIndex;
            return i == 0 ? c1973b.lastShowTime > c1973b2.lastShowTime ? 1 : -1 : i;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.a$o */
    class o implements Comparator<AdaFrameItem> {
        o() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(AdaFrameItem adaFrameItem, AdaFrameItem adaFrameItem2) {
            boolean z = adaFrameItem instanceof IFrameView;
            if (z && ((IFrameView) adaFrameItem).getFrameType() == 3) {
                return 1;
            }
            if (z && ((IFrameView) adaFrameItem).getFrameType() == 3) {
                return -1;
            }
            int i = adaFrameItem.mZIndex - adaFrameItem2.mZIndex;
            return i == 0 ? adaFrameItem.lastShowTime > adaFrameItem2.lastShowTime ? 1 : -1 : i;
        }
    }

    public C1972a(Context context, IApp iApp, C1973b c1973b) {
        super(context);
        this.f4870a = null;
        this.f4871b = null;
        this.f4872c = null;
        this.f4873d = null;
        this.f4874e = null;
        this.f4875f = null;
        this.f4876g = null;
        this.f4877h = true;
        this.f4878i = null;
        this.f4879j = null;
        this.f4880k = false;
        this.f4881l = 2;
        this.f4883n = new k();
        this.f4884o = new b();
        this.f4885p = System.currentTimeMillis();
        this.f4886q = false;
        this.f4887r = false;
        this.f4888s = false;
        this.f4889t = 0;
        this.f4890u = true;
        this.f4891v = new ArrayList<>();
        this.f4893x = new n();
        this.f4894y = new o();
        this.f4869C = null;
        this.f4886q = BaseInfo.sRuntimeMode != null;
        this.f4879j = iApp;
        this.f4882m = DCloudAdapterUtil.getIActivityHandler(iApp.getActivity());
        this.f4878i = iApp.obtainAppId();
        setMainView(new l(context, this));
        this.f4871b = new Stack<>();
        this.f4872c = new ArrayList<>();
        iApp.setWebAppRootView(this);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onPause);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onResume);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onDeviceNetChanged);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onNewIntent);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onConfigurationChanged);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onSimStateChanged);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onKeyboardShow);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onWebAppBackground);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onWebAppForeground);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onKeyboardHide);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onWebAppTrimMemory);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onSplashclosed);
        if (PermissionControler.checkPermission(this.f4878i, IFeature.F_DEVICE.toLowerCase(Locale.ENGLISH))) {
            String bundleData = C1955SP.getBundleData(context, BaseInfo.PDR, "last_notify_net_type");
            String netWorkType = DeviceInfo.getNetWorkType(context);
            if (!PdrUtil.isEquals(bundleData, netWorkType)) {
                Logger.m5244d("NetCheckReceiver", "netchange last_net_type:" + bundleData + ";cur_net_type:" + netWorkType);
                C1955SP.setBundleData(context, BaseInfo.PDR, "last_notify_net_type", netWorkType);
            }
        }
        this.f4882m.addClickStatusbarCallBack(this.f4884o);
    }

    /* JADX INFO: renamed from: a */
    private void m5261a(View view) {
    }

    /* JADX INFO: renamed from: d */
    ArrayList<C1973b> m5289d() {
        return this.f4872c;
    }

    @Override // io.dcloud.common.DHInterface.IWebAppRootView
    public boolean didCloseSplash() {
        return this.f4886q;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaContainerFrameItem, io.dcloud.common.adapter.p029ui.AdaFrameItem
    public synchronized void dispose() {
        m5284b();
        this.f4871b = null;
        this.f4872c = null;
        if (this.f4892w != null) {
            throw null;
        }
        DHImageView dHImageView = this.f4869C;
        if (dHImageView != null) {
            dHImageView.setImageBitmap(null);
            this.f4869C = null;
        }
        super.dispose();
        this.f4882m.removeClickStatusbarCallBack(this.f4884o);
        RecordView recordView = AdaWebview.mRecordView;
        if (recordView != null) {
            recordView.dispose();
        }
        AdaWebview.mRecordView = null;
    }

    /* JADX INFO: renamed from: e */
    Stack<C1973b> m5292e() {
        return this.f4871b;
    }

    /* JADX INFO: renamed from: f */
    C1973b m5293f() {
        return m5272a(2);
    }

    @Override // io.dcloud.common.DHInterface.IWebAppRootView
    public IFrameView findFrameViewB(IFrameView iFrameView) {
        if (!this.f4872c.contains(iFrameView)) {
            return null;
        }
        ArrayList<C1973b> arrayList = new ArrayList<>();
        m5275a(iFrameView, arrayList);
        m5263a(arrayList);
        if (arrayList.size() <= 1 && arrayList.size() == 1) {
            return arrayList.get(0);
        }
        return null;
    }

    /* JADX INFO: renamed from: g */
    void m5296g(C1973b c1973b) {
        MessageHandler.sendMessage(new c(c1973b), null);
    }

    @Override // io.dcloud.common.DHInterface.IWebAppRootView
    public void goHome(IFrameView iFrameView) {
        if (iFrameView instanceof C1973b) {
            C1973b c1973b = (C1973b) iFrameView;
            c1973b.getAnimOptions().mOption = (byte) 1;
            c1973b.getAnimOptions().mAnimType = "none";
            c1973b.mWindowMgr.processEvent(IMgr.MgrType.WindowMgr, 2, iFrameView);
        }
    }

    /* JADX INFO: renamed from: h */
    public void m5297h() {
        if (!AndroidResources.sIMEAlive || this.f4891v.size() <= 0) {
            return;
        }
        MessageHandler.sendMessage(new j(), BaseInfo.isUniAppAppid(this.f4879j) ? 50 : 500, null);
    }

    /* JADX INFO: renamed from: i */
    public C1973b m5299i() {
        Stack<C1973b> stack = this.f4871b;
        C1973b c1973b = null;
        if (stack != null && !stack.isEmpty()) {
            for (int size = this.f4871b.size() - 1; size >= 0; size--) {
                c1973b = this.f4871b.get(size);
                if (c1973b.obtainMainView().getVisibility() == 0 && !c1973b.isChildOfFrameView) {
                    break;
                }
            }
        }
        return c1973b;
    }

    /* JADX INFO: renamed from: j */
    void m5301j() {
        Stack<C1973b> stack = this.f4871b;
        if (stack == null || stack.isEmpty()) {
            return;
        }
        Boolean bool = Boolean.FALSE;
        for (int size = this.f4871b.size() - 1; size >= 0; size--) {
            C1973b c1973b = this.f4871b.get(size);
            View viewObtainMainView = c1973b.obtainMainView();
            if (!c1973b.isChildOfFrameView) {
                if (bool.booleanValue() || viewObtainMainView.getVisibility() != 0) {
                    viewObtainMainView.setImportantForAccessibility(4);
                } else {
                    viewObtainMainView.setImportantForAccessibility(0);
                    bool = Boolean.TRUE;
                }
            }
        }
    }

    /* JADX INFO: renamed from: k */
    public void m5302k() {
        if (obtainMainView() instanceof C1982k) {
            ((C1982k) obtainMainView()).m5507c();
        }
    }

    /* JADX INFO: renamed from: l */
    void m5303l() {
        Collections.sort(this.f4872c, this.f4893x);
    }

    /* JADX INFO: renamed from: m */
    void m5304m() {
        Collections.sort(this.f4871b, this.f4893x);
        int size = this.f4871b.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.f4871b.get(i2).obtainMainView().bringToFront();
        }
    }

    @Override // io.dcloud.common.DHInterface.IWebAppRootView
    public void onAppActive(IApp iApp) {
        m5267b(iApp);
        BaseInfo.sCurrentAppOriginalAppid = iApp.obtainOriginalAppId();
        iApp.getActivity();
        if (this.f4882m != null) {
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            if (iApp.obtainStatusBarMgr().isTemporaryFullScreen && !iApp.obtainStatusBarMgr().isImmersive && !iApp.isFullScreen() && !this.f4886q) {
                layoutParams.topMargin = DeviceInfo.sStatusBarHeight;
            }
            this.f4882m.setViewAsContentView(obtainMainView(), layoutParams);
        }
        Logger.m5244d(Logger.MAIN_TAG, iApp.obtainAppId() + " onAppActive setContentView");
        m5261a(obtainMainView());
        FeatureMessageDispatcher.dispatchMessage("app_open", 1);
    }

    @Override // io.dcloud.common.DHInterface.IWebAppRootView
    public void onAppStop(IApp iApp) {
        onAppUnActive(iApp);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:59:0x03a0  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x03af  */
    @Override // io.dcloud.common.DHInterface.ISysEventListener
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
        int size;
        CustomeizedInputConnection customeizedInputConnection;
        String bundleData;
        EventActionInfo eventActionInfo;
        String str = "";
        EventActionInfo eventActionInfo2 = null;
        String str2 = null;
        eventActionInfo2 = null;
        switch (a.f4896a[sysEventType.ordinal()]) {
            case 1:
                AppStatus.setAppStatus(this.f4878i, 2);
                str = StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, "pause");
                eventActionInfo2 = new EventActionInfo("pause");
                if (this.f4872c != null && !TextUtils.isEmpty(str)) {
                    for (size = this.f4872c.size() - 1; size >= 0; size--) {
                        IWebview iWebviewObtainWebView = this.f4872c.get(size).obtainWebView();
                        if (iWebviewObtainWebView != null) {
                            if (!(iWebviewObtainWebView instanceof AdaUniWebView) || eventActionInfo2 == null) {
                                iWebviewObtainWebView.loadUrl(str);
                            } else {
                                ((AdaUniWebView) iWebviewObtainWebView).fireEvent(eventActionInfo2);
                            }
                        }
                    }
                }
                break;
            case 2:
                AppStatus.setAppStatus(this.f4878i, 1);
                str = StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, AbsoluteConst.EVENTS_RESUME);
                if (!AndroidResources.sIMEAlive && (customeizedInputConnection = AdaWebview.sCustomeizedInputConnection) != null) {
                    customeizedInputConnection.closeRecordView();
                }
                Calendar calendar = Calendar.getInstance();
                calendar.setTime(new Date(this.f4885p));
                Calendar calendar2 = Calendar.getInstance();
                calendar2.setTime(new Date(System.currentTimeMillis()));
                if (calendar.get(5) != calendar2.get(5)) {
                    BaseInfo.run5appEndTime = 0L;
                    this.f4879j.setConfigProperty("commit", String.valueOf(this.f4885p));
                    this.f4885p = calendar2.getTimeInMillis();
                }
                eventActionInfo2 = new EventActionInfo(AbsoluteConst.EVENTS_RESUME);
                if (this.f4872c != null) {
                    while (size >= 0) {
                    }
                }
                break;
            case 3:
                if (PermissionControler.checkPermission(this.f4878i, IFeature.F_DEVICE.toLowerCase(Locale.ENGLISH))) {
                    String str3 = StringUtil.format("plus.device.imsi = ['%s'];", DeviceInfo.getUpdateIMSI());
                    str = (AbsoluteConst.PROTOCOL_JAVASCRIPT + str3) + StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, AbsoluteConst.EVENTS_IMSI_CHANGE);
                    eventActionInfo2 = new EventActionInfo(AbsoluteConst.EVENTS_IMSI_CHANGE, str3);
                }
                if (this.f4872c != null) {
                }
                break;
            case 4:
                if (PermissionControler.checkPermission(this.f4878i, IFeature.F_DEVICE.toLowerCase(Locale.ENGLISH))) {
                    String bundleData2 = C1955SP.getBundleData(getContext(), BaseInfo.PDR, "last_notify_net_type");
                    String netWorkType = DeviceInfo.getNetWorkType(getContext());
                    if (!PdrUtil.isEquals(bundleData2, netWorkType)) {
                        Logger.m5244d("NetCheckReceiver", "netchange last_net_type:" + bundleData2 + ";cur_net_type:" + netWorkType);
                        C1955SP.setBundleData(getContext(), BaseInfo.PDR, "last_notify_net_type", netWorkType);
                        String str4 = StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, AbsoluteConst.EVENTS_NETCHANGE);
                        String str5 = StringUtil.format("plus.device.imsi = ['%s'];", DeviceInfo.getUpdateIMSI());
                        str = AbsoluteConst.PROTOCOL_JAVASCRIPT + str5 + str4;
                        eventActionInfo2 = new EventActionInfo(AbsoluteConst.EVENTS_NETCHANGE, str5);
                        if (this.f4872c != null) {
                        }
                    }
                }
                break;
            case 5:
                this.f4879j.setRuntimeArgs(String.valueOf(obj));
                String strObtainIntentStringExtra = IntentConst.obtainIntentStringExtra(getActivity().getIntent(), IntentConst.UNIMP_RUN_EXTRA_INFO, true);
                if (!PdrUtil.isEmpty(strObtainIntentStringExtra)) {
                    this.f4879j.setConfigProperty(IntentConst.UNIMP_RUN_EXTRA_INFO, strObtainIntentStringExtra);
                }
                String launchType = BaseInfo.getLaunchType(getActivity().getIntent());
                BaseInfo.putLauncherData(this.f4879j.obtainAppId(), launchType);
                String bundleData3 = C1955SP.getBundleData(getContext(), "pdr", this.f4879j.obtainAppId() + AbsoluteConst.LAUNCHTYPE);
                if (TextUtils.isEmpty(bundleData3)) {
                    bundleData3 = "default";
                }
                String str6 = StringUtil.format(AbsoluteConst.JS_RUNTIME_ARGUMENTS, this.f4879j.obtainRuntimeArgs(true));
                String str7 = StringUtil.format(AbsoluteConst.JS_RUNTIME_LAUNCHER, launchType);
                String str8 = StringUtil.format(AbsoluteConst.JS_RUNTIME_ORIGIN, bundleData3);
                str = (AbsoluteConst.PROTOCOL_JAVASCRIPT + StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, str6) + StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, str7) + StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, str8)) + StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, AbsoluteConst.EVENTS_NEW_INTENT);
                eventActionInfo2 = new EventActionInfo(AbsoluteConst.EVENTS_NEW_INTENT, AbsoluteConst.JS_RUNTIME_V8_BASE + str6 + str7 + str8);
                if (this.f4872c != null) {
                }
                break;
            case 6:
                this.f4879j.updateScreenInfo(1);
                if (SDK.isUniMP) {
                    bundleData = SDK.hostAppThemeDark;
                } else {
                    bundleData = C1955SP.getBundleData(getContext(), C1955SP.DARK_MODE_BUNDLE_FORMAT, C1955SP.DARK_MODE_KEY);
                    if (PdrUtil.isEmpty(bundleData)) {
                        bundleData = AndroidResources.getMetaValue("DCLOUD_DARK_MODE");
                    }
                }
                if (PdrUtil.isEquals("auto", bundleData)) {
                    String str9 = DeviceInfo.isSystemNightMode((Activity) getContext()).booleanValue() ? DCBlurDraweeView.DARK : DCBlurDraweeView.LIGHT;
                    str = StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE_PARAMETER_OF_UISTYLE, AbsoluteConst.EVENTS_UISTYLECHANGE, str9);
                    HashMap map = new HashMap();
                    map.put("uistyle", str9);
                    eventActionInfo2 = new EventActionInfo(AbsoluteConst.EVENTS_UISTYLECHANGE, map);
                    AppRuntime.switchAllWebViewDarkMode(m5289d());
                    if (this.f4872c != null) {
                    }
                }
                break;
            case 7:
                str = StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, AbsoluteConst.EVENTS_KEYBOARD_SHOW);
                eventActionInfo2 = new EventActionInfo(AbsoluteConst.EVENTS_KEYBOARD_SHOW);
                if (this.f4872c != null) {
                }
                break;
            case 8:
                str = StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, AbsoluteConst.EVENTS_KEYBOARD_HIDE);
                eventActionInfo2 = new EventActionInfo(AbsoluteConst.EVENTS_KEYBOARD_HIDE);
                if (this.f4872c != null) {
                }
                break;
            case 9:
                str = StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, "background");
                eventActionInfo2 = new EventActionInfo("background");
                if (this.f4872c != null) {
                }
                break;
            case 10:
                String launcherData = BaseInfo.getLauncherData(this.f4879j.obtainAppId());
                if (this.f4879j.obtainWebAppIntent().getBooleanExtra(IntentConst.IS_WEBAPP_REPLY, false)) {
                    launcherData = "default";
                } else {
                    this.f4879j.setRuntimeArgs(String.valueOf(obj));
                    String str10 = StringUtil.format(AbsoluteConst.JS_RUNTIME_ARGUMENTS, this.f4879j.obtainRuntimeArgs(true));
                    String str11 = StringUtil.format(AbsoluteConst.JS_RUNTIME_LAUNCHER, launcherData);
                    str = AbsoluteConst.PROTOCOL_JAVASCRIPT + StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, str10) + StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, str11);
                    str2 = str10 + str11;
                }
                str = str + StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE_PARAMETER, AbsoluteConst.EVENTS_WEBAPP_FOREGROUND, launcherData);
                HashMap map2 = new HashMap();
                map2.put("active", launcherData);
                eventActionInfo = new EventActionInfo(AbsoluteConst.EVENTS_WEBAPP_FOREGROUND, str2, map2);
                eventActionInfo2 = eventActionInfo;
                if (this.f4872c != null) {
                }
                break;
            case 11:
                str = StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, AbsoluteConst.EVENTS_WEBAPP_TRIMMEMORY);
                eventActionInfo2 = new EventActionInfo(AbsoluteConst.EVENTS_WEBAPP_TRIMMEMORY);
                if (this.f4872c != null) {
                }
                break;
            case 12:
                AppEventForBlurManager.onSplashclosed();
                str = StringUtil.format(AbsoluteConst.EVENTS_DOCUMENT_EXECUTE_TEMPLATE, AbsoluteConst.EVENTS_SPLASH_CLOSED);
                eventActionInfo = new EventActionInfo(AbsoluteConst.EVENTS_SPLASH_CLOSED);
                C1849a.m5117a(this.f4879j.getActivity(), null, "onSplashclosed", null);
                eventActionInfo2 = eventActionInfo;
                if (this.f4872c != null) {
                }
                break;
            default:
                if (this.f4872c != null) {
                }
                break;
        }
        return false;
    }

    @Override // io.dcloud.common.DHInterface.IWebAppRootView
    public void onRootViewGlobalLayout(View view) {
        if (isDisposed()) {
            return;
        }
        if (AdaWebview.ScreemOrientationChangedNeedLayout) {
            AdaWebview.ScreemOrientationChangedNeedLayout = false;
            this.f4879j.updateScreenInfo(3);
        }
        int width = view.getWidth();
        int height = view.getHeight();
        if (Math.abs(width - this.f4879j.getInt(0)) > 100) {
            return;
        }
        int i2 = height - this.f4879j.getInt(1);
        if (!this.f4879j.isVerticalScreen()) {
            i2 = width - this.f4879j.getInt(0);
        }
        if (i2 != 0) {
            this.f4879j.updateScreenInfo(3);
        }
        if (view.getHeight() != this.f4889t && view.getHeight() == this.f4879j.getInt(1)) {
            PlatformUtil.RESET_H_W();
            if (!this.f4890u) {
                BaseInfo.sFullScreenChanged = true;
            }
            this.f4890u = false;
        }
        this.f4889t = view.getHeight();
    }

    void reload(boolean z) {
        for (int size = this.f4872c.size() - 1; size >= 0; size--) {
            IWebview iWebviewObtainWebView = this.f4872c.get(size).obtainWebView();
            if (iWebviewObtainWebView != null) {
                iWebviewObtainWebView.reload();
            }
            if (!z) {
                return;
            }
        }
    }

    /* JADX INFO: renamed from: b */
    void m5285b(C1973b c1973b) {
        int i2;
        C1973b c1973b2;
        byte b2 = c1973b.getAnimOptions().mOption;
        byte b3 = 4;
        if ((!c1973b.f4942i && !c1973b.inStack && c1973b.obtainFrameOptions().hasTransparentValue()) || c1973b.obtainMainView().getVisibility() != 0) {
            if (b2 == 3 || b2 == 1) {
                ArrayList<C1973b> arrayList = new ArrayList<>();
                m5283a(arrayList, c1973b);
                c1973b.f4941h = arrayList;
                if (b2 != 1) {
                    return;
                }
            } else {
                if (b2 == 2) {
                    return;
                }
                if (b2 == 4 || b2 == 0) {
                    ArrayList<C1973b> arrayList2 = new ArrayList<>();
                    m5286b(arrayList2, c1973b);
                    c1973b.f4940g = arrayList2;
                    return;
                }
            }
        }
        ArrayList<C1973b> arrayList3 = new ArrayList<>();
        ArrayList<C1973b> arrayList4 = new ArrayList<>();
        Region region = new Region(2);
        int size = this.f4872c.size() - 1;
        while (size >= 0) {
            C1973b c1973b3 = this.f4872c.get(size);
            if (c1973b3.obtainMainView().getVisibility() == 0) {
                if (c1973b3.isChildOfFrameView) {
                    i2 = size;
                } else {
                    c1973b3.m5332i();
                    ViewOptions viewOptionsObtainFrameOptions = c1973b3.obtainFrameOptions();
                    if (b2 == b3 || b2 == 0) {
                        i2 = size;
                        if ((m5281a(region) || region.getFillScreenCounter() > 2) && c1973b != c1973b3) {
                            if (m5283a(arrayList3, c1973b3)) {
                                break;
                            }
                        } else if (viewOptionsObtainFrameOptions.hasTransparentValue() || !m5282a(region, viewOptionsObtainFrameOptions.left, viewOptionsObtainFrameOptions.top, viewOptionsObtainFrameOptions.width, viewOptionsObtainFrameOptions.height)) {
                            m5286b(arrayList4, c1973b3);
                        } else if (m5283a(arrayList3, c1973b3)) {
                            break;
                        }
                    } else if (b2 == 2) {
                        ViewOptions viewOptionsObtainFrameOptions_Animate = c1973b3.obtainFrameOptions_Animate();
                        if (c1973b3 == c1973b && viewOptionsObtainFrameOptions_Animate != null) {
                            viewOptionsObtainFrameOptions = viewOptionsObtainFrameOptions_Animate;
                        }
                        if (m5281a(region)) {
                            if (m5283a(arrayList3, c1973b3)) {
                                break;
                            }
                            i2 = size;
                        } else {
                            if (viewOptionsObtainFrameOptions.hasTransparentValue()) {
                                c1973b2 = c1973b3;
                                i2 = size;
                            } else {
                                c1973b2 = c1973b3;
                                i2 = size;
                                if (m5282a(region, viewOptionsObtainFrameOptions.left, viewOptionsObtainFrameOptions.top, viewOptionsObtainFrameOptions.width, viewOptionsObtainFrameOptions.height)) {
                                    if (m5283a(arrayList3, c1973b2)) {
                                        break;
                                    }
                                }
                            }
                            m5286b(arrayList4, c1973b2);
                        }
                    } else {
                        i2 = size;
                        if (b2 == 3 || b2 == 1) {
                            if (c1973b3 == c1973b) {
                                m5283a(arrayList3, c1973b3);
                            } else if (m5281a(region)) {
                                m5283a(arrayList3, c1973b3);
                            } else if (viewOptionsObtainFrameOptions.hasTransparentValue() || !m5282a(region, viewOptionsObtainFrameOptions.left, viewOptionsObtainFrameOptions.top, viewOptionsObtainFrameOptions.width, viewOptionsObtainFrameOptions.height)) {
                                m5286b(arrayList4, c1973b3);
                            } else if (m5283a(arrayList3, c1973b3)) {
                                break;
                            }
                        }
                    }
                }
                size = i2 - 1;
                b3 = 4;
            } else {
                i2 = size;
                if (m5283a(arrayList3, c1973b3)) {
                    break;
                }
                size = i2 - 1;
                b3 = 4;
            }
        }
        c1973b.f4941h = arrayList3;
        c1973b.f4940g = arrayList4;
    }

    /* JADX INFO: renamed from: c */
    int m5287c(C1973b c1973b) {
        return this.f4871b.indexOf(c1973b);
    }

    /* JADX INFO: renamed from: d */
    boolean m5290d(C1973b c1973b) {
        for (C1973b c1973b2 : this.f4872c) {
            if (c1973b != c1973b2 && !c1973b2.isChildOfFrameView && c1973b2.obtainMainView().getVisibility() == 0) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: f */
    public void m5294f(C1973b c1973b) {
        AnimOptions animOptions = c1973b.getAnimOptions();
        animOptions.mOption = this.f4895z;
        animOptions.mAnimType = this.f4867A;
        animOptions.mAnimType_close = this.f4868B;
    }

    /* JADX INFO: renamed from: g */
    C1973b m5295g() {
        return m5272a(4);
    }

    @Override // io.dcloud.common.DHInterface.IWebAppRootView
    public void onAppUnActive(IApp iApp) {
        if (this.f4892w != null) {
            throw null;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5262a(C1973b c1973b, int i2, int i3) {
        Logger.m5243d("DHAppRootView.pushFrameView" + c1973b);
        this.f4871b.insertElementAt(c1973b, i2);
        addFrameItem(c1973b, i3);
    }

    /* JADX INFO: renamed from: c */
    public void m5288c() {
        Logger.m5244d(Logger.ANIMATION_TAG, "AppRootView dispatchConfigurationChanged(横竖屏切换、全屏非全屏切换、虚拟返回键栏隐藏显示) 引发调整栈窗口");
        ArrayList<C1973b> arrayList = new ArrayList<>();
        ArrayList<C1973b> arrayList2 = new ArrayList<>();
        m5264a(arrayList2, arrayList);
        for (C1973b c1973b : arrayList2) {
            boolean zContains = this.f4871b.contains(c1973b);
            C1983l c1983l = c1973b.mWindowMgr;
            if (c1983l != null) {
                c1983l.processEvent(IMgr.MgrType.WindowMgr, 8, c1973b);
            }
            c1973b.f4947n = !zContains;
        }
        MessageHandler.sendMessage(new d(arrayList2), null);
    }

    /* JADX INFO: renamed from: e */
    int m5291e(C1973b c1973b) {
        int i2;
        int i3;
        int i4;
        int iIndexOf = this.f4872c.indexOf(c1973b);
        int size = this.f4871b.size() - 1;
        while (true) {
            if (size < 0) {
                i3 = 0;
                break;
            }
            C1973b c1973b2 = this.f4871b.get(size);
            int iIndexOf2 = this.f4872c.indexOf(c1973b2);
            if (iIndexOf2 >= 0 && iIndexOf > iIndexOf2 && c1973b2.getFrameType() != 3 && !c1973b2.isTabItem()) {
                i3 = size + 1;
                break;
            }
            size--;
        }
        if (i3 != 0) {
            ViewGroup viewGroupObtainMainViewGroup = obtainMainViewGroup();
            int childCount = viewGroupObtainMainViewGroup.getChildCount();
            i4 = i3;
            int i5 = 0;
            for (i2 = 0; i2 < childCount; i2++) {
                View childAt = viewGroupObtainMainViewGroup.getChildAt(i2);
                if ((childAt instanceof AbsoluteLayout) || (childAt instanceof C2004c)) {
                    i5++;
                } else {
                    i4++;
                }
                if (i5 >= i3) {
                    break;
                }
            }
        } else {
            i4 = i3;
        }
        m5262a(c1973b, i3, i4);
        if (BaseInfo.isUniAppAppid(c1973b.obtainApp())) {
            if (c1973b.obtainWebView() != null) {
                c1973b.obtainWebView().setIWebViewFocusable(true);
            }
            c1973b.changeWebParentViewRect();
        }
        return i3;
    }

    /* JADX INFO: renamed from: i */
    void m5300i(C1973b c1973b) {
        if (c1973b.getParentFrameItem() == null) {
            return;
        }
        c1973b.getParentFrameItem().sortNativeViewBringToFront();
    }

    @Override // io.dcloud.common.DHInterface.IWebAppRootView
    public void onAppStart(IApp iApp) {
        this.f4886q = false;
        this.f4887r = false;
        if (iApp != null) {
            m5274a(iApp);
        }
        obtainMainView().getViewTreeObserver().addOnGlobalLayoutListener(new i());
        obtainMainView().setBackgroundColor(-1);
        onAppActive(iApp);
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
    void reload(String str) {
        String[] strArrSplit = str.split("\\|");
        if (strArrSplit.length > 0 && BaseInfo.isUniNViewBackgroud() && this.f4872c.size() > 0) {
            C1973b c1973b = this.f4872c.get(0);
            c1973b.mWindowMgr.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{c1973b.obtainApp(), "weex,io.dcloud.feature.weex.WeexFeature", "updateServiceReload", null});
        }
        for (int size = this.f4872c.size() - 1; size >= 0; size--) {
            C1973b c1973b2 = this.f4872c.get(size);
            IWebview iWebviewObtainWebView = c1973b2.obtainWebView();
            boolean z = c1973b2.obtainFrameOptions().mUniNViewJson != null;
            if (iWebviewObtainWebView != null) {
                for (String str2 : strArrSplit) {
                    if (z) {
                        if (str2.endsWith(".js")) {
                            c1973b2.mWindowMgr.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{c1973b2.obtainApp(), "weex,io.dcloud.feature.weex.WeexFeature", "updateReload", new Object[]{str2}});
                        }
                    } else if (iWebviewObtainWebView.obtainUrl().startsWith(str2)) {
                        iWebviewObtainWebView.reload();
                        break;
                    } else if (!(iWebviewObtainWebView instanceof TabBarWebview) || !((TabBarWebview) iWebviewObtainWebView).checkUrlToReload(str2)) {
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5264a(ArrayList<C1973b> arrayList, ArrayList<C1973b> arrayList2) {
        Region region = new Region(2);
        for (int size = this.f4872c.size() - 1; size >= 0; size--) {
            C1973b c1973b = this.f4872c.get(size);
            if (c1973b.obtainMainView().getVisibility() == 0) {
                ViewOptions viewOptionsObtainFrameOptions = c1973b.obtainFrameOptions();
                if (c1973b.isChildOfFrameView) {
                    continue;
                } else if (c1973b.f4939f) {
                    m5282a(region, viewOptionsObtainFrameOptions.left, viewOptionsObtainFrameOptions.top, viewOptionsObtainFrameOptions.width, viewOptionsObtainFrameOptions.height);
                    m5286b(arrayList, c1973b);
                } else {
                    c1973b.m5332i();
                    if (m5281a(region)) {
                        if (m5283a(arrayList2, c1973b)) {
                            return;
                        }
                    } else if (!viewOptionsObtainFrameOptions.hasTransparentValue() && m5282a(region, viewOptionsObtainFrameOptions.left, viewOptionsObtainFrameOptions.top, viewOptionsObtainFrameOptions.width, viewOptionsObtainFrameOptions.height)) {
                        if (m5283a(arrayList2, c1973b)) {
                            return;
                        }
                    } else {
                        m5286b(arrayList, c1973b);
                    }
                }
            } else if (m5283a(arrayList2, c1973b)) {
                return;
            }
        }
    }

    /* JADX INFO: renamed from: h */
    void m5298h(C1973b c1973b) {
        ArrayList<AdaFrameItem> arrayList = c1973b.getParentFrameItem().mChildArrayList;
        if (arrayList.size() > 1) {
            Collections.sort(arrayList, this.f4894y);
            ArrayList arrayList2 = new ArrayList();
            for (AdaFrameItem adaFrameItem : arrayList) {
                if (adaFrameItem.obtainMainView() != null) {
                    if (!(adaFrameItem.obtainMainView() instanceof WebParentView)) {
                        adaFrameItem.obtainMainView().bringToFront();
                    }
                } else {
                    arrayList2.add(adaFrameItem);
                }
            }
            if (arrayList2.size() > 0) {
                arrayList.removeAll(arrayList2);
            }
        }
        m5300i(c1973b);
    }

    /* JADX INFO: renamed from: a */
    boolean m5281a(Region region) {
        boolean zQuickContains = region.quickContains(0, 0, this.f4879j.getInt(0), this.f4879j.getInt(1));
        if (!region.fillWholeScreen() && zQuickContains) {
            region.setEmpty();
            region.count();
            return false;
        }
        return zQuickContains;
    }

    /* JADX INFO: renamed from: a */
    boolean m5283a(ArrayList<C1973b> arrayList, C1973b c1973b) {
        arrayList.add(c1973b);
        return false;
    }

    /* JADX INFO: renamed from: a */
    boolean m5282a(Region region, int i2, int i3, int i4, int i5) {
        int i6 = i2 + i4;
        int i7 = i3 + i5;
        boolean zQuickContains = region.quickContains(i2, i3, i6, i7);
        if (!zQuickContains) {
            region.op(i2, i3, i6, i7, Region.Op.UNION);
        }
        return zQuickContains;
    }

    /* JADX INFO: renamed from: a */
    void m5278a(C1973b c1973b) {
        Logger.m5243d("DHAppRootView.closeFrameView pFrameView=" + c1973b);
        c1973b.onDestroy();
        removeFrameItem(c1973b);
        System.gc();
    }

    /* JADX INFO: renamed from: a */
    void m5274a(IApp iApp) {
        if (Boolean.parseBoolean(iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_WAITING))) {
            obtainMainView().postDelayed(new e(), 100L);
        }
    }

    /* JADX INFO: renamed from: a */
    C1973b m5272a(int i2) {
        ArrayList<C1973b> arrayList = this.f4872c;
        if (arrayList != null) {
            for (C1973b c1973b : arrayList) {
                if (c1973b.getFrameType() == i2) {
                    return c1973b;
                }
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    void m5277a(C1972a c1972a, C1973b c1973b, int i2, boolean z, int i3) {
        if (c1973b != null) {
            Logger.m5244d("approotview", "closeSplashScreen0 delay=" + i2 + ";autoClose=" + z + ";mAppid" + this.f4878i);
            if (c1973b.obtainMainView() != null) {
                MessageHandler.sendMessage(new f(z, c1972a, i3), Math.max(i2, 150), c1973b);
                return;
            }
            Logger.m5244d("approotview", "closeSplashScreen2;autoClose;mAppid" + this.f4878i);
            m5276a(c1972a, i3);
        }
    }

    /* JADX INFO: renamed from: a */
    void m5276a(C1972a c1972a, int i2) {
        Log.e("Html5Plus-SplashClosed", System.currentTimeMillis() + "");
        Log.e(Logger.MAIN_TAG, "closeSplashScreen0 appid=" + this.f4878i + ";" + (i2 > 10) + ";closeSplashDid=" + this.f4886q);
        if (c1972a != null && !this.f4886q) {
            if (this.f4888s) {
                return;
            }
            boolean z = this.f4882m != null ? !r0.hasAdService() : true;
            IActivityHandler iActivityHandler = this.f4882m;
            if (iActivityHandler != null) {
                if (!iActivityHandler.hasAdService()) {
                    Object objInvokeMethod = PlatformUtil.invokeMethod("io.dcloud.feature.gg.dcloud.ADHandler", "SplashAdIsEnable", null, new Class[]{Context.class}, new Object[]{c1972a.getContext()});
                    if ((objInvokeMethod instanceof Boolean) && ((Boolean) objInvokeMethod).booleanValue()) {
                        long jAbs = Math.abs(System.currentTimeMillis() - BaseInfo.splashCreateTime);
                        if (jAbs < 2500) {
                            this.f4888s = true;
                            MessageHandler.postDelayed(new g(c1972a, i2), 2500 - jAbs);
                            return;
                        }
                    }
                }
                if (z) {
                    this.f4882m.closeAppStreamSplash(this.f4878i);
                }
                BaseInfo.setLoadingLaunchePage(false, "closeSplashScreen0");
                try {
                    ((FrameLayout.LayoutParams) obtainMainView().getLayoutParams()).topMargin = 0;
                } catch (Exception e2) {
                    Logger.m5247e("Exception", "e.getMessage()==" + e2.getMessage());
                }
                if (z) {
                    this.f4879j.onSplashClosed();
                } else {
                    this.f4882m.setSplashCloseListener(this.f4878i, new h());
                }
            } else {
                IApp iApp = this.f4879j;
                if (iApp != null) {
                    iApp.diyStatusBarState();
                }
            }
            BaseInfo.run5appEndTime = TestUtil.getUseTime(AbsoluteConst.RUN_5AP_TIME_KEY, "");
            TestUtil.delete(AbsoluteConst.RUN_5AP_TIME_KEY);
            this.f4879j.setConfigProperty("commit", String.valueOf(this.f4885p));
            IOnCreateSplashView onCreateSplashView = this.f4879j.getOnCreateSplashView();
            if (onCreateSplashView != null) {
                onCreateSplashView.onCloseSplash();
            }
            DCKeyboardManager.getInstance().dhAppRootIsReady(this);
            BaseInfo.splashCloseTime = System.currentTimeMillis();
            IApp iApp2 = this.f4879j;
            if ((iApp2 != null && z) || this.f4887r) {
                iApp2.callSysEventListener(ISysEventListener.SysEventType.onSplashclosed, this);
            }
        }
        this.f4886q = true;
    }

    /* JADX INFO: renamed from: a */
    public Object m5273a(View view, ICallBack iCallBack) {
        if (!AndroidResources.sIMEAlive) {
            return iCallBack.onCallBack(-1, null);
        }
        DeviceInfo.hideIME(obtainMainView());
        this.f4891v.add(iCallBack);
        return null;
    }

    /* JADX INFO: renamed from: b */
    void m5286b(ArrayList<C1973b> arrayList, C1973b c1973b) {
        arrayList.add(c1973b);
    }

    /* JADX INFO: renamed from: a */
    private void m5263a(ArrayList<C1973b> arrayList) {
        ArrayList arrayList2 = new ArrayList();
        int i2 = this.f4879j.getInt(0);
        for (C1973b c1973b : arrayList) {
            ViewOptions viewOptionsObtainFrameOptions = c1973b.obtainFrameOptions();
            int i3 = viewOptionsObtainFrameOptions.width;
            if (i3 == -1) {
                i3 = i2;
            }
            int i4 = viewOptionsObtainFrameOptions.left;
            if (i4 + i3 <= 0 || i4 >= i2 || viewOptionsObtainFrameOptions.right + i3 <= 0) {
                arrayList2.add(c1973b);
            }
        }
        arrayList.removeAll(arrayList2);
    }

    /* JADX INFO: renamed from: b */
    public void m5284b() {
        Logger.m5243d(this.f4878i + " clearFrameView");
        ArrayList<C1973b> arrayList = this.f4872c;
        if (arrayList != null) {
            int size = arrayList.size();
            C1973b[] c1973bArr = new C1973b[size];
            this.f4872c.toArray(c1973bArr);
            for (int i2 = 0; i2 < size; i2++) {
                try {
                    c1973bArr[i2].onDestroy();
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
            this.f4872c.clear();
        }
        clearView();
        Stack<C1973b> stack = this.f4871b;
        if (stack != null) {
            stack.clear();
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5275a(IFrameView iFrameView, ArrayList<C1973b> arrayList) {
        if (this.f4872c.contains(iFrameView)) {
            int iIndexOf = this.f4872c.indexOf(iFrameView);
            if (this.f4872c != null) {
                com.dcloud.android.graphics.Region region = new com.dcloud.android.graphics.Region();
                for (int i2 = iIndexOf - 1; i2 >= 0; i2--) {
                    C1973b c1973b = this.f4872c.get(i2);
                    if (!c1973b.isChildOfFrameView && c1973b.obtainMainView().getVisibility() == 0) {
                        arrayList.add(c1973b);
                        ViewOptions viewOptionsObtainFrameOptions = c1973b.obtainFrameOptions();
                        m5282a(region, viewOptionsObtainFrameOptions.left, viewOptionsObtainFrameOptions.top, viewOptionsObtainFrameOptions.width, viewOptionsObtainFrameOptions.height);
                    }
                    if (m5281a(region)) {
                        return;
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private void m5267b(IApp iApp) {
        iApp.setFullScreen(PdrUtil.parseBoolean(iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_FULLSCREEN), false, false));
    }

    /* JADX INFO: renamed from: a */
    public void m5279a(C1973b c1973b, C1973b c1973b2) {
        AnimOptions animOptions = c1973b.getAnimOptions();
        this.f4895z = animOptions.mOption;
        animOptions.mOption = c1973b2.getAnimOptions().mOption;
        this.f4867A = animOptions.mAnimType;
        animOptions.mAnimType = c1973b2.getAnimOptions().mAnimType;
        this.f4868B = animOptions.mAnimType_close;
        animOptions.mAnimType_close = c1973b2.getAnimOptions().mAnimType_close;
    }

    /* JADX INFO: renamed from: a */
    public DHImageView m5271a(C1973b c1973b, int i2, boolean z) {
        boolean z2;
        DHImageView dHImageView;
        long jCurrentTimeMillis = System.currentTimeMillis();
        l lVar = (l) obtainMainView();
        if (c1973b.mNativeView != null) {
            if (this.f4869C == null) {
                this.f4869C = lVar.getLeftImageView();
            }
            if (c1973b.mNativeView.isAnimate()) {
                this.f4869C.removeNativeView();
                c1973b.mNativeView = null;
            } else {
                if (this.f4869C.getParent() != lVar) {
                    if (this.f4869C.getParent() != null) {
                        ((ViewGroup) this.f4869C.getParent()).removeView(this.f4869C);
                    }
                    lVar.addView(this.f4869C);
                }
                this.f4869C.addNativeView(c1973b, c1973b.mNativeView);
                this.f4869C.setImageBitmap(null);
                this.f4869C.bringToFront();
                this.f4869C.setVisibility(0);
                return this.f4869C;
            }
        }
        if (m5280a((ViewGroup) lVar)) {
            DHImageView dHImageView2 = this.f4869C;
            if (dHImageView2 != null) {
                dHImageView2.clear();
                this.f4869C = null;
            }
            return null;
        }
        Bitmap bitmapCaptureView = c1973b.mSnapshot;
        if (bitmapCaptureView != null) {
            z2 = false;
        } else {
            if (1 == i2 && (dHImageView = this.f4869C) != null && dHImageView.getBitmap() != null && this.f4869C.getTag() != null && c1973b.hashCode() == ((Integer) this.f4869C.getTag()).intValue()) {
                if (this.f4869C.getParent() != lVar) {
                    if (this.f4869C.getParent() != null) {
                        ((ViewGroup) this.f4869C.getParent()).removeView(this.f4869C);
                    }
                    lVar.addView(this.f4869C);
                }
                this.f4869C.removeNativeView();
                this.f4869C.bringToFront();
                this.f4869C.setVisibility(0);
                return this.f4869C;
            }
            bitmapCaptureView = PlatformUtil.captureView(c1973b.obtainMainView());
            z2 = true;
        }
        if (bitmapCaptureView == null || PlatformUtil.isWhiteBitmap(bitmapCaptureView)) {
            DHImageView dHImageView3 = this.f4869C;
            if (dHImageView3 != null) {
                dHImageView3.clear();
                this.f4869C = null;
            }
        } else {
            if (this.f4869C == null) {
                this.f4869C = lVar.getLeftImageView();
            }
            if (this.f4869C.getParent() != lVar) {
                if (this.f4869C.getParent() != null) {
                    ((ViewGroup) this.f4869C.getParent()).removeView(this.f4869C);
                }
                lVar.addView(this.f4869C);
            }
            this.f4869C.bringToFront();
            this.f4869C.setImageBitmap(bitmapCaptureView);
            this.f4869C.removeNativeView();
            this.f4869C.setVisibility(0);
        }
        DHImageView dHImageView4 = this.f4869C;
        if (dHImageView4 != null) {
            if (dHImageView4.isSlipping()) {
                return null;
            }
            this.f4869C.refreshImagerView();
        }
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        StringBuilder sb = new StringBuilder("==============B截图耗时=");
        long j2 = jCurrentTimeMillis2 - jCurrentTimeMillis;
        sb.append(j2);
        Logger.m5251i("mabo", sb.toString());
        if (j2 >= BaseInfo.sTimeoutCapture) {
            int i3 = BaseInfo.sTimeOutCount + 1;
            BaseInfo.sTimeOutCount = i3;
            if (i3 > BaseInfo.sTimeOutMax) {
                BaseInfo.sAnimationCaptureB = false;
            }
        } else if (z2) {
            BaseInfo.sTimeOutCount = 0;
        }
        return this.f4869C;
    }

    /* JADX INFO: renamed from: a */
    public boolean m5280a(ViewGroup viewGroup) {
        DHImageView dHImageView = this.f4869C;
        return (dHImageView == null || dHImageView.mBitmapHeight <= 0 || ((long) viewGroup.getHeight()) == this.f4869C.mBitmapHeight) ? false : true;
    }
}
