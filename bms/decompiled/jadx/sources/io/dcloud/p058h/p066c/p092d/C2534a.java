package io.dcloud.p058h.p066c.p092d;

import android.app.Activity;
import android.content.Context;
import android.os.Build;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import com.facebook.common.callercontext.ContextChain;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.feature.p053gg.AolSplashUtil;
import io.dcloud.feature.p053gg.dcloud.ADHandler;
import io.dcloud.feature.p053gg.dcloud.GGSplashView;
import io.dcloud.feature.p054ui.navigator.QueryNotchTool;
import io.dcloud.p058h.p066c.p070c.p078e.AbstractRunnableC2512c;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p090e.C2532b;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.entry.SplashAOLConfig;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.core.p098v3.inters.DCIntAOL;
import io.dcloud.sdk.core.p098v3.inters.DCIntAOLListener;
import io.dcloud.sdk.core.p098v3.inters.DCIntAOLLoadListener;
import io.dcloud.sdk.core.p098v3.p103sp.DCSplashAOLLoadListener;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import io.dcloud.sdk.core.util.Const;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import io.dcloud.sdk.poly.base.utils.C2664a;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.d.a */
/* JADX INFO: loaded from: classes.dex */
public class C2534a extends C2532b {

    /* JADX INFO: renamed from: A */
    private int f6637A;

    /* JADX INFO: renamed from: B */
    private String f6638B;

    /* JADX INFO: renamed from: C */
    private boolean f6639C;

    /* JADX INFO: renamed from: D */
    InterfaceC2535b f6640D;

    /* JADX INFO: renamed from: E */
    private String f6641E;

    /* JADX INFO: renamed from: F */
    private String f6642F;

    /* JADX INFO: renamed from: G */
    private boolean f6643G;

    /* JADX INFO: renamed from: H */
    private boolean f6644H;

    /* JADX INFO: renamed from: I */
    GGSplashView f6645I;

    /* JADX INFO: renamed from: J */
    long f6646J;

    /* JADX INFO: renamed from: K */
    private long f6647K;

    /* JADX INFO: renamed from: L */
    DCIntAOL f6648L;

    /* JADX INFO: renamed from: M */
    private boolean f6649M;

    /* JADX INFO: renamed from: N */
    private boolean f6650N;

    /* JADX INFO: renamed from: z */
    private boolean f6651z;

    /* JADX INFO: renamed from: io.dcloud.h.c.d.a$b */
    class b implements AOLLoader.VAOLInteractionListener {
        b() {
        }

        @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
        public void onClick() {
        }

        @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
        public void onClose() {
            C2534a.this.m7037u();
        }

        @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
        public void onShow() {
        }

        @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
        public void onShowError(int i, String str) {
            C2534a.this.m7037u();
        }

        @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
        public void onSkip() {
            C2534a.this.m7037u();
        }

        @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
        public void onVideoPlayEnd() {
            C2534a.this.m7037u();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.d.a$c */
    class c implements DCIntAOLListener {
        c() {
        }

        @Override // io.dcloud.sdk.core.p098v3.inters.DCIntAOLListener
        public void onClick() {
        }

        @Override // io.dcloud.sdk.core.p098v3.inters.DCIntAOLListener
        public void onClose() {
            AolSplashUtil.setShowInterstitialAd(false);
        }

        @Override // io.dcloud.sdk.core.p098v3.inters.DCIntAOLListener
        public void onShow() {
            AolSplashUtil.setShowInterstitialAd(true);
        }

        @Override // io.dcloud.sdk.core.p098v3.inters.DCIntAOLListener
        public void onShowError(int i, String str) {
            AolSplashUtil.setShowInterstitialAd(false);
        }

        @Override // io.dcloud.sdk.core.p098v3.inters.DCIntAOLListener
        public void onSkip() {
        }

        @Override // io.dcloud.sdk.core.p098v3.inters.DCIntAOLListener
        public void onVideoPlayEnd() {
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.d.a$d */
    class d implements DCIntAOLLoadListener {
        d() {
        }

        @Override // io.dcloud.sdk.core.p098v3.base.DCBaseAOLLoadListener
        public void onError(int i, String str, JSONArray jSONArray) {
            C2534a.this.f6649M = true;
        }

        @Override // io.dcloud.sdk.core.p098v3.inters.DCIntAOLLoadListener
        public void onInterstitialAOLLoad() {
            C2534a.this.f6649M = true;
            if (!C2534a.this.f6650N || C2534a.this.f6647K <= 0 || C2534a.this.f6647K <= SystemClock.elapsedRealtime()) {
                return;
            }
            C2534a c2534a = C2534a.this;
            c2534a.f6648L.show(c2534a.mo6852a());
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.d.a$e */
    class e implements InterfaceC2535b {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ DCSplashAOLLoadListener f6657a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ boolean f6658b;

        e(DCSplashAOLLoadListener dCSplashAOLLoadListener, boolean z) {
            this.f6657a = dCSplashAOLLoadListener;
            this.f6658b = z;
        }

        @Override // io.dcloud.p058h.p066c.p092d.InterfaceC2535b
        /* JADX INFO: renamed from: a */
        public void mo7047a(JSONObject jSONObject) {
            if (jSONObject != null) {
                try {
                    C2534a.this.f6639C = jSONObject.optInt("fs", 0) == 1;
                    C2534a.this.f6641E = jSONObject.optString("fr");
                    C2534a.this.f6642F = jSONObject.optString("frt");
                    if (jSONObject.has("cpadpid")) {
                        C2534a.this.f6638B = jSONObject.optString("cpadpid");
                        C2534a.this.f6637A = jSONObject.optInt("fwt");
                        C2534a c2534a = C2534a.this;
                        c2534a.f6637A = c2534a.f6637A <= 0 ? 2500 : C2534a.this.f6637A;
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

        @Override // io.dcloud.p058h.p066c.p092d.InterfaceC2535b
        /* JADX INFO: renamed from: b */
        public SplashAOLConfig mo7049b() {
            return new SplashAOLConfig.Builder().width(m7046a((Context) ((AbstractRunnableC2512c) C2534a.this).f6569c)).height(C2534a.this.f6639C ? m7045a(((AbstractRunnableC2512c) C2534a.this).f6569c) : (m7045a(((AbstractRunnableC2512c) C2534a.this).f6569c) / 20) * 17).build();
        }

        @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
        public void onError(int i, String str, JSONArray jSONArray) {
            C2534a.this.f6651z = true;
            C2534a.this.f6644H = false;
            C2534a.this.m7006a(false);
            DCSplashAOLLoadListener dCSplashAOLLoadListener = this.f6657a;
            if (dCSplashAOLLoadListener != null) {
                dCSplashAOLLoadListener.onError(i, str, jSONArray);
            }
        }

        @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
        public void onLoaded() {
            C2534a.this.f6651z = true;
            C2534a.this.f6644H = true;
            C2534a.this.m7006a(false);
            DCSplashAOLLoadListener dCSplashAOLLoadListener = this.f6657a;
            if (dCSplashAOLLoadListener != null) {
                dCSplashAOLLoadListener.onSplashAOLLoad();
            }
        }

        @Override // io.dcloud.p058h.p066c.p092d.InterfaceC2535b
        public void redBag(View view, FrameLayout.LayoutParams layoutParams) {
            DCSplashAOLLoadListener dCSplashAOLLoadListener = this.f6657a;
            if (dCSplashAOLLoadListener != null) {
                dCSplashAOLLoadListener.redBag(view, layoutParams);
            }
        }

        /* JADX INFO: renamed from: a */
        private int m7045a(Activity activity) {
            Display defaultDisplay = activity.getWindowManager().getDefaultDisplay();
            DisplayMetrics displayMetrics = new DisplayMetrics();
            defaultDisplay.getRealMetrics(displayMetrics);
            int i = displayMetrics.heightPixels;
            return (PdrUtil.hasNavBar(activity) && PdrUtil.isNavigationBarShowing(activity)) ? i - PdrUtil.getNavigationBarHeight(activity) : i;
        }

        /* JADX INFO: renamed from: a */
        private int m7046a(Context context) {
            return context.getResources().getDisplayMetrics().widthPixels;
        }

        @Override // io.dcloud.p058h.p066c.p092d.InterfaceC2535b
        /* JADX INFO: renamed from: a */
        public boolean mo7048a() {
            boolean z;
            return ADHandler.SplashAdIsEnable(C2534a.this.mo6852a()).booleanValue() && (!(z = this.f6658b) || (z && "1".equals(C2534a.this.f6641E)));
        }
    }

    public C2534a(Activity activity) {
        super(activity, 1);
        this.f6651z = false;
        this.f6637A = 0;
        this.f6638B = "";
        this.f6639C = false;
        this.f6641E = "";
        this.f6642F = "";
        this.f6643G = false;
        this.f6644H = false;
        this.f6646J = 0L;
        this.f6647K = 0L;
        this.f6649M = false;
        this.f6650N = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: u */
    public void m7037u() {
        GGSplashView gGSplashView = this.f6645I;
        if (gGSplashView != null) {
            gGSplashView.onFinishShow();
        }
    }

    /* JADX INFO: renamed from: v */
    public void m7043v() {
        this.f6649M = false;
        if (TextUtils.isEmpty(this.f6638B) || AolSplashUtil.isShowingInterstitialAd()) {
            return;
        }
        DCloudAOLSlot dCloudAOLSlotBuild = new DCloudAOLSlot.Builder().adpid(this.f6638B).build();
        DCIntAOL dCIntAOL = new DCIntAOL(mo6852a());
        this.f6648L = dCIntAOL;
        dCIntAOL.setInterstitialAOLListener(new c());
        this.f6648L.load(dCloudAOLSlotBuild, new d());
    }

    /* JADX INFO: renamed from: w */
    public void m7044w() {
        if (this.f6649M) {
            DCIntAOL dCIntAOL = this.f6648L;
            if (dCIntAOL == null || !dCIntAOL.isValid()) {
                return;
            }
            this.f6648L.show(mo6852a());
            return;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        int i = this.f6637A;
        if (i <= 0) {
            i = 2500;
        }
        this.f6647K = jElapsedRealtime + ((long) i);
        this.f6650N = true;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p090e.C2532b
    /* JADX INFO: renamed from: b */
    protected void mo6987b(final RelativeLayout relativeLayout, final FrameLayout.LayoutParams layoutParams) {
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.d.a$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m7023c(relativeLayout, layoutParams);
            }
        });
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p091f.C2533a, io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a
    /* JADX INFO: renamed from: c */
    protected void mo6859c(List<DCBaseAOL> list) {
        super.mo6859c(list);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p090e.C2532b, io.dcloud.p058h.p066c.p070c.p078e.AbstractRunnableC2512c
    /* JADX INFO: renamed from: d */
    protected int mo6875d() {
        if (this.f6643G) {
            return 3;
        }
        return super.mo6875d();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public /* synthetic */ void m7023c(RelativeLayout relativeLayout, FrameLayout.LayoutParams layoutParams) {
        InterfaceC2515c interfaceC2515c = this.f6632s;
        if (interfaceC2515c instanceof InterfaceC2535b) {
            ((InterfaceC2535b) interfaceC2515c).redBag(relativeLayout, layoutParams);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.d.a$a */
    class a extends C2532b.b {

        /* JADX INFO: renamed from: d */
        final /* synthetic */ boolean f6652d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(boolean z) {
            super();
            this.f6652d = z;
        }

        @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p090e.C2532b.b, io.dcloud.p058h.p066c.p070c.p072b.C2491a.b
        /* JADX INFO: renamed from: a */
        public void mo6757a(JSONArray jSONArray) {
            if (jSONArray == null || jSONArray.length() <= 0) {
                return;
            }
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optString("action", "").equals("redPackage")) {
                    C2534a.this.m6988b(jSONObjectOptJSONObject);
                }
            }
        }

        @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p090e.C2532b.b, io.dcloud.p058h.p066c.p070c.p072b.C2491a.b, io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6626a(JSONObject jSONObject) {
            if (jSONObject == null || jSONObject.length() == 0) {
                C2534a.this.mo6853a(-5001, AOLErrorUtil.getErrorMsg(-5001));
                return;
            }
            SplashAOLConfig splashAOLConfigM6989t = C2534a.this.m6989t();
            InterfaceC2535b interfaceC2535b = C2534a.this.f6640D;
            if (interfaceC2535b != null) {
                try {
                    interfaceC2535b.mo7047a(jSONObject);
                    splashAOLConfigM6989t = C2534a.this.f6640D.mo7049b();
                    if (!C2534a.this.f6640D.mo7048a()) {
                        super.mo6625a(-5000, "");
                        return;
                    }
                } catch (Exception unused) {
                }
                if (!C2664a.m7483d(C2534a.this.mo6852a())) {
                    super.mo6625a(-5000, "");
                    return;
                }
            }
            if (splashAOLConfigM6989t != null) {
                C2534a.this.m6872a(new DCloudAOLSlot.Builder().height(splashAOLConfigM6989t.getHeight()).width(splashAOLConfigM6989t.getWidth()).build());
            }
            if (this.f6652d && C2649a.m7407b().m7413c().contains(Const.TYPE_HW)) {
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("cfgs");
                ArrayList arrayList = new ArrayList();
                if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
                    for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                        JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                        if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optString(ContextChain.TAG_PRODUCT).equals(Const.TYPE_HW)) {
                            arrayList.add(Integer.valueOf(i));
                        }
                    }
                    if (arrayList.size() > 0) {
                        Iterator it = arrayList.iterator();
                        while (it.hasNext()) {
                            jSONArrayOptJSONArray.remove(((Integer) it.next()).intValue());
                        }
                        try {
                            jSONObject.put("cfgs", jSONArrayOptJSONArray);
                        } catch (JSONException unused2) {
                        }
                    }
                }
            }
            super.mo6626a(jSONObject);
        }

        @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p090e.C2532b.b, io.dcloud.p058h.p066c.p070c.p072b.C2491a.b, io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6625a(int i, String str) {
            super.mo6625a(i, str);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p091f.C2533a, io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a
    /* JADX INFO: renamed from: a */
    protected void mo6854a(int i, String str, JSONArray jSONArray) {
        super.mo6854a(i, str, jSONArray);
    }

    /* JADX INFO: renamed from: a */
    public void m7041a(SplashAOLConfig splashAOLConfig, DCSplashAOLLoadListener dCSplashAOLLoadListener, boolean z) {
        this.f6645I = null;
        this.f6643G = z;
        m6871a(new a(z));
        m7015a(dCSplashAOLLoadListener, z);
        this.f6646J = SystemClock.elapsedRealtime();
        this.f6651z = false;
        this.f6644H = false;
        super.m6986a(splashAOLConfig, this.f6640D);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p090e.C2532b
    /* JADX INFO: renamed from: a */
    public void mo6985a(ViewGroup viewGroup) {
        m7005a(new b());
        super.mo6985a(viewGroup);
    }

    /* JADX INFO: renamed from: a */
    public void m7040a(View view) {
        GGSplashView gGSplashView = this.f6645I;
        if (gGSplashView != null) {
            gGSplashView.onWillCloseSplash();
        }
    }

    /* JADX INFO: renamed from: a */
    public View m7038a(Activity activity, String str, ICallBack iCallBack) {
        if (!this.f6651z || !this.f6644H) {
            return null;
        }
        if (this.f6645I == null) {
            GGSplashView gGSplashView = new GGSplashView(activity);
            this.f6645I = gGSplashView;
            gGSplashView.showAd(this);
        }
        if (this.f6639C) {
            this.f6645I.getBottomIcon().setVisibility(8);
        }
        this.f6645I.setPullTime(this.f6646J);
        this.f6645I.setAppid(str);
        this.f6645I.setCallBack(iCallBack);
        return this.f6645I;
    }

    /* JADX INFO: renamed from: a */
    public void m7039a(final Activity activity, String str, final ViewGroup viewGroup) {
        m7043v();
        if (this.f6651z && this.f6644H) {
            m7038a(activity, str, new ICallBack() { // from class: io.dcloud.h.c.d.a$$ExternalSyntheticLambda0
                @Override // io.dcloud.common.DHInterface.ICallBack
                public final Object onCallBack(int i, Object obj) {
                    return this.f$0.m7010a(viewGroup, activity, i, obj);
                }
            });
            viewGroup.addView(this.f6645I);
            if (BaseInfo.sGlobalFullScreen) {
                return;
            }
            Window window = activity.getWindow();
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.flags |= 1024;
            if (QueryNotchTool.hasNotchInScreen(activity) && Build.VERSION.SDK_INT >= 28) {
                attributes.layoutInDisplayCutoutMode = 1;
            }
            window.setAttributes(attributes);
            return;
        }
        m7044w();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public /* synthetic */ Object m7010a(ViewGroup viewGroup, Activity activity, int i, Object obj) {
        viewGroup.removeView(this.f6645I);
        if (!BaseInfo.sGlobalFullScreen) {
            Window window = activity.getWindow();
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.flags &= -1025;
            if (QueryNotchTool.hasNotchInScreen(activity) && Build.VERSION.SDK_INT >= 28) {
                attributes.layoutInDisplayCutoutMode = 0;
            }
            window.setAttributes(attributes);
        }
        m7044w();
        return null;
    }

    /* JADX INFO: renamed from: a */
    public boolean m7042a(long j) {
        long j2;
        try {
            j2 = Long.parseLong(this.f6642F);
        } catch (Exception unused) {
            j2 = 0;
        }
        if (j2 <= 0) {
            j2 = 180000;
        }
        return j + j2 < SystemClock.elapsedRealtime() && ("1".equals(this.f6641E) || !TextUtils.isEmpty(this.f6638B));
    }

    /* JADX INFO: renamed from: a */
    private void m7015a(DCSplashAOLLoadListener dCSplashAOLLoadListener, boolean z) {
        this.f6640D = new e(dCSplashAOLLoadListener, z);
    }
}
