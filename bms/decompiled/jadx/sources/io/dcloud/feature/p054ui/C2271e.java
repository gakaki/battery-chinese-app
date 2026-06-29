package io.dcloud.feature.p054ui;

import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsoluteLayout;
import android.widget.FrameLayout;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.p029ui.AdaWebview;
import io.dcloud.common.adapter.p029ui.webview.WebResUtil;
import io.dcloud.common.adapter.util.AnimOptions;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.MobilePhoneModel;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.adapter.util.ViewOptions;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.nineoldandroids.animation.Animator;
import io.dcloud.nineoldandroids.animation.ValueAnimator;
import io.dcloud.nineoldandroids.view.ViewHelper;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.feature.ui.e */
/* JADX INFO: loaded from: classes2.dex */
public class C2271e {

    /* JADX INFO: renamed from: a */
    private static HashMap<String, String> f6055a;

    /* JADX INFO: renamed from: b */
    AbsMgr f6056b;

    /* JADX INFO: renamed from: c */
    HashMap<String, C2267a> f6057c = new HashMap<>(1);

    /* JADX INFO: renamed from: d */
    final boolean f6058d = false;

    /* JADX INFO: renamed from: e */
    String f6059e;

    /* JADX INFO: renamed from: io.dcloud.feature.ui.e$a */
    class a implements MessageHandler.IMessages {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C2267a f6060a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ C2269c f6061b;

        a(C2267a c2267a, C2269c c2269c) {
            this.f6060a = c2267a;
            this.f6061b = c2269c;
        }

        @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
        public void execute(Object obj) {
            this.f6060a.m6223g(this.f6061b);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.e$b */
    class b implements ValueAnimator.AnimatorUpdateListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ View f6063a;

        b(View view) {
            this.f6063a = view;
        }

        @Override // io.dcloud.nineoldandroids.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            if (!(this.f6063a.getLayoutParams() instanceof AbsoluteLayout.LayoutParams)) {
                if (this.f6063a.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                    ViewHelper.setX(this.f6063a, ((Float) valueAnimator.getAnimatedValue()).floatValue());
                    return;
                }
                return;
            }
            AbsoluteLayout.LayoutParams layoutParams = (AbsoluteLayout.LayoutParams) this.f6063a.getLayoutParams();
            layoutParams.height = this.f6063a.getHeight();
            layoutParams.width = this.f6063a.getWidth();
            try {
                ViewHelper.setX(this.f6063a, ((Integer) valueAnimator.getAnimatedValue()).intValue());
            } catch (Exception unused) {
                ViewHelper.setX(this.f6063a, ((Float) valueAnimator.getAnimatedValue()).floatValue());
            }
            this.f6063a.requestLayout();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.e$c */
    class c implements Animator.AnimatorListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ View f6065a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ C2269c f6066b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6067c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6068d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ String f6069e;

        c(View view, C2269c c2269c, IWebview iWebview, String str, String str2) {
            this.f6065a = view;
            this.f6066b = c2269c;
            this.f6067c = iWebview;
            this.f6068d = str;
            this.f6069e = str2;
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationCancel(Animator animator) {
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            C2269c c2269c;
            if (this.f6065a == null || (c2269c = this.f6066b) == null || c2269c.m6292r() == null) {
                return;
            }
            int iM6296a = C2271e.this.m6296a(this.f6065a);
            int width = this.f6065a.getWidth();
            if (iM6296a >= PlatformUtil.SCREEN_WIDTH(this.f6065a.getContext()) || iM6296a <= (-width)) {
                this.f6066b.f6020z.popFromViewStack();
            }
            if (this.f6067c != null && !TextUtils.isEmpty(this.f6068d)) {
                String strM6287m = this.f6066b.m6287m();
                if (TextUtils.isEmpty(strM6287m)) {
                    strM6287m = "";
                }
                Deprecated_JSUtil.execCallback(this.f6067c, this.f6068d, StringUtil.format("{\"id\":\"%s\",\"target\":%s}", strM6287m, this.f6066b.mo6242h()), JSUtil.f5263OK, true, true);
            }
            if (TextUtils.isEmpty(this.f6069e)) {
                return;
            }
            if ("hide".equals(this.f6069e)) {
                C2269c c2269c2 = this.f6066b;
                c2269c2.mo6228a(c2269c2.m6292r(), "hide", JSONUtil.createJSONArray("[null,null,null]"));
            } else if (AbsoluteConst.EVENTS_CLOSE.equals(this.f6069e)) {
                C2269c c2269c3 = this.f6066b;
                c2269c3.mo6228a(c2269c3.m6292r(), AbsoluteConst.EVENTS_CLOSE, JSONUtil.createJSONArray("[null,null,null]"));
            }
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationRepeat(Animator animator) {
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.e$d */
    static /* synthetic */ class d {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f6071a;

        static {
            int[] iArr = new int[e.values().length];
            f6071a = iArr;
            try {
                iArr[e.findWindowByName.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f6071a[e.getTopWebview.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f6071a[e.prefetchURL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f6071a[e.prefetchURLs.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f6071a[e.enumWindow.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f6071a[e.getWapLaunchWebview.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f6071a[e.getLaunchWebview.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f6071a[e.getSecondWebview.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f6071a[e.currentWebview.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f6071a[e.createView.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f6071a[e.setcallbackid.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f6071a[e.debug.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                f6071a[e.defaultHardwareAccelerated.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                f6071a[e.startAnimation.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                f6071a[e.getDisplayWebview.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                f6071a[e.__callNativeModuleSync.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                f6071a[e.postMessageToUniNView.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.e$e */
    private enum e {
        findWindowByName,
        enumWindow,
        getLaunchWebview,
        getWapLaunchWebview,
        currentWebview,
        getTopWebview,
        createView,
        setcallbackid,
        debug,
        setLogs,
        isLogs,
        defaultHardwareAccelerated,
        startAnimation,
        getSecondWebview,
        getDisplayWebview,
        updateAppFrameViews,
        prefetchURL,
        prefetchURLs,
        postMessageToUniNView,
        __callNativeModuleSync
    }

    C2271e(AbsMgr absMgr, String str) {
        this.f6056b = null;
        this.f6056b = absMgr;
        this.f6059e = str;
        m6302a();
    }

    /* JADX INFO: renamed from: c */
    public static String m6305c(String str) {
        return TextUtils.isEmpty(str) ? "" : str.startsWith("./") ? str.substring(2) : str.startsWith("../") ? str.substring(3) : str.startsWith(".../") ? str.substring(4) : str;
    }

    /* JADX INFO: renamed from: b */
    public synchronized String m6307b(IWebview iWebview, String str, JSONArray jSONArray) {
        return m6306a(iWebview, str, jSONArray);
    }

    /* JADX WARN: Can't wrap try/catch for region: R(23:367|7|8|(3:394|10|(1:12)(11:13|(2:15|(1:17))(2:18|(2:20|(1:22))(2:23|(1:27)))|28|378|59|62|63|375|(5:384|65|66|(2:68|(2:377|SW:70)(4:179|180|(2:182|186)|187))(3:183|(2:185|186)|187)|188)(8:196|382|197|(4:199|(1:201)(2:202|(2:204|207)(1:205))|206|207)(6:211|212|213|(2:215|(8:217|(1:219)(1:220)|221|(2:224|222)|397|225|(1:227)|236)(3:228|342|399))(8:230|231|232|390|233|372|(1:235)(3:240|241|(16:380|243|(1:245)|246|247|248|(2:250|(1:252))(1:254)|253|255|256|386|257|(1:259)|260|(1:262)(2:263|(1:265))|266)(4:273|274|366|(4:276|364|277|(6:279|(2:388|281)|285|286|287|(1:289)))(5:295|370|296|373|(2:298|(13:300|301|395|302|303|(1:307)|308|309|(1:311)(1:312)|(2:314|315)|316|317|(4:319|320|321|(3:323|(1:325)|326)(2:327|(1:329)(2:330|(3:332|(1:334)|335)(1:336))))))(2:339|(3:341|342|399)))))|236)|343|400)|358|359|360|398)|374|361))(1:32)|(1:36)|392|37|(1:39)(1:40)|41|(1:43)(1:44)|45|(1:47)(1:48)|49|(2:51|52)(2:53|(2:56|57))|58|378|59|62|63|375|(0)(0)|374|361) */
    /* JADX WARN: Code restructure failed: missing block: B:190:0x04b5, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:191:0x04b6, code lost:
    
        r15 = r30;
        r11 = r31;
        r1 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:209:0x0528, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:352:0x0904, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:353:0x0905, code lost:
    
        r15 = r30;
        r11 = r31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:61:0x013f, code lost:
    
        r1 = null;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0366 A[Catch: Exception -> 0x0471, TryCatch #9 {Exception -> 0x0471, blocks: (B:91:0x01f7, B:121:0x02c7, B:124:0x02fa, B:136:0x0324, B:142:0x0366, B:144:0x0377, B:129:0x030c, B:131:0x0314, B:132:0x0319, B:134:0x031d, B:145:0x038d, B:146:0x0399, B:156:0x03cc, B:157:0x03d1, B:159:0x03dd, B:160:0x03e8, B:161:0x0417, B:163:0x0421, B:164:0x0426, B:165:0x0446, B:167:0x044c, B:168:0x0451, B:170:0x0457, B:171:0x045c, B:173:0x0462, B:175:0x046a, B:147:0x03a3, B:149:0x03b1, B:150:0x03b9, B:152:0x03c1), top: B:377:0x015b, inners: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:144:0x0377 A[Catch: Exception -> 0x0471, TryCatch #9 {Exception -> 0x0471, blocks: (B:91:0x01f7, B:121:0x02c7, B:124:0x02fa, B:136:0x0324, B:142:0x0366, B:144:0x0377, B:129:0x030c, B:131:0x0314, B:132:0x0319, B:134:0x031d, B:145:0x038d, B:146:0x0399, B:156:0x03cc, B:157:0x03d1, B:159:0x03dd, B:160:0x03e8, B:161:0x0417, B:163:0x0421, B:164:0x0426, B:165:0x0446, B:167:0x044c, B:168:0x0451, B:170:0x0457, B:171:0x045c, B:173:0x0462, B:175:0x046a, B:147:0x03a3, B:149:0x03b1, B:150:0x03b9, B:152:0x03c1), top: B:377:0x015b, inners: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:196:0x04c6  */
    /* JADX WARN: Removed duplicated region for block: B:384:0x014a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r11v10 */
    /* JADX WARN: Type inference failed for: r11v11 */
    /* JADX WARN: Type inference failed for: r11v12 */
    /* JADX WARN: Type inference failed for: r11v18 */
    /* JADX WARN: Type inference failed for: r11v19 */
    /* JADX WARN: Type inference failed for: r11v20 */
    /* JADX WARN: Type inference failed for: r11v22, types: [org.json.JSONArray] */
    /* JADX WARN: Type inference failed for: r11v26 */
    /* JADX WARN: Type inference failed for: r11v27 */
    /* JADX WARN: Type inference failed for: r11v28 */
    /* JADX WARN: Type inference failed for: r11v29 */
    /* JADX WARN: Type inference failed for: r11v4, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r11v6, types: [java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r11v9 */
    /* JADX WARN: Type inference failed for: r12v3 */
    /* JADX WARN: Type inference failed for: r12v4, types: [io.dcloud.feature.ui.a] */
    /* JADX WARN: Type inference failed for: r12v6 */
    /* JADX WARN: Type inference failed for: r13v19, types: [java.lang.Object, java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r13v20, types: [java.lang.Object, java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r15v10 */
    /* JADX WARN: Type inference failed for: r15v11 */
    /* JADX WARN: Type inference failed for: r15v12 */
    /* JADX WARN: Type inference failed for: r15v26 */
    /* JADX WARN: Type inference failed for: r15v28 */
    /* JADX WARN: Type inference failed for: r15v29 */
    /* JADX WARN: Type inference failed for: r15v3, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r15v31 */
    /* JADX WARN: Type inference failed for: r15v34 */
    /* JADX WARN: Type inference failed for: r15v35 */
    /* JADX WARN: Type inference failed for: r15v36 */
    /* JADX WARN: Type inference failed for: r15v6 */
    /* JADX WARN: Type inference failed for: r15v8 */
    /* JADX WARN: Type inference failed for: r1v117, types: [io.dcloud.feature.ui.b, io.dcloud.feature.ui.c] */
    /* JADX WARN: Type inference failed for: r1v136, types: [io.dcloud.common.DHInterface.AbsMgr, io.dcloud.common.DHInterface.IMgr] */
    /* JADX WARN: Type inference failed for: r1v148, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r1v153, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r1v42, types: [io.dcloud.feature.ui.b] */
    /* JADX WARN: Type inference failed for: r1v74, types: [io.dcloud.common.DHInterface.AbsMgr, io.dcloud.common.DHInterface.IMgr] */
    /* JADX WARN: Type inference failed for: r1v75, types: [io.dcloud.common.DHInterface.AbsMgr, io.dcloud.common.DHInterface.IMgr] */
    /* JADX WARN: Type inference failed for: r28v0, types: [io.dcloud.feature.ui.e] */
    /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v12, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v48, types: [io.dcloud.feature.ui.a] */
    /* JADX WARN: Type inference failed for: r2v62, types: [io.dcloud.feature.ui.a] */
    /* JADX WARN: Type inference failed for: r2v67, types: [io.dcloud.feature.ui.b, io.dcloud.feature.ui.c, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v75, types: [io.dcloud.feature.ui.a] */
    /* JADX WARN: Type inference failed for: r2v86, types: [io.dcloud.feature.ui.a] */
    /* JADX WARN: Type inference failed for: r2v95, types: [io.dcloud.feature.ui.a] */
    /* JADX WARN: Type inference failed for: r3v59, types: [java.lang.Object, java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r3v60, types: [io.dcloud.feature.ui.a] */
    /* JADX WARN: Type inference failed for: r3v9, types: [io.dcloud.feature.ui.a] */
    /* JADX WARN: Type inference failed for: r4v50, types: [io.dcloud.common.DHInterface.AbsMgr, io.dcloud.common.DHInterface.IMgr] */
    /* JADX WARN: Type inference failed for: r6v22, types: [java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r6v24, types: [java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r7v23, types: [io.dcloud.feature.ui.b, io.dcloud.feature.ui.d] */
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
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String m6306a(IWebview iWebview, String str, JSONArray jSONArray) {
        String str2;
        String str3;
        Exception exc;
        String strMo6228a;
        ?? r15;
        ?? r11;
        String string;
        String string2;
        JSONArray jSONArray2;
        String string3;
        JSONArray jSONArray3;
        IApp iAppObtainApp;
        ?? ObtainAppId;
        C2267a c2267a;
        ?? r152;
        ?? r112;
        String str4;
        ?? r12;
        IApp iApp;
        ?? r153;
        String strMo6242h;
        View view;
        int i;
        String string4;
        int x;
        C2269c c2269c;
        boolean z;
        int i2;
        View viewObtainMainView;
        C2269c c2269cM6200a;
        String str5;
        View view2;
        C2269c c2269c2;
        String str6;
        int i3;
        boolean z2;
        C2269c c2269cM6200a2;
        String uniNViewId;
        IFrameView iFrameView;
        String str7;
        JSONArray jSONArray4;
        String str8;
        String strMo6228a2;
        JSONArray jSONArray5 = jSONArray;
        try {
            string = JSONUtil.getString(jSONArray5, 0);
            string2 = JSONUtil.getString(jSONArray5, 1);
            jSONArray2 = JSONUtil.getJSONArray(jSONArray5, 2);
            string3 = JSONUtil.getString(jSONArray2, 0);
            jSONArray3 = JSONUtil.getJSONArray(jSONArray2, 1);
            iAppObtainApp = iWebview.obtainApp();
        } catch (Exception e2) {
            e = e2;
        }
        if (iAppObtainApp == null) {
            return null;
        }
        try {
            ObtainAppId = iAppObtainApp.obtainAppId();
            c2267a = this.f6057c.get(ObtainAppId);
        } catch (Exception e3) {
            e = e3;
            jSONArray5 = jSONArray;
            str2 = str;
        }
        if (c2267a != null) {
            try {
                str4 = "NWindow";
            } catch (Exception e4) {
                r152 = str;
                r112 = jSONArray;
                exc = e4;
                strMo6228a = null;
                r11 = r112;
                r15 = r152;
                Logger.m5247e("UIWidgetMgr", "pActionName=" + r15 + ";pJsArgs=" + r11);
                exc.printStackTrace();
                return strMo6228a;
            }
            if (c2267a.f5951f.obtainAppStatus() != 1) {
                if (iWebview.obtainFrameView().getFrameType() == 3) {
                    if (!c2267a.f5954i) {
                        m6309b(ObtainAppId, c2267a, iWebview.obtainFrameView());
                        c2267a.f5954i = true;
                    }
                } else if (iWebview.obtainFrameView().getFrameType() == 2) {
                    if (!c2267a.f5953h) {
                        m6309b(ObtainAppId, c2267a, iWebview.obtainFrameView());
                        c2267a.f5953h = true;
                    }
                } else if (iWebview.obtainFrameView().getFrameType() == 7 && !c2267a.f5955j) {
                    m6304a(ObtainAppId, c2267a, iWebview.obtainFrameView());
                    c2267a.f5955j = true;
                }
                r12 = c2267a;
                iApp = iAppObtainApp;
                e eVarValueOf = e.valueOf(string2);
                if (PdrUtil.isEquals("UI", string)) {
                    String str9 = str4;
                    try {
                        if (!PdrUtil.isEquals(str9, string)) {
                            if (!PdrUtil.isEquals("WebviewGroup", string)) {
                                String str10 = string3;
                                r153 = 6;
                                try {
                                    try {
                                        if (TextUtils.equals(str, "updateAppFrameViews")) {
                                            r12.m6224i();
                                        } else if (TextUtils.equals(str, "n_createDirectWebview")) {
                                            try {
                                                jSONArray4 = new JSONArray();
                                                jSONArray4.put(iWebview.obtainApp().obtainWebAppIntent().getStringExtra(IntentConst.DIRECT_PAGE));
                                                JSONObject jSONObjectObtainThridInfo = iWebview.obtainApp().obtainThridInfo(IApp.ConfigProperty.ThridInfo.DirectPageJsonData);
                                                if (jSONObjectObtainThridInfo == null) {
                                                    jSONObjectObtainThridInfo = new JSONObject();
                                                }
                                                jSONObjectObtainThridInfo.put("winType", 5);
                                                jSONArray4.put(jSONObjectObtainThridInfo);
                                                jSONObjectObtainThridInfo.put("backButtonAutoControl", "quit");
                                                JSONObject jSONObjectOptJSONObject = jSONObjectObtainThridInfo.optJSONObject("extras");
                                                if (jSONObjectOptJSONObject == null) {
                                                    jSONObjectOptJSONObject = new JSONObject();
                                                    jSONObjectOptJSONObject.put("__wap2app_type", "direct");
                                                } else if (!jSONObjectOptJSONObject.has("__wap2app_type")) {
                                                    jSONObjectOptJSONObject.put("__wap2app_type", "direct");
                                                }
                                                jSONArray4.put(4, jSONObjectOptJSONObject);
                                                str7 = str;
                                            } catch (Exception e5) {
                                                e = e5;
                                                str7 = str;
                                            }
                                            try {
                                                C2269c c2269cM6300a = m6300a(r12, iWebview, jSONArray4, iApp, str10, false);
                                                if (str10 == null) {
                                                    c2269cM6300a.f5976l = String.valueOf(c2269cM6300a.f6020z.hashCode());
                                                }
                                                c2269cM6300a.f5992G = true;
                                                c2269cM6300a.f5995J = true;
                                                C2269c c2269cM6198a = r12.m6198a(4);
                                                if (c2269cM6198a != null) {
                                                    c2269cM6300a.f6016v = c2269cM6198a.f6016v + 2;
                                                } else {
                                                    C2269c c2269cM6198a2 = r12.m6198a(2);
                                                    if (c2269cM6198a2 != null) {
                                                        c2269cM6300a.f6016v = c2269cM6198a2.f6016v + 2;
                                                    }
                                                }
                                                r12.m6204a(ObtainAppId, c2269cM6300a, r12.m6212c(c2269cM6300a));
                                                this.f6056b.processEvent(IMgr.MgrType.WindowMgr, 1, new Object[]{c2269cM6300a.f6020z, Boolean.FALSE});
                                            } catch (Exception e6) {
                                                e = e6;
                                                r112 = jSONArray;
                                                exc = e;
                                                r152 = str7;
                                                strMo6228a = null;
                                                r11 = r112;
                                                r15 = r152;
                                                Logger.m5247e("UIWidgetMgr", "pActionName=" + r15 + ";pJsArgs=" + r11);
                                                exc.printStackTrace();
                                                return strMo6228a;
                                            }
                                        } else {
                                            str3 = "id";
                                            try {
                                                if (TextUtils.equals(str, "n_createHDWebview")) {
                                                    ObtainAppId = jSONArray;
                                                    try {
                                                        JSONObject jSONObjectOptJSONObject2 = ObtainAppId.optJSONObject(3);
                                                        if (jSONObjectOptJSONObject2 != null) {
                                                            String strOptString = jSONObjectOptJSONObject2.optString("url", null);
                                                            JSONArray jSONArray6 = new JSONArray();
                                                            if (!jSONObjectOptJSONObject2.isNull("js")) {
                                                                try {
                                                                    String strOptString2 = jSONObjectOptJSONObject2.optString("js");
                                                                    jSONObjectOptJSONObject2.remove("js");
                                                                    String str11 = iApp.obtainAppTempPath() + strOptString2.hashCode();
                                                                    DHFile.writeFile(strOptString2.getBytes(), 0, str11);
                                                                    jSONObjectOptJSONObject2.put("preloadjs", str11);
                                                                } catch (Exception e7) {
                                                                    e = e7;
                                                                    exc = e;
                                                                    r152 = str;
                                                                    r112 = ObtainAppId;
                                                                    strMo6228a = null;
                                                                    r11 = r112;
                                                                    r15 = r152;
                                                                    Logger.m5247e("UIWidgetMgr", "pActionName=" + r15 + ";pJsArgs=" + r11);
                                                                    exc.printStackTrace();
                                                                    return strMo6228a;
                                                                }
                                                            }
                                                            jSONArray6.put(strOptString);
                                                            jSONObjectOptJSONObject2.put("name", jSONObjectOptJSONObject2.optString("id", iApp.obtainAppId() + "__hd" + strOptString.hashCode()));
                                                            jSONObjectOptJSONObject2.put("winType", 6);
                                                            jSONArray6.put(jSONObjectOptJSONObject2);
                                                            C2269c c2269cM6300a2 = m6300a(r12, iWebview, jSONArray6, iApp, str10, false);
                                                            if (str10 == null) {
                                                                c2269cM6300a2.f5976l = String.valueOf(c2269cM6300a2.f6020z.hashCode());
                                                            }
                                                        }
                                                    } catch (Exception e8) {
                                                        e = e8;
                                                        r153 = str;
                                                        exc = e;
                                                        r112 = ObtainAppId;
                                                        r152 = r153;
                                                        strMo6228a = null;
                                                        r11 = r112;
                                                        r15 = r152;
                                                        Logger.m5247e("UIWidgetMgr", "pActionName=" + r15 + ";pJsArgs=" + r11);
                                                        exc.printStackTrace();
                                                        return strMo6228a;
                                                    }
                                                } else {
                                                    str2 = str;
                                                    jSONArray5 = jSONArray;
                                                    try {
                                                        try {
                                                            if (TextUtils.equals(str2, "n_createSecondWebview")) {
                                                                IApp iApp2 = iApp;
                                                                JSONObject jSONObjectObtainThridInfo2 = iApp2.obtainThridInfo(IApp.ConfigProperty.ThridInfo.SecondWebviewJsonData);
                                                                if (jSONObjectObtainThridInfo2 != null) {
                                                                    try {
                                                                        String strOptString3 = jSONObjectObtainThridInfo2.optString(IApp.ConfigProperty.CONFIG_LAUNCH_PATH, null);
                                                                        String strOptString4 = jSONObjectObtainThridInfo2.optString("mode", "front");
                                                                        JSONArray jSONArray7 = new JSONArray();
                                                                        jSONArray7.put(strOptString3);
                                                                        jSONObjectObtainThridInfo2.put("name", jSONObjectObtainThridInfo2.optString("id", iApp2.obtainAppId() + "__second"));
                                                                        if ("child".equals(strOptString4) && !jSONObjectObtainThridInfo2.has("position")) {
                                                                            jSONObjectObtainThridInfo2.put("position", AbsoluteConst.JSON_VALUE_POSITION_ABSOLUTE);
                                                                        }
                                                                        jSONObjectObtainThridInfo2.put("winType", 4);
                                                                        jSONArray7.put(jSONObjectObtainThridInfo2);
                                                                        boolean z3 = r12.m6198a(4) != null;
                                                                        if (str10 == null) {
                                                                            str10 = iApp2.obtainAppId() + "__second";
                                                                        }
                                                                        ?? M6300a = m6300a(r12, iWebview, jSONArray7, iApp2, str10, false);
                                                                        if (!z3) {
                                                                            M6300a.f5992G = true;
                                                                            M6300a.f5995J = true;
                                                                            str8 = null;
                                                                            ?? M6200a = r12.m6200a(String.valueOf(iWebview.obtainFrameView().hashCode()), null, null);
                                                                            int iIndexOf = r12.f5947b.indexOf(M6200a);
                                                                            if ("behind".equals(strOptString4)) {
                                                                                int i4 = iIndexOf - 1;
                                                                                M6300a.f6016v = M6200a.f6016v - 1;
                                                                                if (i4 < 0) {
                                                                                    i4 = 0;
                                                                                }
                                                                                r12.m6204a(ObtainAppId, M6300a, i4);
                                                                            } else if ("parent".equals(strOptString4)) {
                                                                                M6200a.m6240f();
                                                                                M6300a.m6267a(M6200a);
                                                                                r12.m6204a(ObtainAppId, M6300a, r12.m6212c(M6300a));
                                                                                AbsMgr absMgr = this.f6056b;
                                                                                IMgr.MgrType mgrType = IMgr.MgrType.WindowMgr;
                                                                                Boolean bool = Boolean.FALSE;
                                                                                absMgr.processEvent(mgrType, 1, new Object[]{M6300a.f6020z, bool, bool});
                                                                            } else if ("child".equals(strOptString4)) {
                                                                                ViewOptions viewOptionsObtainFrameOptions = ((AdaFrameView) iWebview.obtainFrameView()).obtainFrameOptions();
                                                                                if (viewOptionsObtainFrameOptions.mJsonViewOption == null) {
                                                                                    viewOptionsObtainFrameOptions.updateViewData(new JSONObject("{\"width\":\"100%\",\"height\":\"100%\"}"));
                                                                                }
                                                                                M6200a.m6267a(M6300a);
                                                                                r12.m6204a(ObtainAppId, M6300a, r12.m6212c(M6300a));
                                                                            } else {
                                                                                M6300a.f6016v = M6200a.f6016v + 1;
                                                                                r12.m6204a(ObtainAppId, M6300a, iIndexOf + 1);
                                                                                AbsMgr absMgr2 = this.f6056b;
                                                                                IMgr.MgrType mgrType2 = IMgr.MgrType.WindowMgr;
                                                                                Boolean bool2 = Boolean.FALSE;
                                                                                absMgr2.processEvent(mgrType2, 1, new Object[]{M6300a.f6020z, bool2, bool2});
                                                                            }
                                                                        }
                                                                    } catch (Exception e9) {
                                                                        e = e9;
                                                                        str3 = null;
                                                                    }
                                                                }
                                                            } else {
                                                                str8 = null;
                                                                AbstractC2268b abstractC2268bM6197a = r12.m6197a(str10);
                                                                if (abstractC2268bM6197a != null) {
                                                                    strMo6228a2 = abstractC2268bM6197a.mo6228a(iWebview, string2, jSONArray3);
                                                                    return strMo6228a2;
                                                                }
                                                            }
                                                        } catch (Exception e10) {
                                                            e = e10;
                                                        }
                                                    } catch (Exception e11) {
                                                        e = e11;
                                                        str3 = null;
                                                    }
                                                }
                                            } catch (Exception e12) {
                                                e = e12;
                                            }
                                        }
                                        str8 = null;
                                    } catch (Exception e13) {
                                        e = e13;
                                        ObtainAppId = jSONArray;
                                    }
                                } catch (Exception e14) {
                                    e = e14;
                                    jSONArray5 = jSONArray;
                                    str2 = str;
                                }
                            } else {
                                if (!"createGroup".equals(string2)) {
                                    strMo6228a2 = r12.m6197a(string3).mo6228a(iWebview, string2, jSONArray3);
                                    return strMo6228a2;
                                }
                                ArrayList arrayList = new ArrayList();
                                JSONArray jSONArray8 = JSONUtil.getJSONArray(jSONArray3, 0);
                                JSONObject jSONObject = JSONUtil.getJSONObject(jSONArray3, 1);
                                JSONObject jSONObject2 = jSONObject == null ? new JSONObject("{}") : jSONObject;
                                int i5 = 0;
                                while (i5 < jSONArray8.length()) {
                                    C2269c c2269cM6300a3 = m6300a(r12, iWebview, JSONUtil.getJSONArray(JSONUtil.getJSONArray(jSONArray8, i5), 1), iApp, string3, true);
                                    c2269cM6300a3.m6274b(true);
                                    arrayList.add(c2269cM6300a3.f6020z);
                                    i5++;
                                    jSONObject2 = jSONObject2;
                                    jSONArray8 = jSONArray8;
                                    string3 = string3;
                                }
                                JSONObject jSONObject3 = jSONObject2;
                                String str12 = string3;
                                ?? c2270d = new C2270d("WebviewGroup", arrayList, jSONObject3);
                                IFrameView iFrameView2 = (IFrameView) this.f6056b.processEvent(IMgr.MgrType.WindowMgr, 3, new Object[]{1, iApp, new Object[]{jSONObject3}, iWebview.obtainFrameView(), c2270d, arrayList});
                                c2270d.m6293a(iFrameView2);
                                c2270d.m6230a(iWebview.getActivity(), r12, iWebview, str12, jSONObject3);
                                c2270d.f5973i.put(iWebview.getWebviewANID(), jSONArray3.getString(2));
                                r12.m6203a(str12, c2270d);
                                if (DeviceInfo.sDeviceSdkVer >= 11) {
                                    r12.m6208b(iFrameView2);
                                }
                                str8 = null;
                            }
                            return str8;
                        }
                        r12.m6215c(iWebview);
                        if (str9.equals(string2)) {
                            m6300a(r12, iWebview, jSONArray3, iApp, string3, false);
                        } else {
                            C2269c c2269cM6200a3 = r12.m6200a(string3, string3, null);
                            if (c2269cM6200a3 != null) {
                                strMo6228a = c2269cM6200a3.mo6228a(iWebview, string2, jSONArray3);
                                r12.m6222g();
                            } else {
                                Logger.m5247e(Logger.MAIN_TAG, ObtainAppId + " App not found NWindow ;uuid=" + string3 + ";_action=" + string2 + ";at " + iWebview.obtainFullUrl());
                            }
                        }
                        strMo6228a = null;
                        r12.m6222g();
                    } catch (Exception e15) {
                        e = e15;
                        str2 = str;
                        jSONArray5 = jSONArray;
                    }
                    str3 = null;
                    exc = e;
                    strMo6228a = str3;
                    r11 = jSONArray5;
                    r15 = str2;
                    Logger.m5247e("UIWidgetMgr", "pActionName=" + r15 + ";pJsArgs=" + r11);
                    exc.printStackTrace();
                    return strMo6228a;
                }
                try {
                    r12.m6215c(iWebview);
                    int i6 = d.f6071a[eVarValueOf.ordinal()];
                    if (i6 == 1) {
                        C2269c c2269cM6200a4 = r12.m6200a(null, null, JSONUtil.getString(jSONArray3, 0));
                        if (c2269cM6200a4 != null) {
                            strMo6242h = c2269cM6200a4.mo6242h();
                            strMo6228a = strMo6242h;
                        }
                        strMo6228a = null;
                    } else if (i6 != 2) {
                        try {
                            switch (i6) {
                                case 5:
                                    strMo6242h = r12.m6207b();
                                    strMo6228a = strMo6242h;
                                    break;
                                case 6:
                                    C2269c c2269cM6217d = r12.m6217d();
                                    if (c2269cM6217d != null) {
                                        strMo6242h = c2269cM6217d.mo6242h();
                                        strMo6228a = strMo6242h;
                                    }
                                    strMo6228a = null;
                                    break;
                                case 7:
                                    C2269c c2269cM6213c = r12.m6213c();
                                    if (c2269cM6213c != null) {
                                        strMo6242h = c2269cM6213c.mo6242h();
                                        strMo6228a = strMo6242h;
                                    }
                                    strMo6228a = null;
                                    break;
                                case 8:
                                    C2269c c2269cM6198a3 = r12.m6198a(4);
                                    if (c2269cM6198a3 != null) {
                                        strMo6242h = c2269cM6198a3.mo6242h();
                                        strMo6228a = strMo6242h;
                                    }
                                    strMo6228a = null;
                                    break;
                                case 9:
                                    IFrameView iFrameViewObtainFrameView = iWebview.obtainFrameView();
                                    C2269c c2269cM6199a = r12.m6199a(iFrameViewObtainFrameView);
                                    if (c2269cM6199a == null) {
                                        Logger.m5247e(Logger.MAIN_TAG, "ui.execute " + ObtainAppId + " not found NWindow uuid=" + string3 + ";frameView=" + iFrameViewObtainFrameView);
                                        strMo6228a = null;
                                    } else {
                                        strMo6242h = c2269cM6199a.mo6242h();
                                        strMo6228a = strMo6242h;
                                    }
                                    break;
                                case 10:
                                    String string5 = JSONUtil.getString(jSONArray3, 0);
                                    String string6 = JSONUtil.getString(jSONArray3, 1);
                                    ?? M6298a = m6298a(string5);
                                    JSONObject jSONObject4 = JSONUtil.getJSONObject(jSONArray3, 2);
                                    M6298a.f5973i.put(iWebview.getWebviewANID(), JSONUtil.getString(jSONArray3, 3));
                                    r12.m6203a(string6, M6298a);
                                    M6298a.m6230a(iWebview.getActivity(), r12, iWebview, string6, jSONObject4);
                                    strMo6228a = null;
                                    break;
                                case 11:
                                    String string7 = JSONUtil.getString(jSONArray3, 0);
                                    C2269c c2269cM6200a5 = r12.m6200a(string3, string3, null);
                                    if (c2269cM6200a5 != null) {
                                        c2269cM6200a5.f5973i.put(iWebview.getWebviewANID(), string7);
                                    }
                                    strMo6228a = null;
                                    break;
                                case 12:
                                    String string8 = JSONUtil.getString(jSONArray2, 0);
                                    try {
                                        String strOptString5 = JSONUtil.getJSONObject(jSONArray2, 1).optString(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                                        if ("save".equals(strOptString5)) {
                                            ((AdaWebview) iWebview).saveWebViewData(string8);
                                        } else if ("update".equals(strOptString5)) {
                                            strMo6242h = ((AdaWebview) iWebview).syncUpdateWebViewData(string8);
                                            strMo6228a = strMo6242h;
                                        }
                                    } catch (Exception e16) {
                                        e16.printStackTrace();
                                    }
                                    strMo6228a = null;
                                    break;
                                case 13:
                                    strMo6242h = JSUtil.wrapJsVar(MobilePhoneModel.checkPhoneBanAcceleration(Build.BRAND));
                                    strMo6228a = strMo6242h;
                                    break;
                                case 14:
                                    JSONObject jSONObject5 = JSONUtil.getJSONObject(jSONArray3, 0);
                                    JSONObject jSONObject6 = JSONUtil.getJSONObject(jSONArray3, 1);
                                    String string9 = JSONUtil.getString(jSONArray3, 2);
                                    String string10 = JSONUtil.getString(jSONArray3, 3);
                                    int i7 = iWebview.obtainWindowView().getContext().getResources().getDisplayMetrics().widthPixels;
                                    IWebview iWebviewM6292r = (TextUtils.isEmpty(string9) || (c2269cM6200a2 = r12.m6200a(string9, string9, string9)) == null) ? null : c2269cM6200a2.m6292r();
                                    if (jSONObject5 != null) {
                                        String string11 = JSONUtil.getString(jSONObject5, WXBasicComponentType.VIEW);
                                        string4 = JSONUtil.getString(jSONObject5, "action");
                                        JSONObject jSONObject7 = JSONUtil.getJSONObject(jSONObject5, "styles");
                                        String string12 = JSONUtil.getString(jSONObject7, "fromLeft");
                                        String string13 = JSONUtil.getString(jSONObject7, "toLeft");
                                        x = PdrUtil.parseInt(string12, i7, Integer.MAX_VALUE);
                                        int i8 = PdrUtil.parseInt(string13, i7, Integer.MAX_VALUE);
                                        C2269c c2269cM6200a6 = r12.m6200a(null, string11, string11);
                                        if (Integer.MAX_VALUE == i8 || c2269cM6200a6 == null) {
                                            c2269c = c2269cM6200a6;
                                            x = 0;
                                            z = false;
                                            i = i8;
                                            view = null;
                                        } else {
                                            View viewObtainMainView2 = c2269cM6200a6.f6020z.obtainMainView();
                                            if (viewObtainMainView2.getVisibility() == 0) {
                                                if (Integer.MAX_VALUE == x) {
                                                    ViewGroup.LayoutParams layoutParams = viewObtainMainView2.getLayoutParams();
                                                    x = layoutParams instanceof AbsoluteLayout.LayoutParams ? ((AbsoluteLayout.LayoutParams) layoutParams).x : layoutParams instanceof FrameLayout.LayoutParams ? (int) ViewHelper.getX(viewObtainMainView2) : 0;
                                                }
                                                c2269cM6200a6.f6020z.pushToViewStack();
                                                c2269cM6200a6.mo6238d().obtainFrameOptions().left = i8;
                                                c2269cM6200a6.mo6238d().obtainFrameOptions().checkValueIsPercentage("left", i8, i7, true, true);
                                                z = true;
                                            } else {
                                                x = 0;
                                                z = false;
                                            }
                                            i = i8;
                                            view = viewObtainMainView2;
                                            c2269c = c2269cM6200a6;
                                        }
                                    } else {
                                        view = null;
                                        i = 0;
                                        string4 = null;
                                        x = 0;
                                        c2269c = null;
                                        z = false;
                                    }
                                    if (jSONObject6 != null) {
                                        String string14 = JSONUtil.getString(jSONObject6, WXBasicComponentType.VIEW);
                                        String string15 = JSONUtil.getString(jSONObject6, "action");
                                        JSONObject jSONObject8 = JSONUtil.getJSONObject(jSONObject6, "styles");
                                        String string16 = JSONUtil.getString(jSONObject8, "fromLeft");
                                        str5 = string15;
                                        String string17 = JSONUtil.getString(jSONObject8, "toLeft");
                                        int x2 = PdrUtil.parseInt(string16, i7, Integer.MAX_VALUE);
                                        i2 = PdrUtil.parseInt(string17, i7, Integer.MAX_VALUE);
                                        c2269cM6200a = r12.m6200a(null, string14, string14);
                                        if (Integer.MAX_VALUE == i2 || c2269cM6200a == null) {
                                            viewObtainMainView = null;
                                        } else {
                                            viewObtainMainView = c2269cM6200a.f6020z.obtainMainView();
                                            if (viewObtainMainView.getVisibility() == 0) {
                                                if (Integer.MAX_VALUE == x2) {
                                                    ViewGroup.LayoutParams layoutParams2 = viewObtainMainView.getLayoutParams();
                                                    x2 = layoutParams2 instanceof AbsoluteLayout.LayoutParams ? ((AbsoluteLayout.LayoutParams) layoutParams2).x : layoutParams2 instanceof FrameLayout.LayoutParams ? (int) ViewHelper.getX(viewObtainMainView) : 0;
                                                }
                                                c2269cM6200a.f6020z.pushToViewStack();
                                                c2269cM6200a.mo6238d().obtainFrameOptions().left = i2;
                                                c2269cM6200a.mo6238d().obtainFrameOptions().checkValueIsPercentage("left", i2, i7, true, true);
                                                view2 = viewObtainMainView;
                                                c2269c2 = c2269cM6200a;
                                                i3 = x2;
                                                str6 = str5;
                                                z2 = true;
                                            }
                                            int i9 = i2;
                                            if (z) {
                                                m6301a(view, x, i, string4, iWebviewM6292r, string10, c2269c).start();
                                            }
                                            if (z2) {
                                                m6301a(view2, i3, i9, str6, iWebviewM6292r, string10, c2269c2).start();
                                            }
                                            strMo6228a = null;
                                        }
                                    } else {
                                        i2 = 0;
                                        viewObtainMainView = null;
                                        c2269cM6200a = null;
                                        str5 = null;
                                    }
                                    view2 = viewObtainMainView;
                                    c2269c2 = c2269cM6200a;
                                    str6 = str5;
                                    i3 = 0;
                                    z2 = false;
                                    int i92 = i2;
                                    if (z) {
                                    }
                                    if (z2) {
                                    }
                                    strMo6228a = null;
                                    break;
                                case 15:
                                    strMo6242h = r12.m6219e();
                                    strMo6228a = strMo6242h;
                                    break;
                                case 16:
                                case 17:
                                    String strOptString6 = jSONArray3.optString(0);
                                    String strOptString7 = jSONArray3.optString(1);
                                    if (PdrUtil.isEmpty(strOptString7)) {
                                        uniNViewId = BaseInfo.getUniNViewId(iWebview.obtainFrameView());
                                    } else {
                                        C2269c c2269cM6200a7 = r12.m6200a(null, null, strOptString7);
                                        uniNViewId = (c2269cM6200a7 == null || (iFrameView = c2269cM6200a7.f6020z) == null) ? "" : BaseInfo.getUniNViewId(iFrameView);
                                    }
                                    if (!eVarValueOf.equals(e.__callNativeModuleSync)) {
                                        this.f6056b.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview.obtainApp(), "weex,io.dcloud.feature.weex.WeexFeature", "postMessageToUniNView", new Object[]{iWebview, uniNViewId, strOptString7, ObtainAppId, strOptString6}});
                                        strMo6228a = null;
                                    } else {
                                        strMo6242h = (String) this.f6056b.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview.obtainApp(), "weex,io.dcloud.feature.weex.WeexFeature", "callNativeModuleSync", new Object[]{iWebview, uniNViewId, strOptString7, ObtainAppId, strOptString6}});
                                        strMo6228a = strMo6242h;
                                    }
                                    break;
                                default:
                                    strMo6228a = null;
                                    break;
                            }
                        } catch (Exception e17) {
                            e = e17;
                            r153 = str;
                            ObtainAppId = jSONArray;
                            exc = e;
                            r112 = ObtainAppId;
                            r152 = r153;
                            strMo6228a = null;
                            r11 = r112;
                            r15 = r152;
                            Logger.m5247e("UIWidgetMgr", "pActionName=" + r15 + ";pJsArgs=" + r11);
                            exc.printStackTrace();
                            return strMo6228a;
                        }
                    } else {
                        String strValueOf = String.valueOf(((IFrameView) this.f6056b.processEvent(IMgr.MgrType.WindowMgr, 44, iWebview.obtainApp())).hashCode());
                        C2269c c2269cM6200a8 = r12.m6200a(strValueOf, strValueOf, null);
                        if (c2269cM6200a8 != null) {
                            strMo6242h = c2269cM6200a8.mo6242h();
                            strMo6228a = strMo6242h;
                        }
                        strMo6228a = null;
                    }
                    r12.m6222g();
                } catch (Exception e18) {
                    e = e18;
                }
                return strMo6228a;
            }
        } else {
            str4 = "NWindow";
        }
        if (c2267a != null && c2267a.f5951f.obtainAppStatus() == 1) {
            this.f6057c.remove(ObtainAppId);
        }
        Logger.m5244d(Logger.MAIN_TAG, "init AppWidgetMgr pAppid=" + ObtainAppId);
        C2267a c2267a2 = new C2267a(this.f6056b, iAppObtainApp);
        c2267a2.f5954i = iWebview.obtainFrameView().getFrameType() == 3;
        c2267a2.f5953h = iWebview.obtainFrameView().getFrameType() == 2;
        c2267a2.f5955j = iWebview.obtainFrameView().getFrameType() == 7;
        this.f6057c.put(ObtainAppId, c2267a2);
        IFrameView iFrameViewObtainFrameView2 = iWebview.obtainFrameView();
        if (c2267a2.f5955j) {
            m6304a(ObtainAppId, c2267a2, iWebview.obtainFrameView());
            iApp = iAppObtainApp;
        } else {
            m6309b(ObtainAppId, c2267a2, iFrameViewObtainFrameView2);
            iApp = iAppObtainApp;
            IFrameView iFrameView3 = (IFrameView) this.f6056b.processEvent(IMgr.MgrType.WindowMgr, 9, ObtainAppId);
            if (iFrameView3 != null && iFrameViewObtainFrameView2 != iFrameView3) {
                c2267a2.f5953h = true;
                m6309b(ObtainAppId, c2267a2, iFrameView3);
            }
        }
        r12 = c2267a2;
        e eVarValueOf2 = e.valueOf(string2);
        if (PdrUtil.isEquals("UI", string)) {
        }
        return strMo6228a;
    }

    /* JADX INFO: renamed from: b */
    public void m6309b(String str, C2267a c2267a, IFrameView iFrameView) {
        String strValueOf = String.valueOf(iFrameView.hashCode());
        IWebview iWebviewObtainWebView = iFrameView.obtainWebView();
        String strObtainUrl = iWebviewObtainWebView.obtainUrl();
        AdaFrameView adaFrameView = (AdaFrameView) iFrameView;
        JSONObject jSONObject = adaFrameView.obtainFrameOptions() != null ? adaFrameView.obtainFrameOptions().mJsonViewOption : null;
        String strObtainFrameId = iWebviewObtainWebView.obtainFrameId();
        String str2 = !PdrUtil.isEmpty(strObtainFrameId) ? strObtainFrameId : iFrameView.getFrameType() == 2 ? str : strObtainUrl;
        JSONObject jSONObject2 = jSONObject;
        C2269c c2269c = new C2269c(c2267a, strObtainUrl, str2, strValueOf, jSONObject2);
        c2269c.m6230a(iFrameView.getContext(), c2267a, iFrameView.obtainWebView(), strValueOf, jSONObject2);
        c2269c.f5992G = iFrameView.getFrameType() != 2 || adaFrameView.obtainMainView().getVisibility() == 0;
        c2269c.f5995J = true;
        adaFrameView.addFrameViewListener(c2269c);
        c2269c.m6263a(iFrameView, str2);
        c2267a.m6220e(c2269c);
        c2267a.m6204a(str, c2269c, 0);
        MessageHandler.sendMessage(new a(c2267a, c2269c), null);
    }

    /* JADX INFO: renamed from: b */
    public void m6308b(String str) {
        if (PdrUtil.isEmpty(str)) {
            Iterator<C2267a> it = this.f6057c.values().iterator();
            while (it.hasNext()) {
                it.next().m6201a();
            }
            this.f6057c.clear();
            return;
        }
        C2267a c2267a = this.f6057c.get(str);
        if (c2267a != null) {
            Logger.m5244d(Logger.MAIN_TAG, "UIWidgetMgr.dispose pAppid=" + str);
            c2267a.m6201a();
        }
        this.f6057c.remove(str);
    }

    /* JADX INFO: renamed from: a */
    private void m6304a(String str, C2267a c2267a, IFrameView iFrameView) {
        IWebview iWebviewObtainWebView = iFrameView.obtainWebView();
        String strValueOf = String.valueOf(iWebviewObtainWebView.obtainFrameId());
        String strObtainUrl = iWebviewObtainWebView.obtainUrl();
        String strObtainFrameId = iWebviewObtainWebView.obtainFrameId();
        String str2 = !PdrUtil.isEmpty(strObtainFrameId) ? strObtainFrameId : strObtainUrl;
        C2269c c2269c = new C2269c(c2267a, strObtainUrl, str2, strValueOf, null);
        c2269c.m6230a(iFrameView.getContext(), c2267a, iWebviewObtainWebView, strValueOf, null);
        c2269c.f5992G = false;
        c2269c.f5995J = false;
        c2269c.m6269a(true);
        iFrameView.addFrameViewListener(c2269c);
        c2269c.m6263a(iFrameView, str2);
        c2267a.m6220e(c2269c);
        c2267a.m6204a(str, c2269c, 0);
    }

    /* JADX INFO: renamed from: a */
    private C2269c m6300a(C2267a c2267a, IWebview iWebview, JSONArray jSONArray, IApp iApp, String str, boolean z) throws Exception {
        String str2;
        JSONObject jSONObject;
        C2269c c2269cM6199a = c2267a.m6199a(iWebview.obtainFrameView());
        String strOptString = jSONArray.optString(0);
        Log.e("UIWidgetMgr", "new -- JSNWindow=" + strOptString);
        JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(1);
        String strOptString2 = jSONArray.optString(2);
        JSONObject jSONObjectOptJSONObject2 = jSONArray.optJSONObject(4);
        JSONArray jSONArrayOptJSONArray = jSONArray.optJSONArray(5);
        if (jSONObjectOptJSONObject == null) {
            jSONObject = new JSONObject("{}");
            str2 = "";
        } else {
            String string = JSONUtil.getString(jSONObjectOptJSONObject, "name");
            if (TextUtils.isEmpty(string)) {
                string = JSONUtil.getString(jSONObjectOptJSONObject, "webviewid");
            }
            str2 = string;
            jSONObject = jSONObjectOptJSONObject;
        }
        C2269c c2269cM6299a = m6299a(c2267a, iWebview, iApp, strOptString, str2, str, jSONObject, jSONObjectOptJSONObject2, jSONArrayOptJSONArray, z);
        if (c2269cM6199a != null) {
            c2269cM6199a.m6273b(c2269cM6299a);
        }
        if (strOptString2 != null) {
            c2269cM6299a.f5973i.put(iWebview.getWebviewANID(), strOptString2);
        }
        AnimOptions animOptions = ((AdaFrameItem) c2269cM6299a.f6020z).getAnimOptions();
        ViewOptions viewOptionsObtainFrameOptions = ((AdaFrameItem) c2269cM6299a.f6020z).obtainFrameOptions();
        c2269cM6299a.f5997L = viewOptionsObtainFrameOptions.hasBackground();
        animOptions.parseTransition(viewOptionsObtainFrameOptions.transition);
        animOptions.parseTransform(viewOptionsObtainFrameOptions.transform);
        return c2269cM6299a;
    }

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
    private C2269c m6299a(C2267a c2267a, IWebview iWebview, IApp iApp, String str, String str2, String str3, JSONObject jSONObject, JSONObject jSONObject2, JSONArray jSONArray, boolean z) {
        String str4;
        C2269c c2269cM6198a;
        String str5;
        String str6;
        String str7;
        int i;
        int i2;
        String strOptString;
        String strConvert2LocalFullPath;
        String str8;
        String str9;
        Logger.m5246e("createNWindow pUrl=" + str);
        boolean zOptBoolean = jSONObject.optBoolean("directPage", false);
        int iOptInt = jSONObject.optInt("winType", 0);
        String strConvert2WebviewFullPath = iApp.convert2WebviewFullPath(iOptInt == 0 ? iWebview.obtainFullUrl() : null, str);
        int i3 = zOptBoolean ? 5 : iOptInt;
        if (z) {
            str4 = null;
        } else {
            str4 = strConvert2WebviewFullPath;
            strConvert2WebviewFullPath = null;
        }
        iApp.obtainWebviewBaseUrl();
        m6303a(iWebview, iApp, str4);
        String strObtainAppId = iApp.obtainAppId();
        boolean z2 = !PdrUtil.isEmpty(str);
        if (i3 == 4) {
            c2269cM6198a = c2267a.m6198a(4);
        } else {
            c2269cM6198a = i3 == 5 ? c2267a.m6198a(5) : null;
        }
        if (c2269cM6198a == null) {
            str5 = strObtainAppId;
            str6 = strConvert2WebviewFullPath;
            str7 = str4;
            i = i3;
            i2 = 5;
            c2269cM6198a = new C2269c(c2267a, str4, str2, str3, jSONObject);
        } else {
            str5 = strObtainAppId;
            str6 = strConvert2WebviewFullPath;
            str7 = str4;
            i = i3;
            i2 = 5;
        }
        C2269c c2269c = c2269cM6198a;
        c2269c.f6019y = jSONObject2;
        AbsMgr absMgr = this.f6056b;
        IMgr.MgrType mgrType = IMgr.MgrType.WindowMgr;
        Object[] objArr = new Object[i2];
        objArr[0] = Integer.valueOf(i);
        objArr[1] = iApp;
        objArr[2] = new Object[]{str, jSONObject, str3};
        objArr[3] = iWebview.obtainFrameView();
        objArr[4] = c2269c;
        IFrameView iFrameView = (IFrameView) absMgr.processEvent(mgrType, 3, objArr);
        if (z) {
            iFrameView.obtainWebView().setOriginalUrl(str6);
        }
        if (jSONArray != null) {
            c2269c.f6017w = jSONArray;
            c2269c.f6018x = iWebview;
        }
        c2269c.m6263a(iFrameView, str2);
        IWebview iWebviewObtainWebView = c2269c.f6020z.obtainWebView();
        if (jSONObject.has("plusrequire")) {
            iWebviewObtainWebView.setWebviewProperty("plusrequire", jSONObject.optString("plusrequire"));
        }
        if (jSONObject.has("replacewebapi")) {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("replacewebapi");
            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.has("geolocation")) {
                iWebviewObtainWebView.setWebviewProperty("geolocation", jSONObjectOptJSONObject.optString("geolocation"));
            }
        } else if (jSONObject.has("geolocation")) {
            iWebviewObtainWebView.setWebviewProperty("geolocation", jSONObject.optString("geolocation"));
        }
        if (jSONObject.has("injection")) {
            iWebviewObtainWebView.setWebviewProperty("injection", String.valueOf(jSONObject.optBoolean("injection")));
        }
        if (jSONObject.has(IApp.ConfigProperty.CONFIG_OVERRIDE_RESOURCE)) {
            iWebviewObtainWebView.setOverrideResourceRequest(jSONObject.optJSONArray(IApp.ConfigProperty.CONFIG_OVERRIDE_RESOURCE));
        }
        if (jSONObject.has(IApp.ConfigProperty.CONFIG_OVERRIDEURL)) {
            iWebviewObtainWebView.setOverrideUrlLoadingData(jSONObject.optJSONObject(IApp.ConfigProperty.CONFIG_OVERRIDEURL));
        }
        if (BaseInfo.isWap2AppAppid(str5) && (iWebviewObtainWebView.obtainFrameView().getFrameType() == 4 || iWebviewObtainWebView.obtainFrameView().getFrameType() == 5)) {
            if (iWebviewObtainWebView.getWebviewProperty("plusrequire").equals("none")) {
                str9 = null;
            } else {
                str9 = null;
                iWebviewObtainWebView.appendPreloadJsFile(iApp.convert2AbsFullPath(null, "_www/__wap2app.js"));
                iWebviewObtainWebView.appendPreloadJsFile(iApp.convert2AbsFullPath(null, "_www/__wap2appconfig.js"));
            }
            iWebviewObtainWebView.setPreloadJsFile(iApp.convert2AbsFullPath(iWebview.obtainFullUrl(), "_www/server_index_append.js"), true);
            String strConvert2AbsFullPath = iApp.convert2AbsFullPath(str9, "_www/server_index_append.css");
            if (new File(strConvert2AbsFullPath).exists()) {
                iWebviewObtainWebView.setCssFile(strConvert2AbsFullPath, str9);
            } else {
                String strConvert2AbsFullPath2 = iApp.convert2AbsFullPath(str9, "_www/__wap2app.css");
                if (new File(strConvert2AbsFullPath2).exists()) {
                    iWebviewObtainWebView.setCssFile(strConvert2AbsFullPath2, str9);
                }
            }
        }
        if (jSONObject.has("appendCss")) {
            strOptString = jSONObject.optString("appendCss");
        } else {
            strOptString = jSONObject.has("preloadcss") ? jSONObject.optString("preloadcss") : null;
        }
        if (TextUtils.isEmpty(strOptString)) {
            strConvert2LocalFullPath = null;
        } else {
            strConvert2LocalFullPath = null;
            iWebviewObtainWebView.setCssFile(null, strOptString);
        }
        if (jSONObject.has("appendJs")) {
            strConvert2LocalFullPath = iApp.convert2LocalFullPath(strConvert2LocalFullPath, jSONObject.optString("appendJs"));
        } else if (jSONObject.has("preloadjs")) {
            strConvert2LocalFullPath = iApp.convert2LocalFullPath(strConvert2LocalFullPath, jSONObject.optString("preloadjs"));
        }
        if (!TextUtils.isEmpty(strConvert2LocalFullPath)) {
            iWebviewObtainWebView.appendPreloadJsFile(strConvert2LocalFullPath);
        }
        if (z2) {
            if (i == 6 && jSONObject.has(IApp.ConfigProperty.CONFIG_ADDITIONAL_HTTPHEADERS)) {
                str8 = str7;
                c2269c.f6020z.obtainWebView().setLoadURLHeads(str8, JSONUtil.toMap(jSONObject.optJSONObject(IApp.ConfigProperty.CONFIG_ADDITIONAL_HTTPHEADERS)));
            } else {
                str8 = str7;
            }
            c2269c.f6020z.obtainWebView().loadUrl(str8);
        }
        c2269c.m6230a(iWebview.getContext(), c2267a, iFrameView.obtainWebView(), str3, jSONObject);
        iFrameView.obtainMainView().setVisibility(4);
        if (DeviceInfo.sDeviceSdkVer >= 11) {
            c2267a.m6208b(iFrameView);
        }
        c2267a.m6220e(c2269c);
        c2269c.m6270a(jSONObject, false);
        Logger.m5244d(Logger.VIEW_VISIBLE_TAG, str5 + " createNWindow webview_name=" + str2);
        return c2269c;
    }

    /* JADX INFO: renamed from: a */
    private void m6303a(IWebview iWebview, IApp iApp, String str) {
        if (!BaseInfo.isBase(iWebview.getContext()) || TextUtils.isEmpty(str)) {
            return;
        }
        String strObtainUrl = iWebview.obtainUrl();
        if (str.startsWith(DeviceInfo.HTTP_PROTOCOL) || strObtainUrl.startsWith(DeviceInfo.HTTP_PROTOCOL) || str.startsWith(DeviceInfo.HTTPS_PROTOCOL) || strObtainUrl.startsWith(DeviceInfo.HTTPS_PROTOCOL)) {
            return;
        }
        Log.i(AbsoluteConst.HBUILDER_TAG, StringUtil.format(AbsoluteConst.OPENLOG, m6305c(WebResUtil.getHBuilderPrintUrl(iApp.convert2RelPath(WebResUtil.getOriginalUrl(strObtainUrl)))), m6305c(WebResUtil.getHBuilderPrintUrl(iApp.convert2RelPath(WebResUtil.getOriginalUrl(str))))));
    }

    /* JADX INFO: renamed from: a */
    public static AbstractC2268b m6298a(String str) {
        if (!PdrUtil.isEmpty(str)) {
            try {
                Object objNewInstance = Class.forName(f6055a.get(str.toLowerCase(Locale.ENGLISH))).newInstance();
                if (objNewInstance instanceof AbstractC2268b) {
                    return (AbstractC2268b) objNewInstance;
                }
            } catch (ClassNotFoundException e2) {
                e2.printStackTrace();
            } catch (IllegalAccessException e3) {
                e3.printStackTrace();
            } catch (InstantiationException e4) {
                e4.printStackTrace();
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private void m6302a() {
        f6055a = (HashMap) this.f6056b.processEvent(IMgr.MgrType.FeatureMgr, 4, this.f6059e);
    }

    /* JADX INFO: renamed from: a */
    private ValueAnimator m6301a(View view, int i, int i2, String str, IWebview iWebview, String str2, C2269c c2269c) {
        ValueAnimator valueAnimatorOfFloat;
        if (view.getLayoutParams() instanceof AbsoluteLayout.LayoutParams) {
            valueAnimatorOfFloat = ValueAnimator.ofInt(i, i2);
        } else {
            valueAnimatorOfFloat = view.getLayoutParams() instanceof FrameLayout.LayoutParams ? ValueAnimator.ofFloat(i, i2) : null;
        }
        valueAnimatorOfFloat.setDuration(200L);
        valueAnimatorOfFloat.addUpdateListener(new b(view));
        valueAnimatorOfFloat.addListener(new c(view, c2269c, iWebview, str2, str));
        return valueAnimatorOfFloat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public int m6296a(View view) {
        if (view == null) {
            return 0;
        }
        if (!(view.getLayoutParams() instanceof AbsoluteLayout.LayoutParams) && !(view.getLayoutParams() instanceof FrameLayout.LayoutParams)) {
            return 0;
        }
        float x = ViewHelper.getX(view);
        return (int) x;
    }
}
