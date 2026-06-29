package io.dcloud.feature.p054ui;

import android.graphics.Rect;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import androidx.core.text.HtmlCompat;
import com.alibaba.fastjson.asm.Opcodes;
import com.amap.api.maps.utils.SpatialRelationUtil;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import com.taobao.weex.p024ui.component.WXWeb;
import com.taobao.weex.p024ui.component.richtext.node.RichTextNode;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IContainerView;
import io.dcloud.common.DHInterface.IEventCallback;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.INativeBitmap;
import io.dcloud.common.DHInterface.INativeView;
import io.dcloud.common.DHInterface.ITitleNView;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaContainerFrameItem;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.p029ui.AdaUniWebView;
import io.dcloud.common.adapter.p029ui.AdaWebViewParent;
import io.dcloud.common.adapter.p029ui.AdaWebview;
import io.dcloud.common.adapter.p029ui.ReceiveJSValue;
import io.dcloud.common.adapter.p029ui.webview.WebResUtil;
import io.dcloud.common.adapter.util.AnimOptions;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.adapter.util.ViewOptions;
import io.dcloud.common.adapter.util.ViewRect;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.core.p031ui.DCKeyboardManager;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.SubNViewsUtil;
import io.dcloud.common.util.TestUtil;
import io.dcloud.common.util.ThreadPool;
import io.dcloud.common.util.TitleNViewUtil;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.nineoldandroids.view.ViewHelper;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlinx.coroutines.internal.LockFreeTaskQueueCore;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.mozilla.universalchardet.prober.CharsetProber;
import org.mozilla.universalchardet.prober.HebrewProber;

/* JADX INFO: renamed from: io.dcloud.feature.ui.c */
/* JADX INFO: loaded from: classes2.dex */
public class C2269c extends AbstractC2268b implements IEventCallback {

    /* JADX INFO: renamed from: u */
    private static final HashMap<String, String> f5985u;

    /* JADX INFO: renamed from: A */
    String f5986A;

    /* JADX INFO: renamed from: B */
    int f5987B;

    /* JADX INFO: renamed from: C */
    Object f5988C;

    /* JADX INFO: renamed from: D */
    boolean f5989D;

    /* JADX INFO: renamed from: E */
    boolean f5990E;

    /* JADX INFO: renamed from: F */
    int f5991F;

    /* JADX INFO: renamed from: G */
    boolean f5992G;

    /* JADX INFO: renamed from: H */
    boolean f5993H;

    /* JADX INFO: renamed from: I */
    boolean f5994I;

    /* JADX INFO: renamed from: J */
    boolean f5995J;

    /* JADX INFO: renamed from: K */
    boolean f5996K;

    /* JADX INFO: renamed from: L */
    boolean f5997L;

    /* JADX INFO: renamed from: M */
    boolean f5998M;

    /* JADX INFO: renamed from: N */
    protected ArrayList<AbstractC2268b> f5999N;

    /* JADX INFO: renamed from: O */
    String f6000O;

    /* JADX INFO: renamed from: P */
    String f6001P;

    /* JADX INFO: renamed from: Q */
    IWebview f6002Q;

    /* JADX INFO: renamed from: R */
    String f6003R;

    /* JADX INFO: renamed from: S */
    IWebview f6004S;

    /* JADX INFO: renamed from: T */
    String f6005T;

    /* JADX INFO: renamed from: U */
    IWebview f6006U;

    /* JADX INFO: renamed from: V */
    String f6007V;

    /* JADX INFO: renamed from: W */
    private boolean f6008W;

    /* JADX INFO: renamed from: X */
    C2269c f6009X;

    /* JADX INFO: renamed from: Y */
    private ArrayList<C2269c> f6010Y;

    /* JADX INFO: renamed from: Z */
    private boolean f6011Z;

    /* JADX INFO: renamed from: a0 */
    private String f6012a0;

    /* JADX INFO: renamed from: b0 */
    private int f6013b0;

    /* JADX INFO: renamed from: c0 */
    private boolean f6014c0;

    /* JADX INFO: renamed from: d0 */
    Runnable f6015d0;

    /* JADX INFO: renamed from: v */
    long f6016v;

    /* JADX INFO: renamed from: w */
    JSONArray f6017w;

    /* JADX INFO: renamed from: x */
    IWebview f6018x;

    /* JADX INFO: renamed from: y */
    JSONObject f6019y;

    /* JADX INFO: renamed from: z */
    IFrameView f6020z;

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$a */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (C2269c.this.f6020z.obtainWebView().checkWhite(C2269c.this.f6012a0)) {
                C2269c.this.m6286l();
            } else {
                C2269c.this.m6234a(AbsoluteConst.EVENTS_WEBVIEW_RENDERED, "{}", false);
            }
            C2269c.this.f6015d0 = null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$b */
    class b implements ReceiveJSValue.ReceiveJSValueCallback {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6022a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6023b;

        b(IWebview iWebview, String str) {
            this.f6022a = iWebview;
            this.f6023b = str;
        }

        @Override // io.dcloud.common.adapter.ui.ReceiveJSValue.ReceiveJSValueCallback
        public String callback(JSONArray jSONArray) {
            Object obj;
            String string = JSONUtil.getString(jSONArray, 0);
            try {
                obj = jSONArray.get(1);
            } catch (JSONException unused) {
                obj = null;
            }
            if ((obj instanceof String) || "string".equals(string)) {
                Deprecated_JSUtil.execCallback(this.f6022a, this.f6023b, String.valueOf(obj), JSUtil.f5263OK, false, false);
            } else if ((obj instanceof JSONArray) || (obj instanceof JSONObject) || "object".equals(string) || !Constants.Name.UNDEFINED.equals(string)) {
                Deprecated_JSUtil.execCallback(this.f6022a, this.f6023b, obj.toString(), JSUtil.f5263OK, true, false);
            } else {
                Deprecated_JSUtil.execCallback(this.f6022a, this.f6023b, Constants.Name.UNDEFINED, JSUtil.f5263OK, true, false);
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$c */
    class c implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6025a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6026b;

        c(IWebview iWebview, String str) {
            this.f6025a = iWebview;
            this.f6026b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f6025a.evalJSSync(this.f6026b, null);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$d */
    class d implements MessageHandler.UncheckedCallable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6028a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6029b;

        /* JADX INFO: renamed from: io.dcloud.feature.ui.c$d$a */
        class a implements ICallBack {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ MessageHandler.WaitableRunnable f6031a;

            a(MessageHandler.WaitableRunnable waitableRunnable) {
                this.f6031a = waitableRunnable;
            }

            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                MessageHandler.WaitableRunnable waitableRunnable = this.f6031a;
                if (waitableRunnable == null) {
                    return null;
                }
                waitableRunnable.callBack(obj);
                return null;
            }
        }

        d(IWebview iWebview, String str) {
            this.f6028a = iWebview;
            this.f6029b = str;
        }

        @Override // io.dcloud.common.adapter.util.MessageHandler.UncheckedCallable
        public void run(MessageHandler.WaitableRunnable waitableRunnable) {
            try {
                this.f6028a.evalJSSync(this.f6029b, new a(waitableRunnable));
            } catch (Exception e) {
                e.printStackTrace();
                if (waitableRunnable != null) {
                    waitableRunnable.callBack("");
                }
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$e */
    class e implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6033a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6034b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6035c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6036d;

        e(IWebview iWebview, String str, IWebview iWebview2, String str2) {
            this.f6033a = iWebview;
            this.f6034b = str;
            this.f6035c = iWebview2;
            this.f6036d = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                boolean zCheckWhite = this.f6033a.checkWhite(this.f6034b);
                IWebview iWebview = this.f6035c;
                String str = this.f6036d;
                StringBuilder sb = new StringBuilder("{\"code\":100,\"rendered\":");
                sb.append(!zCheckWhite);
                sb.append(Operators.BLOCK_END_STR);
                Deprecated_JSUtil.execCallback(iWebview, str, sb.toString(), JSUtil.f5263OK, true, false);
            } catch (Exception unused) {
                if (C2269c.this.m6227a() != null) {
                    Deprecated_JSUtil.execCallback(this.f6035c, this.f6036d, "{\"code\":-100,\"message\":\"" + C2269c.this.m6227a().getString(C1853R.string.dcloud_common_screenshot_fail) + "\"}", JSUtil.ERROR, true, false);
                }
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$f */
    class f implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6038a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6039b;

        f(IWebview iWebview, String str) {
            this.f6038a = iWebview;
            this.f6039b = str;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            Deprecated_JSUtil.execCallback(this.f6038a, this.f6039b, null, JSUtil.f5263OK, false, false);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$g */
    class g implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6041a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6042b;

        g(IWebview iWebview, String str) {
            this.f6041a = iWebview;
            this.f6042b = str;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            Deprecated_JSUtil.execCallback(this.f6041a, this.f6042b, "{\"code\":-100,\"message\":\"" + this.f6041a.getContext().getString(C1853R.string.dcloud_common_screenshot_fail) + "\"}", JSUtil.ERROR, true, false);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$h */
    class h implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6044a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6045b;

        h(IWebview iWebview, String str) {
            this.f6044a = iWebview;
            this.f6045b = str;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            Deprecated_JSUtil.execCallback(this.f6044a, this.f6045b, null, JSUtil.f5263OK, false, false);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$i */
    class i implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6047a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6048b;

        i(IWebview iWebview, String str) {
            this.f6047a = iWebview;
            this.f6048b = str;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            IWebview iWebview = this.f6047a;
            String str = this.f6048b;
            StringBuilder sb = new StringBuilder("{\"code\":");
            sb.append(i);
            sb.append(",\"message\":\"");
            sb.append(obj != null ? obj.toString() : C2269c.this.m6227a().getString(C1853R.string.dcloud_common_screenshot_fail));
            sb.append("\"}");
            Deprecated_JSUtil.execCallback(iWebview, str, sb.toString(), JSUtil.ERROR, true, false);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.c$j */
    class j implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6050a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6051b;

        j(String str, String str2) {
            this.f6050a = str;
            this.f6051b = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            TestUtil.PointTime.commitTid(C2269c.this.m6227a(), this.f6050a, C2269c.this.f5978n, this.f6051b, 10);
        }
    }

    static {
        HashMap<String, String> map = new HashMap<>();
        f5985u = map;
        map.put(AbsoluteConst.EVENTS_CLOSE, "onclose");
        map.put("loading", "onloading");
        map.put(AbsoluteConst.EVENTS_FAILED, "onerror");
        map.put(AbsoluteConst.EVENTS_LOADED, "onloaded");
    }

    C2269c(C2267a c2267a, String str, String str2, String str3, JSONObject jSONObject) {
        this(c2267a, null, str, str2, str3, jSONObject);
    }

    /* JADX INFO: renamed from: g */
    private INativeBitmap m6257g(IWebview iWebview, String str) {
        return (INativeBitmap) iWebview.obtainApp().obtainMgrData(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "nativeobj", "getNativeBitmap", new String[]{iWebview.obtainApp().obtainAppId(), str}});
    }

    /* JADX INFO: renamed from: i */
    private void m6258i() {
        if (this.f6020z.getFrameType() == 6) {
            ThreadPool.self().addThreadTask(new j(this.f5974j.f5951f.obtainAppId(), this.f5974j.f5951f.obtainConfigProperty("adid")));
        }
    }

    /* JADX INFO: renamed from: j */
    private void m6259j() {
        View viewObtainMainView = this.f6020z.obtainMainView();
        if (viewObtainMainView instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) viewObtainMainView;
            for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                View childAt = viewGroup.getChildAt(i2);
                if (childAt instanceof ITitleNView) {
                    childAt.bringToFront();
                    return;
                }
            }
        }
    }

    /* JADX INFO: renamed from: k */
    private boolean m6260k() {
        C2269c c2269c = this.f5972h;
        if (c2269c != null) {
            return c2269c.f5992G && c2269c.m6260k();
        }
        return true;
    }

    /* JADX INFO: renamed from: s */
    private void m6261s() {
        this.f5974j.m6209b(this);
        if (!this.f5995J) {
            mo6238d().onDispose();
            mo6238d().dispose();
        } else if (!this.f5996K) {
            if (this.f5998M) {
                C2269c c2269c = this.f5972h;
                if (c2269c != null) {
                    c2269c.m6280c(this);
                }
                mo6238d().onDispose();
                mo6238d().dispose();
            } else {
                ((AdaFrameItem) this.f6020z).getAnimOptions().mOption = (byte) 1;
            }
        }
        mo6239e();
    }

    /* JADX INFO: renamed from: t */
    private void m6262t() {
        ((AdaFrameItem) this.f6020z).getAnimOptions().mOption = (byte) 3;
        this.f5992G = false;
        this.f5993H = true;
    }

    @Override // io.dcloud.feature.p054ui.AbstractC2268b
    /* JADX INFO: renamed from: a */
    public void mo6229a(int i2, int i3, int i4, int i5, int i6, int i7) {
    }

    /* JADX INFO: renamed from: a */
    public void m6269a(boolean z) {
        this.f6014c0 = z;
    }

    /* JADX INFO: renamed from: b */
    public void m6274b(boolean z) {
        this.f6011Z = z;
    }

    /* JADX INFO: renamed from: c */
    protected AbstractC2268b m6278c(String str) {
        ArrayList<AbstractC2268b> arrayList = this.f5999N;
        AbstractC2268b abstractC2268b = null;
        if (arrayList != null && !arrayList.isEmpty()) {
            for (int size = this.f5999N.size() - 1; size >= 0; size--) {
                abstractC2268b = this.f5999N.get(size);
                if (PdrUtil.isEquals(str, abstractC2268b.f5977m)) {
                    break;
                }
            }
        }
        return abstractC2268b;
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
    /* JADX INFO: renamed from: d */
    protected void m6282d(IWebview iWebview, String str) {
        this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "maps", "appendToFrameView", new Object[]{this.f6020z, str}});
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
    /* JADX INFO: renamed from: e */
    protected void m6283e(IWebview iWebview, String str) {
        this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "nativeobj", "addNativeView", new Object[]{this.f6020z, str}});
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
    /* JADX INFO: renamed from: f */
    protected void m6284f(IWebview iWebview, String str) {
        this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "videoplayer", "appendToFrameView", new Object[]{this.f6020z, str}});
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
    /* JADX INFO: renamed from: h */
    protected void m6285h(IWebview iWebview, String str) {
        this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "nativeobj", "removeNativeView", new Object[]{this.f6020z, str}});
    }

    /* JADX INFO: renamed from: l */
    public void m6286l() {
        HashMap<String, ArrayList<String[]>> map = this.f5984t;
        if (map == null || !map.containsKey(AbsoluteConst.EVENTS_WEBVIEW_RENDERED)) {
            return;
        }
        Runnable runnable = this.f6015d0;
        if (runnable != null) {
            MessageHandler.removeCallbacks(runnable);
        }
        a aVar = new a();
        this.f6015d0 = aVar;
        MessageHandler.postDelayed(aVar, this.f6013b0);
    }

    /* JADX INFO: renamed from: m */
    public String m6287m() {
        IWebview iWebviewObtainWebView = this.f6020z.obtainWebView();
        if (iWebviewObtainWebView != null) {
            return iWebviewObtainWebView.obtainFrameId();
        }
        return null;
    }

    /* JADX INFO: renamed from: n */
    protected String m6288n() {
        ViewOptions viewOptionsObtainFrameOptions = ((AdaFrameItem) this.f6020z).obtainFrameOptions();
        return StringUtil.format("{top:%d,left:%d,width:%d,height:%d}", Integer.valueOf((int) (viewOptionsObtainFrameOptions.top / viewOptionsObtainFrameOptions.mWebviewScale)), Integer.valueOf((int) (viewOptionsObtainFrameOptions.left / viewOptionsObtainFrameOptions.mWebviewScale)), Integer.valueOf((int) (viewOptionsObtainFrameOptions.width / viewOptionsObtainFrameOptions.mWebviewScale)), Integer.valueOf((int) (viewOptionsObtainFrameOptions.height / viewOptionsObtainFrameOptions.mWebviewScale)));
    }

    /* JADX INFO: renamed from: o */
    public boolean m6289o() {
        return !this.f6020z.isWebviewCovered();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:4:0x0034  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x0147  */
    @Override // io.dcloud.common.DHInterface.IEventCallback
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object onCallBack(String str, Object obj) {
        IWebview iWebview;
        Logger.m5245d("yl", "NWindow.onCallBack pEventType=" + str, obj);
        str.hashCode();
        str.hashCode();
        switch (str) {
            case "listenResourceLoading":
                Deprecated_JSUtil.execCallback(this.f6006U, this.f6005T, (String) obj, JSUtil.f5263OK, true, true);
                return null;
            case "onresize":
                m6291q();
                return null;
            case "dragBounce":
            case "slideBounce":
            case "titleNViewSearchInputFocusChanged":
            case "resize":
            case "titleNViewSearchInputConfirmed":
            case "titleNViewSearchInputChanged":
                m6234a(str, PdrUtil.isEmpty(obj) ? null : String.valueOf(obj), false);
                return null;
            case "touchstart":
                HashMap<String, ArrayList<String[]>> map = this.f5984t;
                if (map != null && map.containsKey(AbsoluteConst.EVENTS_WEBVIEW_ONTOUCH_START)) {
                    m6233a(str, PdrUtil.isEmpty(obj) ? null : String.valueOf(obj));
                }
                return null;
            case "hide_loading":
                this.f5974j.m6218d(this);
                return null;
            case "progressChanged":
                m6234a(str, StringUtil.format("{progress:%s,target:%s}", obj, "plus.webview._find__Window_By_UUID__('" + this.f5977m + "','" + this.f5976l + "')"), false);
                return null;
            case "show_animation_end":
                if (!PdrUtil.isEmpty(this.f6001P) && (iWebview = this.f6002Q) != null) {
                    Deprecated_JSUtil.execCallback(iWebview, this.f6001P, "", JSUtil.f5263OK, false, false);
                }
                m6233a(AbsoluteConst.EVENTS_WEBVIEW_SHOW, PdrUtil.isEmpty(obj) ? null : String.valueOf(obj));
                return null;
            case "popGesture":
                Object[] objArr = (Object[]) obj;
                String str2 = (String) objArr[0];
                Object obj2 = objArr[1];
                C2269c c2269cM6199a = this.f5974j.m6199a((IFrameView) objArr[2]);
                m6234a(str, StringUtil.format("{type:'%s', result:%s, private_args:{uuid:'%s',id:'%s',extras:'%s'}}", str2, obj2, c2269cM6199a.f5976l, c2269cM6199a.f5977m, c2269cM6199a.f6019y), false);
                return null;
            case "overrideUrlLoading":
                Deprecated_JSUtil.execCallback(this.f6004S, this.f6003R, (String) obj, JSUtil.f5263OK, true, true);
                return null;
            case "slide_webview_hide":
                m6262t();
                return null;
            case "titleUpdate":
                Object[] objArr2 = new Object[1];
                objArr2[0] = obj == null ? "''" : JSONObject.quote(obj.toString());
                m6234a(str, StringUtil.format("{title:%s}", objArr2), false);
                m6286l();
                return null;
            case "slide_webview_close":
                m6261s();
                return null;
            case "titleNViewSearchInputClicked":
                m6233a(str, PdrUtil.isEmpty(obj) ? null : String.valueOf(obj));
                return null;
            case "show_loading":
                if (this.f5995J) {
                    this.f5974j.m6221f(this);
                }
                return null;
            default:
                String str3 = f5985u.get(str);
                if (!PdrUtil.isEmpty(str3)) {
                    m6253a(str3, obj, this.f5974j.f5948c, this);
                }
                str.hashCode();
                switch (str) {
                    case "webResume":
                    case "webPause":
                    case "hide":
                    case "pullToRefresh":
                    case "loading":
                    case "rendering":
                        m6234a(str, "{}", false);
                        return null;
                    case "loaded":
                        this.f5987B = -1;
                        JSONArray jSONArray = this.f6017w;
                        if (jSONArray != null) {
                            m6266a(this.f6018x, jSONArray, this, this.f6020z.obtainApp().obtainAppId());
                        }
                        TestUtil.print(TestUtil.CREATE_WEBVIEW, this.f5986A + " 从加载完成分发loaded事件到开始分发事件 " + str);
                        StringBuilder sb = new StringBuilder("EVENTS_LOADED mUrl=");
                        sb.append(this.f5986A);
                        Logger.m5244d(Logger.MAIN_TAG, sb.toString());
                        m6234a(str, "{}", false);
                        return null;
                    case "window_close":
                        m6233a(str, PdrUtil.isEmpty(obj) ? null : String.valueOf(obj));
                        m6241g();
                        return null;
                    case "close":
                        this.f5974j.m6209b(this);
                        m6234a(str, "{}", false);
                        return null;
                    default:
                        m6233a(str, PdrUtil.isEmpty(obj) ? null : String.valueOf(obj));
                        return null;
                }
        }
    }

    /* JADX INFO: renamed from: p */
    public boolean m6290p() {
        return this.f6014c0;
    }

    /* JADX INFO: renamed from: q */
    protected void m6291q() {
    }

    /* JADX INFO: renamed from: r */
    public IWebview m6292r() {
        return this.f6020z.obtainWebView();
    }

    private C2269c(C2267a c2267a, IFrameView iFrameView, String str, String str2, String str3, JSONObject jSONObject) {
        super("NWindow");
        this.f6016v = System.currentTimeMillis();
        this.f6017w = null;
        this.f6018x = null;
        this.f6019y = null;
        this.f5986A = null;
        this.f5987B = -1;
        this.f5988C = null;
        this.f5989D = false;
        this.f5990E = false;
        this.f5991F = 0;
        this.f5992G = false;
        this.f5993H = false;
        this.f5994I = true;
        this.f5995J = false;
        this.f5996K = false;
        this.f5997L = false;
        this.f5998M = false;
        this.f5999N = null;
        this.f6000O = null;
        this.f6001P = null;
        this.f6002Q = null;
        this.f6003R = null;
        this.f6004S = null;
        this.f6005T = null;
        this.f6006U = null;
        this.f6007V = null;
        this.f6008W = true;
        this.f6009X = null;
        this.f6010Y = null;
        this.f6011Z = false;
        this.f6012a0 = "auto";
        this.f6013b0 = 150;
        this.f6014c0 = false;
        this.f6015d0 = null;
        this.f5974j = c2267a;
        this.f5986A = str;
        this.f5976l = str3;
        this.f5979o = jSONObject;
        m6263a(iFrameView, str2);
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x006a  */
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
    /* JADX INFO: renamed from: e */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m6256e(IWebview iWebview, JSONArray jSONArray, C2269c c2269c) {
        boolean z;
        boolean z2;
        boolean z3;
        boolean z4;
        if (c2269c.f5996K) {
            return;
        }
        AdaFrameItem adaFrameItemObtainWebviewParent = (AdaFrameItem) c2269c.f6020z;
        ViewOptions viewOptionsObtainFrameOptions = adaFrameItemObtainWebviewParent.obtainFrameOptions();
        JSONObject jSONObject = JSONUtil.getJSONObject(jSONArray, 0);
        if (!viewOptionsObtainFrameOptions.isTabItem.booleanValue() || jSONObject.isNull("background")) {
            z = false;
        } else {
            try {
                String string = JSONUtil.getString(jSONObject, "background");
                jSONObject.remove("background");
                jSONObject.put(AbsoluteConst.JSON_KEY_TABBG, string);
                z = true;
            } catch (JSONException e2) {
                e2.printStackTrace();
                z = false;
            }
        }
        boolean zM6270a = m6270a(jSONObject, true);
        boolean z5 = !jSONObject.isNull("background");
        if (z5) {
            String lowerCase = JSONUtil.getString(jSONObject, "background").toLowerCase(Locale.ENGLISH);
            z2 = !TextUtils.isEmpty(lowerCase) && lowerCase.equals(Constant.TRANSPARENT);
        }
        if (!jSONObject.isNull(AbsoluteConst.JSON_KEY_WEBBG_TRANSPARENT) && JSONUtil.getBoolean(jSONObject, AbsoluteConst.JSON_KEY_WEBBG_TRANSPARENT)) {
            ((AdaWebview) c2269c.f6020z.obtainWebView()).setBgcolor(0);
        }
        if (c2269c.f5997L || (z5 && !z2)) {
            if (z5) {
                try {
                    String string2 = JSONUtil.getString(jSONObject, "background");
                    if (!jSONObject.isNull(AbsoluteConst.JSON_KEY_ANIMATION_ALPHA_BG)) {
                        viewOptionsObtainFrameOptions.mJsonViewOption.put(AbsoluteConst.JSON_KEY_ANIMATION_ALPHA_BG, JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_ANIMATION_ALPHA_BG));
                    }
                    viewOptionsObtainFrameOptions.mJsonViewOption.put("background", string2);
                    if (jSONObject.has(AbsoluteConst.JSON_KEY_DEBUG_REFRESH)) {
                        viewOptionsObtainFrameOptions.mJsonViewOption.put(AbsoluteConst.JSON_KEY_DEBUG_REFRESH, JSONUtil.getJSONObject(jSONObject, AbsoluteConst.JSON_KEY_DEBUG_REFRESH));
                    }
                    if (jSONObject.has("isUniH5")) {
                        viewOptionsObtainFrameOptions.mJsonViewOption.put("isUniH5", JSONUtil.getBoolean(jSONObject, "isUniH5"));
                    }
                    viewOptionsObtainFrameOptions.updateViewData(viewOptionsObtainFrameOptions.mJsonViewOption);
                } catch (JSONException e3) {
                    e3.printStackTrace();
                }
            }
            JSONObject jSONObject2 = adaFrameItemObtainWebviewParent.obtainFrameOptions().titleNView != null ? adaFrameItemObtainWebviewParent.obtainFrameOptions().titleNView : null;
            adaFrameItemObtainWebviewParent = c2269c.f6020z.obtainWebviewParent();
            if (jSONObject2 != null && adaFrameItemObtainWebviewParent.obtainFrameOptions().titleNView == null) {
                adaFrameItemObtainWebviewParent.obtainFrameOptions().titleNView = jSONObject2;
            }
            if (adaFrameItemObtainWebviewParent.obtainFrameOptions().getParentViewRect() == null) {
                this.f5974j.f5949d.processEvent(IMgr.MgrType.WindowMgr, 74, new Object[]{c2269c.f6020z});
            }
        }
        if (viewOptionsObtainFrameOptions.hasBackground()) {
            adaFrameItemObtainWebviewParent = c2269c.f6020z.obtainWebviewParent();
        }
        adaFrameItemObtainWebviewParent.obtainFrameOptions().allowUpdate = true;
        ViewOptions viewOptionsObtainFrameOptions2 = adaFrameItemObtainWebviewParent.obtainFrameOptions();
        int i2 = viewOptionsObtainFrameOptions2.maskColor;
        try {
        } catch (JSONException e4) {
            e4.printStackTrace();
        }
        JSONObject jSONObject3 = viewOptionsObtainFrameOptions2.titleNView != null ? new JSONObject(viewOptionsObtainFrameOptions2.titleNView.toString()) : null;
        ViewOptions viewOptionsCreateViewOptionsData = ViewOptions.createViewOptionsData(viewOptionsObtainFrameOptions2, viewOptionsObtainFrameOptions2.getParentViewRect());
        IWebview iWebviewObtainWebView = this.f6020z.obtainWebView();
        iWebviewObtainWebView.setWebviewProperty(AbsoluteConst.JSON_KEY_SHAREABLE, jSONObject.optString(AbsoluteConst.JSON_KEY_SHAREABLE));
        if (!JSONUtil.isNull(jSONObject, AbsoluteConst.JSON_KEY_VIDEO_FULL_SCREEN)) {
            iWebviewObtainWebView.setWebviewProperty(AbsoluteConst.JSON_KEY_VIDEO_FULL_SCREEN, jSONObject.optString(AbsoluteConst.JSON_KEY_VIDEO_FULL_SCREEN));
        }
        if (jSONObject.has(AbsoluteConst.EVENTS_PULL_TO_REFRESH)) {
            c2269c.f6020z.obtainWebView().setWebViewEvent(AbsoluteConst.PULL_DOWN_REFRESH, JSONUtil.combinJSONObject(viewOptionsObtainFrameOptions2.mPullToRefresh, JSONUtil.getJSONObject(jSONObject, AbsoluteConst.EVENTS_PULL_TO_REFRESH)));
        }
        if (!JSONUtil.isNull(jSONObject, "bounce")) {
            iWebviewObtainWebView.setWebviewProperty("bounce", jSONObject.optString("bounce"));
        }
        iWebview.setWebViewCacheMode(viewOptionsCreateViewOptionsData.mCacheMode);
        JSONUtil.combinJSONObject(this.f5979o, jSONObject);
        m6240f();
        if (!JSONUtil.isNull(jSONObject, "titleNView")) {
            m6246a(iWebview, c2269c, jSONObject3, jSONObject.optJSONObject("titleNView"));
        } else if (!JSONUtil.isNull(jSONObject, "navigationbar")) {
            m6246a(iWebview, c2269c, jSONObject3, jSONObject.optJSONObject("navigationbar"));
        }
        if (!JSONUtil.isNull(jSONObject, AbsoluteConst.JSON_KEY_UNINVIEW)) {
            m6252a(c2269c, jSONObject.optJSONObject(AbsoluteConst.JSON_KEY_UNINVIEW));
        }
        if (c2269c.f5995J) {
            int i3 = viewOptionsCreateViewOptionsData.background;
            z3 = z;
            float f2 = viewOptionsCreateViewOptionsData.opacity;
            boolean zUpdateViewData = viewOptionsCreateViewOptionsData.updateViewData(jSONObject);
            z4 = z5;
            boolean z6 = (PdrUtil.checkAlphaTransparent(i3) != PdrUtil.checkAlphaTransparent(viewOptionsCreateViewOptionsData.background)) | (f2 != viewOptionsCreateViewOptionsData.opacity);
            if (jSONObject.has(AbsoluteConst.JSON_KEY_RENDER)) {
                c2269c.f6020z.setNeedRender(PdrUtil.isEquals(jSONObject.optString(AbsoluteConst.JSON_KEY_RENDER, "onscreen"), "always"));
            }
            c2269c.f5997L = viewOptionsCreateViewOptionsData.hasBackground();
            if (!JSONUtil.isNull(jSONObject, AbsoluteConst.JSON_KEY_SCROLLINDICATOR)) {
                iWebviewObtainWebView.setScrollIndicator(viewOptionsCreateViewOptionsData.getScrollIndicator());
            }
            if (!JSONUtil.isNull(jSONObject, AbsoluteConst.JSON_KEY_SCALABLE)) {
                iWebviewObtainWebView.setWebviewProperty(AbsoluteConst.JSON_KEY_SCALABLE, String.valueOf(viewOptionsCreateViewOptionsData.scalable));
            }
            iWebviewObtainWebView.setWebviewProperty("injection", viewOptionsCreateViewOptionsData.mInjection);
            iWebviewObtainWebView.setWebviewProperty("plusrequire", viewOptionsCreateViewOptionsData.mPlusrequire);
            iWebviewObtainWebView.setWebviewProperty("geolocation", viewOptionsCreateViewOptionsData.mGeoInject);
            AnimOptions animOptions = adaFrameItemObtainWebviewParent.getAnimOptions();
            if (JSONUtil.isNull(jSONObject, AbsoluteConst.JSON_KEY_TRANSITION)) {
                animOptions.duration = 0;
            } else {
                animOptions.parseTransition(viewOptionsCreateViewOptionsData.transition);
                if (viewOptionsCreateViewOptionsData.transition.isNull("duration")) {
                    animOptions.duration = 0;
                }
            }
            if (!JSONUtil.isNull(jSONObject, "transform")) {
                animOptions.parseTransform(viewOptionsCreateViewOptionsData.transform);
            }
            if (zUpdateViewData || zM6270a || z6) {
                this.f6020z.setFrameOptions_Animate(viewOptionsCreateViewOptionsData);
                adaFrameItemObtainWebviewParent.setFrameOptions_Animate(viewOptionsCreateViewOptionsData);
                ((AdaFrameItem) c2269c.f6020z).getAnimOptions().mOption = (byte) 2;
                Object[] objArr = new Object[4];
                objArr[0] = c2269c.f6020z;
                objArr[1] = Boolean.valueOf(zUpdateViewData);
                if (zUpdateViewData) {
                    zM6270a = false;
                }
                objArr[2] = Boolean.valueOf(zM6270a);
                objArr[3] = Boolean.valueOf(z6);
                this.f5974j.f5949d.processEvent(IMgr.MgrType.WindowMgr, 7, objArr);
            } else {
                viewOptionsObtainFrameOptions2.updateViewData(jSONObject);
                if (i2 != viewOptionsCreateViewOptionsData.maskColor) {
                    adaFrameItemObtainWebviewParent.obtainFrameOptions().maskColor = viewOptionsCreateViewOptionsData.maskColor;
                    ((AdaFrameView) c2269c.f6020z).obtainFrameOptions().maskColor = viewOptionsCreateViewOptionsData.maskColor;
                    ((AdaFrameView) c2269c.f6020z).obtainMainView().invalidate();
                }
            }
        } else {
            z3 = z;
            z4 = z5;
            boolean zUpdateViewData2 = adaFrameItemObtainWebviewParent.obtainFrameOptions().updateViewData(jSONObject);
            adaFrameItemObtainWebviewParent.obtainFrameOptions_Birth().updateViewData(jSONObject);
            ViewOptions viewOptionsObtainFrameOptions3 = adaFrameItemObtainWebviewParent.obtainFrameOptions();
            iWebviewObtainWebView.setScrollIndicator(viewOptionsObtainFrameOptions3.getScrollIndicator());
            iWebviewObtainWebView.setWebviewProperty(AbsoluteConst.JSON_KEY_SCALABLE, String.valueOf(viewOptionsObtainFrameOptions3.scalable));
            iWebviewObtainWebView.setWebviewProperty("injection", viewOptionsCreateViewOptionsData.mInjection);
            iWebviewObtainWebView.setWebviewProperty("plusrequire", viewOptionsCreateViewOptionsData.mPlusrequire);
            iWebviewObtainWebView.setWebviewProperty("geolocation", viewOptionsCreateViewOptionsData.mGeoInject);
            if (zUpdateViewData2) {
                ViewOptions viewOptionsObtainFrameOptions4 = adaFrameItemObtainWebviewParent.obtainFrameOptions();
                int i4 = viewOptionsObtainFrameOptions4.left;
                AdaFrameItem.LayoutParamsUtil.setViewLayoutParams(c2269c.f6020z.obtainMainView(), viewOptionsObtainFrameOptions4.left, viewOptionsObtainFrameOptions4.top, viewOptionsObtainFrameOptions4.width, viewOptionsObtainFrameOptions4.height);
            }
        }
        if (z4 || z3) {
            this.f5974j.f5949d.processEvent(IMgr.MgrType.WindowMgr, 75, new Object[]{c2269c.f6020z});
        }
    }

    @Override // io.dcloud.feature.p054ui.AbstractC2268b
    /* JADX INFO: renamed from: d */
    public AdaFrameItem mo6238d() {
        return (AdaFrameItem) this.f6020z;
    }

    @Override // io.dcloud.feature.p054ui.AbstractC2268b
    /* JADX INFO: renamed from: h */
    public String mo6242h() {
        if (PdrUtil.isEmpty(m6292r().obtainFrameId())) {
            Object[] objArr = new Object[4];
            objArr[0] = this.f5976l;
            objArr[1] = Constants.Name.UNDEFINED;
            objArr[2] = this.f5975k;
            JSONObject jSONObject = this.f6019y;
            objArr[3] = jSONObject != null ? jSONObject.toString() : "{}";
            return StringUtil.format("(function(){return {'uuid':'%s','id':%s,'identity':'%s','extras':%s}})()", objArr);
        }
        Object[] objArr2 = new Object[4];
        objArr2[0] = this.f5976l;
        objArr2[1] = m6292r().obtainFrameId();
        objArr2[2] = this.f5975k;
        JSONObject jSONObject2 = this.f6019y;
        objArr2[3] = jSONObject2 != null ? jSONObject2.toString() : "{}";
        return StringUtil.format("(function(){return {'uuid':'%s','id':'%s','identity':'%s','extras':%s}})()", objArr2);
    }

    /* JADX INFO: renamed from: d */
    private void m6255d(IWebview iWebview, JSONArray jSONArray, C2269c c2269c) {
        String string = JSONUtil.getString(jSONArray, 0);
        String string2 = JSONUtil.getString(jSONArray, 1);
        AnimOptions animOptions = ((AdaFrameItem) c2269c.f6020z).getAnimOptions();
        if (!PdrUtil.isEmpty(string2)) {
            animOptions.duration_close = PdrUtil.parseInt(string2, animOptions.duration_close);
        } else {
            animOptions.duration_close = animOptions.duration_show;
        }
        animOptions.setCloseAnimType(string);
        animOptions.mOption = (byte) 3;
        Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "NWindow.hide view=" + c2269c.mo6238d());
        if (c2269c.f5992G) {
            if (c2269c.m6260k()) {
                m6248a(iWebview, JSONUtil.getJSONObject(jSONArray, 2), c2269c, string);
                this.f5974j.f5949d.processEvent(IMgr.MgrType.WindowMgr, 23, c2269c.f6020z);
            } else {
                onCallBack("hide", null);
                c2269c.f6020z.setVisible(false, true);
            }
            c2269c.f5992G = false;
        } else {
            c2269c.f6020z.setVisible(false, true);
        }
        c2269c.f5993H = true;
    }

    /* JADX INFO: renamed from: a */
    public void m6263a(IFrameView iFrameView, String str) {
        if (iFrameView != null) {
            this.f6020z = iFrameView;
            IWebview iWebviewObtainWebView = iFrameView.obtainWebView();
            if (iWebviewObtainWebView != null) {
                iWebviewObtainWebView.initWebviewUUID(this.f5976l);
                iWebviewObtainWebView.setFrameId(str);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public boolean m6275b(AbstractC2268b abstractC2268b) {
        ArrayList<AbstractC2268b> arrayList = this.f5999N;
        if (arrayList == null) {
            return false;
        }
        return arrayList.contains(abstractC2268b);
    }

    /* JADX INFO: renamed from: b */
    protected void m6273b(C2269c c2269c) {
        if (this.f6010Y == null) {
            this.f6010Y = new ArrayList<>();
        }
        this.f6010Y.add(c2269c);
        c2269c.f6009X = this;
        if (c2269c.m6292r() != null) {
            c2269c.m6292r().setOpener(m6292r());
        }
    }

    /* JADX INFO: renamed from: c */
    protected void m6280c(AbstractC2268b abstractC2268b) {
        ArrayList<AbstractC2268b> arrayList = this.f5999N;
        if (arrayList == null || !arrayList.contains(abstractC2268b)) {
            return;
        }
        this.f5999N.remove(abstractC2268b);
        abstractC2268b.f5972h = null;
        byte bM6237c = abstractC2268b.m6237c();
        boolean z = abstractC2268b instanceof C2269c;
        if (bM6237c == AbstractC2268b.f5965a) {
            this.f6020z.obtainWebView().removeFrameItem(abstractC2268b.mo6238d());
            return;
        }
        if (bM6237c == AbstractC2268b.f5966b) {
            this.f6020z.obtainWebviewParent().removeFrameItem(abstractC2268b.mo6238d());
        } else if (bM6237c == AbstractC2268b.f5967c) {
            this.f6020z.removeFrameItem(abstractC2268b.mo6238d());
            if (z) {
                this.f6020z.obtainWebviewParent().obtainFrameOptions().delRelViewRect(abstractC2268b.mo6238d().obtainFrameOptions());
            }
            mo6238d().resize();
        }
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
    protected void m6264a(IWebview iWebview, String str) {
        this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "ad", "addNativeView", new Object[]{this.f6020z, str}});
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:102:0x026f  */
    /* JADX WARN: Removed duplicated region for block: B:105:0x0297  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00e4  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00f2  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0115  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x012d  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x013a  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x019c  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x01e7  */
    /* JADX WARN: Type inference failed for: r22v0, types: [io.dcloud.common.DHInterface.IContainerView] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void m6267a(AbstractC2268b abstractC2268b) {
        boolean z;
        ViewOptions viewOptionsObtainFrameOptions;
        Object obj;
        AdaContainerFrameItem adaContainerFrameItem;
        String titleNViewId;
        Object titleNView;
        int i2;
        JSONObject jSONObject;
        if (this.f5999N == null) {
            this.f5999N = new ArrayList<>(2);
        }
        AdaFrameItem adaFrameItemMo6238d = abstractC2268b.mo6238d();
        byte bM6237c = abstractC2268b.m6237c();
        if (bM6237c == ViewRect.POSITION_DOCK) {
            adaFrameItemMo6238d.setPosition(abstractC2268b.m6235b());
        } else {
            adaFrameItemMo6238d.setPosition(bM6237c);
        }
        if (this.f5999N.contains(abstractC2268b)) {
            return;
        }
        Object objObtainWebView = null;
        if (abstractC2268b instanceof C2269c) {
            C2269c c2269c = (C2269c) abstractC2268b;
            m6249a(abstractC2268b, c2269c);
            if (this.f5974j.m6206a(c2269c) && this.f5992G) {
                c2269c.f5987B = 4;
                this.f5974j.m6221f(c2269c);
            }
            if (abstractC2268b.mo6238d().obtainMainView().getVisibility() != 0 && !c2269c.f5993H) {
                c2269c.f5992G = true;
                c2269c.f6020z.setVisible(true, true);
                IFrameView iFrameView = c2269c.f6020z;
                if (iFrameView instanceof AdaFrameView) {
                    ((AdaFrameView) iFrameView).dispatchFrameViewEvents(AbsoluteConst.EVENTS_CHILD_INITIALIZE_SHOW, null);
                }
                Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "NWindow.appendView childView set visible true");
            }
            this.f5974j.m6214c(c2269c.f6020z);
            Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "append " + c2269c.f6020z);
            c2269c.f5998M = true;
            c2269c.f5995J = true;
            if (c2269c.m6292r() != null && BaseInfo.isUniAppAppid(c2269c.m6292r().obtainApp())) {
                c2269c.m6292r().setIWebViewFocusable(true);
            }
        } else if (abstractC2268b instanceof C2270d) {
            C2270d c2270d = (C2270d) abstractC2268b;
            c2270d.m6295i();
            c2270d.m6294a(true);
        } else {
            z = false;
            JSONObject jSONObject2 = abstractC2268b.f5979o;
            viewOptionsObtainFrameOptions = ((AdaFrameItem) this.f6020z).obtainFrameOptions();
            AdaWebViewParent adaWebViewParentObtainWebviewParent = this.f6020z.obtainWebviewParent();
            ViewOptions viewOptionsObtainFrameOptions2 = adaWebViewParentObtainWebviewParent.obtainFrameOptions();
            ViewOptions viewOptionsObtainFrameOptions3 = adaFrameItemMo6238d.obtainFrameOptions();
            if (bM6237c != AbstractC2268b.f5967c) {
                objObtainWebView = this.f6020z;
                viewOptionsObtainFrameOptions2.setParentViewRect(viewOptionsObtainFrameOptions.getParentViewRect());
                viewOptionsObtainFrameOptions2.updateViewData(viewOptionsObtainFrameOptions);
            } else {
                if (bM6237c == AbstractC2268b.f5966b) {
                    objObtainWebView = this.f6020z;
                } else if (bM6237c == AbstractC2268b.f5965a) {
                    objObtainWebView = this.f6020z.obtainWebView();
                }
                viewOptionsObtainFrameOptions3.setParentViewRect(((AdaFrameView) this.f6020z).obtainFrameOptions());
            }
            Object obj2 = objObtainWebView;
            if (!viewOptionsObtainFrameOptions.hasBackground()) {
                viewOptionsObtainFrameOptions3.updateViewData(jSONObject2, viewOptionsObtainFrameOptions2.width, viewOptionsObtainFrameOptions2.height, viewOptionsObtainFrameOptions2.mWebviewScale);
                if (viewOptionsObtainFrameOptions3.hasBackground()) {
                    viewOptionsObtainFrameOptions3.left = 0;
                    viewOptionsObtainFrameOptions3.top = 0;
                    viewOptionsObtainFrameOptions3.anim_top = 0;
                    viewOptionsObtainFrameOptions3.anim_left = 0;
                }
            } else {
                viewOptionsObtainFrameOptions3.updateViewData(jSONObject2, viewOptionsObtainFrameOptions.width, viewOptionsObtainFrameOptions.height, viewOptionsObtainFrameOptions.mWebviewScale);
            }
            if (bM6237c != AbstractC2268b.f5967c) {
                viewOptionsObtainFrameOptions3.setParentViewRect(((AdaFrameItem) obj2).obtainFrameOptions());
                ViewRect.layoutDockViewRect(viewOptionsObtainFrameOptions2, viewOptionsObtainFrameOptions3);
                adaWebViewParentObtainWebviewParent.mNeedOrientationUpdate = true;
                viewOptionsObtainFrameOptions2.putRelViewRect(viewOptionsObtainFrameOptions3);
                int i3 = viewOptionsObtainFrameOptions2.left;
                int i4 = viewOptionsObtainFrameOptions2.top;
                int i5 = viewOptionsObtainFrameOptions2.width;
                int i6 = viewOptionsObtainFrameOptions2.height;
                if (BaseInfo.isImmersive && viewOptionsObtainFrameOptions2.isStatusbar) {
                    if (!viewOptionsObtainFrameOptions.isHeightAbsolute()) {
                        i6 += DeviceInfo.sStatusBarHeight;
                    }
                    i4 += DeviceInfo.sStatusBarHeight;
                }
                obj = obj2;
                Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "NWindow.appendView ---> _webview left=" + i3 + ";top=" + i4 + ";width=" + i5 + ";height=" + i6);
                AdaFrameItem.LayoutParamsUtil.setViewLayoutParams(adaWebViewParentObtainWebviewParent.obtainMainView(), i3, i4, i5, i6);
            } else {
                obj = obj2;
            }
            int i7 = viewOptionsObtainFrameOptions3.width;
            int i8 = viewOptionsObtainFrameOptions3.height;
            int i9 = viewOptionsObtainFrameOptions3.left;
            int i10 = viewOptionsObtainFrameOptions3.top;
            ?? r22 = obj;
            abstractC2268b.mo6229a(viewOptionsObtainFrameOptions2.left, viewOptionsObtainFrameOptions2.top, viewOptionsObtainFrameOptions2.width, viewOptionsObtainFrameOptions2.height, i7, i8);
            Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "NWindow.appendView childView=" + abstractC2268b.mo6238d());
            adaContainerFrameItem = (AdaContainerFrameItem) r22;
            adaFrameItemMo6238d.setParentFrameItem(adaContainerFrameItem);
            if (!z) {
                if (bM6237c != AbstractC2268b.f5965a || viewOptionsObtainFrameOptions3.hasHeightAbsolutevalue() || (i2 = viewOptionsObtainFrameOptions2.height) <= 0) {
                    i2 = i8;
                }
                m6245a(r22, adaFrameItemMo6238d, adaFrameItemMo6238d.obtainMainView().getLayoutParams(), i9, i10, i7, i2);
                int iConvertToScreenInt = (bM6237c == AbstractC2268b.f5967c && abstractC2268b.m6235b() == AbstractC2268b.f5970f && (jSONObject = viewOptionsObtainFrameOptions.titleNView) != null && TitleNViewUtil.isTitleTypeForDef(jSONObject)) ? PdrUtil.convertToScreenInt("44px", 0, 0, this.f6020z.obtainWebView().getScale()) + i10 : i10;
                if (!viewOptionsObtainFrameOptions3.isStatusbar && viewOptionsObtainFrameOptions.isStatusbar) {
                    iConvertToScreenInt += DeviceInfo.sStatusBarHeight;
                    if (viewOptionsObtainFrameOptions3.isBottomAbsolute()) {
                        i2 -= DeviceInfo.sStatusBarHeight;
                    }
                }
                if (viewOptionsObtainFrameOptions3.isStatusbar && !viewOptionsObtainFrameOptions3.isBottomAbsolute()) {
                    i2 += DeviceInfo.sStatusBarHeight;
                }
                if (i2 < -1) {
                    i2 = -1;
                }
                AdaFrameItem.LayoutParamsUtil.setViewLayoutParams(adaFrameItemMo6238d.obtainMainView(), i9, iConvertToScreenInt, i7, i2);
            } else {
                r22.addFrameItem(abstractC2268b.mo6238d(), AdaFrameItem.LayoutParamsUtil.createLayoutParams(i9, i10, i7, i8));
            }
            this.f5999N.add(abstractC2268b);
            abstractC2268b.f5972h = this;
            ((AdaFrameView) this.f6020z).sortNativeViewBringToFront();
            if (adaContainerFrameItem.obtainFrameOptions().isStatusbar) {
                abstractC2268b.mo6238d().resize();
            }
            titleNViewId = TitleNViewUtil.getTitleNViewId(this.f6020z);
            if (PdrUtil.isEmpty(titleNViewId) && (titleNView = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, this.f6020z.obtainWebView(), this.f6020z, titleNViewId)) != null && (titleNView instanceof ITitleNView)) {
                ((ITitleNView) titleNView).reMeasure();
                return;
            }
            return;
        }
        z = true;
        JSONObject jSONObject22 = abstractC2268b.f5979o;
        viewOptionsObtainFrameOptions = ((AdaFrameItem) this.f6020z).obtainFrameOptions();
        AdaWebViewParent adaWebViewParentObtainWebviewParent2 = this.f6020z.obtainWebviewParent();
        ViewOptions viewOptionsObtainFrameOptions22 = adaWebViewParentObtainWebviewParent2.obtainFrameOptions();
        ViewOptions viewOptionsObtainFrameOptions32 = adaFrameItemMo6238d.obtainFrameOptions();
        if (bM6237c != AbstractC2268b.f5967c) {
        }
        Object obj22 = objObtainWebView;
        if (!viewOptionsObtainFrameOptions.hasBackground()) {
        }
        if (bM6237c != AbstractC2268b.f5967c) {
        }
        int i72 = viewOptionsObtainFrameOptions32.width;
        int i82 = viewOptionsObtainFrameOptions32.height;
        int i92 = viewOptionsObtainFrameOptions32.left;
        int i102 = viewOptionsObtainFrameOptions32.top;
        ?? r222 = obj;
        abstractC2268b.mo6229a(viewOptionsObtainFrameOptions22.left, viewOptionsObtainFrameOptions22.top, viewOptionsObtainFrameOptions22.width, viewOptionsObtainFrameOptions22.height, i72, i82);
        Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "NWindow.appendView childView=" + abstractC2268b.mo6238d());
        adaContainerFrameItem = (AdaContainerFrameItem) r222;
        adaFrameItemMo6238d.setParentFrameItem(adaContainerFrameItem);
        if (!z) {
        }
        this.f5999N.add(abstractC2268b);
        abstractC2268b.f5972h = this;
        ((AdaFrameView) this.f6020z).sortNativeViewBringToFront();
        if (adaContainerFrameItem.obtainFrameOptions().isStatusbar) {
        }
        titleNViewId = TitleNViewUtil.getTitleNViewId(this.f6020z);
        if (PdrUtil.isEmpty(titleNViewId)) {
        }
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
    /* JADX INFO: renamed from: b */
    protected void m6271b(IWebview iWebview, String str) {
        this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "barcode", "appendToFrameView", new Object[]{this.f6020z, str}});
    }

    /* JADX INFO: renamed from: b */
    void m6272b(IWebview iWebview, JSONArray jSONArray, C2269c c2269c) {
        if (c2269c.f5995J) {
            if (!c2269c.f5996K) {
                this.f5974j.m6209b(c2269c);
                if (c2269c.f5998M) {
                    C2269c c2269c2 = c2269c.f5972h;
                    if (c2269c2 != null) {
                        c2269c2.m6280c(c2269c);
                    }
                    c2269c.mo6238d().onDispose();
                    c2269c.mo6238d().dispose();
                } else {
                    String string = JSONUtil.getString(jSONArray, 0);
                    String string2 = JSONUtil.getString(jSONArray, 1);
                    AnimOptions animOptions = ((AdaFrameItem) c2269c.f6020z).getAnimOptions();
                    if (PdrUtil.isEmpty(string)) {
                        string = "auto";
                    }
                    if (!PdrUtil.isEmpty(string2)) {
                        animOptions.duration_close = PdrUtil.parseInt(string2, animOptions.duration_close);
                    } else if (string.equals(AnimOptions.ANIM_POP_OUT)) {
                        animOptions.duration_close = SpatialRelationUtil.A_CIRCLE_DEGREE;
                    } else {
                        animOptions.duration_close = animOptions.duration_show;
                    }
                    animOptions.setCloseAnimType(string);
                    animOptions.mOption = (byte) 1;
                    m6248a(iWebview, JSONUtil.getJSONObject(jSONArray, 2), c2269c, string);
                    this.f5974j.f5949d.processEvent(IMgr.MgrType.WindowMgr, 2, c2269c.f6020z);
                }
            }
        } else {
            this.f5974j.m6209b(c2269c);
            c2269c.mo6238d().onDispose();
            c2269c.mo6238d().dispose();
        }
        c2269c.mo6239e();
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
    /* JADX INFO: renamed from: c */
    protected void m6279c(IWebview iWebview, String str) {
        this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "livepusher", "appendToFrameView", new Object[]{this.f6020z, str}});
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x00a3  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x00a6  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x00b3  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x00b6  */
    /* JADX INFO: renamed from: c */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m6254c(IWebview iWebview, JSONArray jSONArray, C2269c c2269c) {
        boolean zOptBoolean;
        boolean zOptBoolean2;
        String str;
        boolean z;
        boolean z2;
        Rect rect;
        boolean z3;
        boolean z4 = false;
        String string = JSONUtil.getString(jSONArray, 0);
        String string2 = JSONUtil.getString(jSONArray, 1);
        View viewObtainMainView = this.f5974j.m6200a(string2, string2, (String) null).mo6238d().obtainMainView();
        String string3 = JSONUtil.getString(jSONArray, 2);
        JSONObject jSONObject = JSONUtil.getJSONObject(jSONArray, 3);
        String strOptString = "RGB565";
        if (jSONObject != null) {
            boolean zOptBoolean3 = jSONObject.optBoolean("check", false);
            zOptBoolean = jSONObject.optBoolean("checkKeyboard", false);
            zOptBoolean2 = jSONObject.optBoolean("wholeContent");
            strOptString = jSONObject.optString("bit", "RGB565");
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("clip");
            if (jSONObjectOptJSONObject != null) {
                int width = viewObtainMainView.getWidth();
                int height = viewObtainMainView.getHeight();
                float scale = iWebview.getScale();
                Rect rect2 = new Rect(PdrUtil.convertToScreenInt(jSONObjectOptJSONObject.optString("left"), width, 0, scale), PdrUtil.convertToScreenInt(jSONObjectOptJSONObject.optString("top"), height, 0, scale), PdrUtil.convertToScreenInt(jSONObjectOptJSONObject.optString("width"), width, width, scale), PdrUtil.convertToScreenInt(jSONObjectOptJSONObject.optString("height"), height, height, scale));
                str = strOptString;
                z2 = zOptBoolean2;
                rect = rect2;
                z3 = zOptBoolean3;
                z = zOptBoolean;
                iWebview.obtainFrameView().draw(viewObtainMainView, m6257g(iWebview, string), z3, z, z2, rect, str, !TextUtils.isEmpty(string3) ? null : new h(iWebview, string3), !TextUtils.isEmpty(string3) ? null : new i(iWebview, string3));
            }
            z4 = zOptBoolean3;
        } else {
            zOptBoolean = false;
            zOptBoolean2 = false;
        }
        str = strOptString;
        z = zOptBoolean;
        z2 = zOptBoolean2;
        rect = null;
        z3 = z4;
        iWebview.obtainFrameView().draw(viewObtainMainView, m6257g(iWebview, string), z3, z, z2, rect, str, !TextUtils.isEmpty(string3) ? null : new h(iWebview, string3), !TextUtils.isEmpty(string3) ? null : new i(iWebview, string3));
    }

    /* JADX INFO: renamed from: b */
    boolean m6277b(String str, String str2, boolean z) {
        ArrayList<AbstractC2268b> arrayList = this.f5999N;
        if (arrayList != null) {
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                AbstractC2268b abstractC2268b = this.f5999N.get(size);
                if (abstractC2268b instanceof C2269c) {
                    C2269c c2269c = (C2269c) abstractC2268b;
                    if (c2269c.f5992G && c2269c.m6277b(str, str2, z)) {
                        return true;
                    }
                }
            }
        }
        return m6232a(str) && m6234a(str, str2, z);
    }

    /* JADX INFO: renamed from: c */
    boolean m6281c(String str, String str2, boolean z) {
        ArrayList<AbstractC2268b> arrayList = this.f5999N;
        if (arrayList != null) {
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                AbstractC2268b abstractC2268b = this.f5999N.get(size);
                if (abstractC2268b instanceof C2269c) {
                    C2269c c2269c = (C2269c) abstractC2268b;
                    if (c2269c.f5992G && c2269c.m6281c(str, str2, z)) {
                        return true;
                    }
                }
            }
        }
        if (m6232a(str)) {
            return m6234a(str, str2, z);
        }
        IFrameView iFrameView = this.f6020z;
        if (iFrameView instanceof AdaFrameView) {
            String str3 = ((AdaFrameView) iFrameView).obtainFrameOptions().historyBack;
            if ((str3.equals("backButton") || str3.equals("all")) && this.f6020z.obtainWebView() != null && this.f6020z.obtainWebView().canGoBack()) {
                this.f6020z.obtainWebView().goBackOrForward(-1);
                return true;
            }
        }
        if ("hide".equals(mo6238d().obtainFrameOptions().backButtonAutoControl)) {
            m6255d(this.f6020z.obtainWebView(), JSONUtil.createJSONArray("['auto',null]"), this);
            return true;
        }
        if ("quit".equals(mo6238d().obtainFrameOptions().backButtonAutoControl)) {
            this.f5974j.f5949d.processEvent(IMgr.MgrType.WindowMgr, 20, this.f6020z.obtainApp());
            return false;
        }
        if (!AbsoluteConst.EVENTS_CLOSE.equals(mo6238d().obtainFrameOptions().backButtonAutoControl)) {
            return false;
        }
        m6272b(this.f6020z.obtainWebView(), JSONUtil.createJSONArray("['auto',null]"), this);
        return true;
    }

    /* JADX INFO: renamed from: b */
    boolean m6276b(String str) {
        ArrayList<AbstractC2268b> arrayList = this.f5999N;
        if (arrayList != null) {
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                AbstractC2268b abstractC2268b = this.f5999N.get(size);
                if ((abstractC2268b instanceof C2269c) && ((C2269c) abstractC2268b).m6232a(str)) {
                    return true;
                }
            }
        }
        return m6232a(str);
    }

    /* JADX INFO: renamed from: a */
    private void m6249a(AbstractC2268b abstractC2268b, C2269c c2269c) {
        if (!BaseInfo.isBase(abstractC2268b.m6227a()) || this.f5986A.startsWith(DeviceInfo.HTTP_PROTOCOL) || this.f5986A.startsWith(DeviceInfo.HTTPS_PROTOCOL) || c2269c.f5986A.startsWith(DeviceInfo.HTTP_PROTOCOL) || c2269c.f5986A.startsWith(DeviceInfo.HTTPS_PROTOCOL) || TextUtils.isEmpty(this.f5986A) || TextUtils.isEmpty(c2269c.f5986A)) {
            return;
        }
        Log.i(AbsoluteConst.HBUILDER_TAG, StringUtil.format(AbsoluteConst.FILIATIONLOG, C2271e.m6305c(WebResUtil.getHBuilderPrintUrl(c2269c.m6292r().obtainApp().convert2RelPath(m6292r().obtainUrl()))), C2271e.m6305c(WebResUtil.getHBuilderPrintUrl(c2269c.m6292r().obtainUrl()))));
    }

    /* JADX INFO: renamed from: a */
    private static void m6245a(IContainerView iContainerView, AdaFrameItem adaFrameItem, ViewGroup.LayoutParams layoutParams, int i2, int i3, int i4, int i5) {
        ViewOptions viewOptionsObtainFrameOptions = adaFrameItem.obtainFrameOptions();
        viewOptionsObtainFrameOptions.left = i2;
        viewOptionsObtainFrameOptions.top = i3;
        viewOptionsObtainFrameOptions.width = i4;
        viewOptionsObtainFrameOptions.height = i5;
        viewOptionsObtainFrameOptions.commitUpdate2JSONObject();
        AdaFrameView adaFrameView = (AdaFrameView) adaFrameItem;
        adaFrameView.isChildOfFrameView = true;
        View viewObtainMainView = adaFrameItem.obtainMainView();
        if (adaFrameView.obtainWebView().isUniWebView()) {
            viewObtainMainView.layout(0, 0, i4, i5);
        } else {
            viewObtainMainView.setTop(0);
            viewObtainMainView.setLeft(0);
        }
        ViewHelper.setX(viewObtainMainView, 0.0f);
        ViewHelper.setY(viewObtainMainView, 0.0f);
        iContainerView.addFrameItem(adaFrameItem, AdaFrameItem.LayoutParamsUtil.createLayoutParams(i2, i3, i4, i5));
        Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "appendNWindow Y=" + ViewHelper.getY(viewObtainMainView));
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m6253a(String str, Object obj, List<C2269c> list, C2269c c2269c) {
        Iterator<C2269c> it = list.iterator();
        while (it.hasNext()) {
            JSUtil.broadcastWebviewEvent(it.next().m6292r(), c2269c.f5976l, str, JSONUtil.toJSONableString(String.valueOf(obj)));
        }
        if (!list.contains(c2269c)) {
            JSUtil.broadcastWebviewEvent(c2269c.m6292r(), c2269c.f5976l, str, JSONUtil.toJSONableString(String.valueOf(obj)));
        }
    }

    @Override // io.dcloud.feature.p054ui.AbstractC2268b
    /* JADX INFO: renamed from: e */
    protected void mo6239e() {
        ArrayList<C2269c> arrayList;
        m6258i();
        C2269c c2269c = this.f6009X;
        if (c2269c != null && (arrayList = c2269c.f6010Y) != null) {
            arrayList.remove(this);
        }
        this.f6009X = null;
        this.f5972h = null;
        ArrayList<AbstractC2268b> arrayList2 = this.f5999N;
        if (arrayList2 != null) {
            Iterator<AbstractC2268b> it = arrayList2.iterator();
            while (it.hasNext()) {
                it.next().mo6239e();
            }
            this.f5999N.clear();
            this.f5999N = null;
        }
        this.f6002Q = null;
        this.f6001P = null;
        this.f6003R = null;
        this.f6004S = null;
        this.f6013b0 = 150;
        this.f5980p = null;
        HashMap<String, String> map = this.f5973i;
        if (map != null) {
            map.clear();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:264:0x041b  */
    /* JADX WARN: Removed duplicated region for block: B:380:0x0740  */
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
    @Override // io.dcloud.feature.p054ui.AbstractC2268b
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String mo6228a(IWebview iWebview, String str, JSONArray jSONArray) {
        String str2;
        Exception exc;
        IApp iAppObtainApp;
        String strObtainAppId;
        byte b2;
        String nonString;
        String strWrapJsVar;
        HashMap<String, String> map;
        byte b3;
        JSONObject json;
        Object objProcessEvent;
        try {
            iAppObtainApp = iWebview.obtainFrameView().obtainApp();
            strObtainAppId = iAppObtainApp.obtainAppId();
            str2 = "setFavoriteOptions";
        } catch (Exception e2) {
            e = e2;
            str2 = null;
        }
        try {
            switch (str.hashCode()) {
                case -2087705423:
                    b2 = !str.equals("getTitleNView") ? (byte) -1 : (byte) 65;
                    break;
                case -2081275691:
                    if (str.equals("canForward")) {
                        b2 = 24;
                        break;
                    }
                    break;
                case -2051330937:
                    if (str.equals(AbsoluteConst.EVENTS_LISTEN_RESOURCE_LOADING)) {
                        b2 = 13;
                        break;
                    }
                    break;
                case -2018969440:
                    if (str.equals("setFavoriteOptions")) {
                        b2 = 77;
                        break;
                    }
                    break;
                case -1815848150:
                    if (str.equals("captureSnapshot")) {
                        b2 = 58;
                        break;
                    }
                    break;
                case -1679210541:
                    if (str.equals("setTitleNViewSearchInputFocus")) {
                        b2 = 36;
                        break;
                    }
                    break;
                case -1525164844:
                    if (str.equals("appendPreloadJsFile")) {
                        b2 = 12;
                        break;
                    }
                    break;
                case -1476587689:
                    if (str.equals("showSoftKeybord")) {
                        b2 = 30;
                        break;
                    }
                    break;
                case -1428651141:
                    if (str.equals("setRenderedEventOptions")) {
                        b2 = 73;
                        break;
                    }
                    break;
                case -1411068134:
                    if (str.equals("append")) {
                        b2 = 56;
                        break;
                    }
                    break;
                case -1389361719:
                    if (str.equals("getNavigationbar")) {
                        b2 = 64;
                        break;
                    }
                    break;
                case -1295077293:
                    if (str.equals("setSoftinputTemporary")) {
                        b2 = 81;
                        break;
                    }
                    break;
                case -1291451675:
                    if (str.equals("evalJS")) {
                        b2 = 19;
                        break;
                    }
                    break;
                case -1278805514:
                    if (str.equals("setAssistantType")) {
                        b2 = 40;
                        break;
                    }
                    break;
                case -1263963897:
                    if (str.equals("hideTitleNViewButtonRedDot")) {
                        b2 = 35;
                        break;
                    }
                    break;
                case -1263826761:
                    if (str.equals("resetBounce")) {
                        b2 = 4;
                        break;
                    }
                    break;
                case -1249348039:
                    if (str.equals("getUrl")) {
                        b2 = 10;
                        break;
                    }
                    break;
                case -1205263208:
                    if (str.equals("removeFromParent")) {
                        b2 = 50;
                        break;
                    }
                    break;
                case -1199488876:
                    if (str.equals("setTitleNViewButtonBadge")) {
                        b2 = HebrewProber.SPACE;
                        break;
                    }
                    break;
                case -1199260532:
                    if (str.equals("setPreloadJsFile")) {
                        b2 = 11;
                        break;
                    }
                    break;
                case -1183202654:
                    if (str.equals("setTitleNViewButtonStyle")) {
                        b2 = 39;
                        break;
                    }
                    break;
                case -1093745411:
                    if (str.equals("interceptTouchEvent")) {
                        b2 = 74;
                        break;
                    }
                    break;
                case -1068341284:
                    if (str.equals("checkRenderedContent")) {
                        b2 = 70;
                        break;
                    }
                    break;
                case -1010579351:
                    if (str.equals("opened")) {
                        b2 = 49;
                        break;
                    }
                    break;
                case -1010579337:
                    if (str.equals("opener")) {
                        b2 = 48;
                        break;
                    }
                    break;
                case -995424086:
                    if (str.equals("parent")) {
                        b2 = 51;
                        break;
                    }
                    break;
                case -934641255:
                    if (str.equals(WXWeb.RELOAD)) {
                        b2 = 28;
                        break;
                    }
                    break;
                case -934610812:
                    if (str.equals(AbsoluteConst.XML_REMOVE)) {
                        b2 = 55;
                        break;
                    }
                    break;
                case -934426579:
                    if (str.equals(AbsoluteConst.EVENTS_RESUME)) {
                        b2 = 83;
                        break;
                    }
                    break;
                case -898815851:
                    if (str.equals("isHardwareAccelerated")) {
                        b2 = 61;
                        break;
                    }
                    break;
                case -854558288:
                    if (str.equals("setVisible")) {
                        b2 = 44;
                        break;
                    }
                    break;
                case -677145915:
                    if (str.equals("forward")) {
                        b2 = 22;
                        break;
                    }
                    break;
                case -625809843:
                    if (str.equals("addEventListener")) {
                        b2 = 41;
                        break;
                    }
                    break;
                case -566318518:
                    if (str.equals("getSubNViews")) {
                        b2 = 75;
                        break;
                    }
                    break;
                case -541487286:
                    if (str.equals("removeEventListener")) {
                        b2 = 42;
                        break;
                    }
                    break;
                case -481402894:
                    if (str.equals("hideSoftKeybord")) {
                        b2 = 29;
                        break;
                    }
                    break;
                case -453356751:
                    if (str.equals("clearSnapshot")) {
                        b2 = 59;
                        break;
                    }
                    break;
                case -410173765:
                    if (str.equals("setContentVisible")) {
                        b2 = 45;
                        break;
                    }
                    break;
                case -400905144:
                    if (str.equals("webview_restore")) {
                        b2 = 72;
                        break;
                    }
                    break;
                case -386427104:
                    if (str.equals("evalJSSync")) {
                        b2 = 20;
                        break;
                    }
                    break;
                case -252003491:
                    if (str.equals("setCssFile")) {
                        b2 = 62;
                        break;
                    }
                    break;
                case -251589874:
                    if (str.equals("setCssText")) {
                        b2 = 68;
                        break;
                    }
                    break;
                case -155575552:
                    if (str.equals("removeNativeView")) {
                        b2 = 54;
                        break;
                    }
                    break;
                case -113035288:
                    if (str.equals("isVisible")) {
                        b2 = 43;
                        break;
                    }
                    break;
                case -41183179:
                    if (str.equals("getShareOptions")) {
                        b2 = 80;
                        break;
                    }
                    break;
                case -25924366:
                    if (str.equals("beginPullToRefresh")) {
                        b2 = 1;
                        break;
                    }
                    break;
                case 3015911:
                    if (str.equals("back")) {
                        b2 = 21;
                        break;
                    }
                    break;
                case 3091764:
                    if (str.equals("drag")) {
                        b2 = 66;
                        break;
                    }
                    break;
                case 3091780:
                    if (str.equals("draw")) {
                        b2 = 60;
                        break;
                    }
                    break;
                case 3202370:
                    if (str.equals("hide")) {
                        b2 = 16;
                        break;
                    }
                    break;
                case 3327206:
                    if (str.equals("load")) {
                        b2 = 26;
                        break;
                    }
                    break;
                case 3529469:
                    if (str.equals(AbsoluteConst.EVENTS_WEBVIEW_SHOW)) {
                        b2 = 17;
                        break;
                    }
                    break;
                case 3540994:
                    if (str.equals(Constants.Value.STOP)) {
                        b2 = 27;
                        break;
                    }
                    break;
                case 18100665:
                    if (str.equals(AbsoluteConst.EVENTS_OVERRIDE_URL_LOADING)) {
                        b2 = 15;
                        break;
                    }
                    break;
                case 94746189:
                    if (str.equals("clear")) {
                        b2 = 25;
                        break;
                    }
                    break;
                case 94756344:
                    if (str.equals(AbsoluteConst.EVENTS_CLOSE)) {
                        b2 = 18;
                        break;
                    }
                    break;
                case 98192778:
                    if (str.equals("setBounce")) {
                        b2 = 3;
                        break;
                    }
                    break;
                case 106440182:
                    if (str.equals("pause")) {
                        b2 = 82;
                        break;
                    }
                    break;
                case 282257047:
                    if (str.equals("showBehind")) {
                        b2 = 69;
                        break;
                    }
                    break;
                case 387104256:
                    if (str.equals("endPullToRefresh")) {
                        b2 = 2;
                        break;
                    }
                    break;
                case 471261047:
                    if (str.equals("setOption")) {
                        b2 = 7;
                        break;
                    }
                    break;
                case 509226590:
                    if (str.equals("getTitleNViewSearchInputText")) {
                        b2 = 38;
                        break;
                    }
                    break;
                case 549228759:
                    if (str.equals("canBack")) {
                        b2 = 23;
                        break;
                    }
                    break;
                case 648802871:
                    if (str.equals("updateSubNViews")) {
                        b2 = 76;
                        break;
                    }
                    break;
                case 685878123:
                    if (str.equals("getOption")) {
                        b2 = 6;
                        break;
                    }
                    break;
                case 770098485:
                    if (str.equals("overrideResourceRequest")) {
                        b2 = 14;
                        break;
                    }
                    break;
                case 869569345:
                    if (str.equals("setShareOptions")) {
                        b2 = 79;
                        break;
                    }
                    break;
                case 1081068728:
                    if (str.equals("setBlockNetworkImage")) {
                        b2 = 5;
                        break;
                    }
                    break;
                case 1192599283:
                    if (str.equals("setVolumeButtonEnabled")) {
                        b2 = 31;
                        break;
                    }
                    break;
                case 1295982686:
                    if (str.equals("setFixBottom")) {
                        b2 = 63;
                        break;
                    }
                    break;
                case 1341702384:
                    if (str.equals("findViewById")) {
                        b2 = 46;
                        break;
                    }
                    break;
                case 1348313218:
                    if (str.equals("showTitleNViewButtonRedDot")) {
                        b2 = 34;
                        break;
                    }
                    break;
                case 1355964204:
                    if (str.equals("getFavoriteOptions")) {
                        b2 = 78;
                        break;
                    }
                    break;
                case 1404493423:
                    if (str.equals("setStyle")) {
                        b2 = 8;
                        break;
                    }
                    break;
                case 1518415382:
                    if (str.equals("appendNativeView")) {
                        b2 = 57;
                        break;
                    }
                    break;
                case 1566068146:
                    if (str.equals("removeTitleNViewButtonBadge")) {
                        b2 = 33;
                        break;
                    }
                    break;
                case 1647492569:
                    if (str.equals("setPullToRefresh")) {
                        b2 = 0;
                        break;
                    }
                    break;
                case 1659526655:
                    if (str.equals(RichTextNode.CHILDREN)) {
                        b2 = 52;
                        break;
                    }
                    break;
                case 1747355346:
                    if (str.equals("setTitleNViewSearchInputText")) {
                        b2 = 37;
                        break;
                    }
                    break;
                case 1845118384:
                    if (str.equals("loadData")) {
                        b2 = 53;
                        break;
                    }
                    break;
                case 1872589777:
                    if (str.equals("needTouchEvent")) {
                        b2 = 67;
                        break;
                    }
                    break;
                case 1939606683:
                    if (str.equals("webview_animate")) {
                        b2 = 71;
                        break;
                    }
                    break;
                case 1966196898:
                    if (str.equals("getTitle")) {
                        b2 = 47;
                        break;
                    }
                    break;
                case 1992686733:
                    if (str.equals("getMetrics")) {
                        b2 = 9;
                        break;
                    }
                    break;
                case 2067845868:
                    if (str.equals("isPause")) {
                        b2 = 84;
                        break;
                    }
                    break;
            }
            nonString = "";
            try {
            } catch (Exception e3) {
                e = e3;
                exc = e;
                exc.printStackTrace();
            }
        } catch (Exception e4) {
            exc = e4;
            str2 = null;
            exc.printStackTrace();
        }
        switch (b2) {
            case 0:
                str2 = null;
                Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "refreshLoadingViewsSize setPullToRefresh args=" + jSONArray);
                JSONObject jSONObject = JSONUtil.getJSONObject(jSONArray, 0);
                String string = JSONUtil.getString(jSONArray, 1);
                if (!PdrUtil.isEmpty(string)) {
                    this.f6007V = string;
                }
                this.f6020z.obtainWebView().setWebViewEvent(AbsoluteConst.PULL_DOWN_REFRESH, jSONObject);
                return str2;
            case 1:
                str2 = null;
                this.f6020z.obtainWebView().setWebViewEvent(AbsoluteConst.PULL_REFRESH_BEGIN, null);
                return str2;
            case 2:
                this.f6020z.obtainWebView().endWebViewEvent(AbsoluteConst.PULL_DOWN_REFRESH);
                str2 = null;
                return str2;
            case 3:
                this.f6020z.obtainWebView().setWebViewEvent(AbsoluteConst.BOUNCE_REGISTER, JSONUtil.getJSONObject(jSONArray, 0));
                str2 = null;
                return str2;
            case 4:
                this.f6020z.obtainWebView().endWebViewEvent(AbsoluteConst.BOUNCE_REGISTER);
                str2 = null;
                return str2;
            case 5:
                m6292r().setWebviewProperty(AbsoluteConst.JSON_KEY_BLOCK_NETWORK_IMAGE, JSONUtil.getString(jSONArray, 0));
                str2 = null;
                return str2;
            case 6:
                ViewOptions viewOptionsObtainFrameOptions = ((AdaFrameItem) this.f6020z).obtainFrameOptions();
                if (viewOptionsObtainFrameOptions.hasBackground()) {
                    viewOptionsObtainFrameOptions = this.f6020z.obtainWebviewParent().obtainFrameOptions();
                }
                JSONObject jSONObject2 = new JSONObject(viewOptionsObtainFrameOptions.mJsonViewOption.toString());
                if (jSONObject2.has(AbsoluteConst.JSON_KEY_TABBG)) {
                    String string2 = jSONObject2.getString(AbsoluteConst.JSON_KEY_TABBG);
                    jSONObject2.remove(AbsoluteConst.JSON_KEY_TABBG);
                    jSONObject2.put("background", string2);
                }
                strWrapJsVar = Deprecated_JSUtil.wrapJsVar(jSONObject2.toString(), false);
                return strWrapJsVar;
            case 7:
            case 8:
                m6256e(iWebview, jSONArray, this);
                str2 = null;
                return str2;
            case 9:
                Deprecated_JSUtil.execCallback(iWebview, JSONUtil.getString(jSONArray, 0), m6288n(), JSUtil.f5263OK, true, false);
                str2 = null;
                return str2;
            case 10:
                strWrapJsVar = Deprecated_JSUtil.wrapJsVar(this.f6020z.obtainWebView().obtainFullUrl(), true);
                return strWrapJsVar;
            case 11:
                String string3 = JSONUtil.getString(jSONArray, 0);
                boolean zOptBoolean = jSONArray.optBoolean(1, false);
                if (!PdrUtil.isEmpty(string3)) {
                    this.f6020z.obtainWebView().setPreloadJsFile(this.f6020z.obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), string3), zOptBoolean);
                }
                str2 = null;
                return str2;
            case 12:
                this.f6020z.obtainWebView().appendPreloadJsFile(this.f6020z.obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), JSONUtil.getString(jSONArray, 0)));
                str2 = null;
                return str2;
            case 13:
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(0);
                this.f6005T = jSONArray.optString(1);
                this.f6006U = iWebview;
                this.f6020z.obtainWebView().setListenResourceLoading(jSONObjectOptJSONObject);
                str2 = null;
                return str2;
            case 14:
                this.f6020z.obtainWebView().setOverrideResourceRequest(jSONArray.optJSONArray(0));
                str2 = null;
                return str2;
            case 15:
                JSONObject jSONObjectOptJSONObject2 = jSONArray.optJSONObject(0);
                this.f6003R = jSONArray.optString(1);
                this.f6004S = iWebview;
                this.f6020z.obtainWebView().setOverrideUrlLoadingData(jSONObjectOptJSONObject2);
                str2 = null;
                return str2;
            case 16:
                m6255d(iWebview, jSONArray, this);
                str2 = null;
                return str2;
            case 17:
                m6266a(iWebview, jSONArray, this, strObtainAppId);
                str2 = null;
                return str2;
            case 18:
                m6272b(iWebview, jSONArray, this);
                str2 = null;
                return str2;
            case 19:
                String string4 = JSONUtil.getString(jSONArray, 0);
                IWebview iWebviewObtainWebView = this.f6020z.obtainWebView();
                String string5 = JSONUtil.getString(jSONArray, 1);
                if (!PdrUtil.isEmpty(string5)) {
                    string4 = ReceiveJSValue.registerCallback(string4, new b(iWebview, string5));
                }
                iWebviewObtainWebView.evalJS(string4);
                str2 = null;
                return str2;
            case 20:
                boolean z = Looper.getMainLooper().getThread().getId() == Thread.currentThread().getId();
                String string6 = JSONUtil.getString(jSONArray, 0);
                IWebview iWebviewObtainWebView2 = this.f6020z.obtainWebView();
                if (z) {
                    MessageHandler.post(new c(iWebviewObtainWebView2, string6));
                    return null;
                }
                Object objPostAndWait = MessageHandler.postAndWait(new d(iWebviewObtainWebView2, string6));
                if (objPostAndWait != null) {
                    strWrapJsVar = JSUtil.wrapJsVar(String.valueOf(objPostAndWait));
                    return strWrapJsVar;
                }
                str2 = null;
                return str2;
            case 21:
                IWebview iWebviewObtainWebView3 = this.f6020z.obtainWebView();
                iWebviewObtainWebView3.stopLoading();
                iWebviewObtainWebView3.goBackOrForward(-1);
                str2 = null;
                return str2;
            case 22:
                IWebview iWebviewObtainWebView4 = this.f6020z.obtainWebView();
                iWebviewObtainWebView4.stopLoading();
                iWebviewObtainWebView4.goBackOrForward(1);
                str2 = null;
                return str2;
            case 23:
                Deprecated_JSUtil.execCallback(iWebview, JSONUtil.getString(jSONArray, 0), String.valueOf(this.f6020z.obtainWebView().canGoBack()), JSUtil.f5263OK, true, false);
                str2 = null;
                return str2;
            case 24:
                Deprecated_JSUtil.execCallback(iWebview, JSONUtil.getString(jSONArray, 0), String.valueOf(this.f6020z.obtainWebView().canGoForward()), JSUtil.f5263OK, true, false);
                str2 = null;
                return str2;
            case 25:
                this.f6020z.obtainWebView().clearHistory();
                str2 = null;
                return str2;
            case 26:
                IWebview iWebviewObtainWebView5 = this.f6020z.obtainWebView();
                if (iWebviewObtainWebView5 != null) {
                    String strObtainUrl = iWebviewObtainWebView5.obtainUrl();
                    String string7 = JSONUtil.getString(jSONArray, 0);
                    JSONObject jSONObject3 = JSONUtil.getJSONObject(jSONArray, 2);
                    String strConvert2WebviewFullPath = iWebviewObtainWebView5.obtainFrameView().obtainApp().convert2WebviewFullPath(iWebviewObtainWebView5.obtainFullUrl(), string7);
                    Logger.m5243d("NWindow.load " + strConvert2WebviewFullPath);
                    if (jSONObject3 == null || jSONObject3.length() <= 0) {
                        map = null;
                    } else {
                        map = new HashMap<>(jSONObject3.length());
                        Iterator<String> itKeys = jSONObject3.keys();
                        while (itKeys.hasNext()) {
                            String next = itKeys.next();
                            map.put(next, jSONObject3.optString(next));
                        }
                    }
                    if ((iWebviewObtainWebView5 instanceof AdaWebview) && ((AdaWebview) iWebviewObtainWebView5).checkOverrideUrl(strConvert2WebviewFullPath)) {
                        ((AdaWebview) iWebviewObtainWebView5).mFrameView.dispatchFrameViewEvents(AbsoluteConst.EVENTS_OVERRIDE_URL_LOADING, "{url:'" + strConvert2WebviewFullPath + "'}");
                        return null;
                    }
                    iWebviewObtainWebView5.setLoadURLHeads(string7, map);
                    this.f6020z.obtainWebView().setOriginalUrl(string7);
                    this.f6020z.obtainWebView().reload(strConvert2WebviewFullPath);
                    m6251a(this, strObtainUrl);
                }
                str2 = null;
                return str2;
            case 27:
                this.f6020z.obtainWebView().stopLoading();
                str2 = null;
                return str2;
            case 28:
                m6268a(this, PdrUtil.parseBoolean(JSONUtil.getString(jSONArray, 0), true, false));
                str2 = null;
                return str2;
            case 29:
                DeviceInfo.hideIME(this.f6020z.obtainMainView());
                str2 = null;
                return str2;
            case 30:
                IFrameView iFrameView = this.f6020z;
                if (iFrameView != null && iFrameView.obtainWebView().isUniService()) {
                    DeviceInfo.showIME(this.f6020z.obtainMainView());
                } else {
                    DeviceInfo.showIME(this.f6020z.obtainMainView(), true);
                }
                str2 = null;
                return str2;
            case 31:
                String string8 = JSONUtil.getString(jSONArray, 0);
                if (!PdrUtil.isEmpty(string8)) {
                    DeviceInfo.isVolumeButtonEnabled = Boolean.valueOf(string8).booleanValue();
                }
                str2 = null;
                return str2;
            case 32:
                Object titleNView = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, m6292r(), this.f6020z, TitleNViewUtil.getTitleNViewId(this.f6020z));
                if (titleNView instanceof ITitleNView) {
                    TitleNViewUtil.titleNViewButtonBadge((ITitleNView) titleNView, jSONArray.optJSONObject(0), true);
                }
                str2 = null;
                return str2;
            case 33:
                Object titleNView2 = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, m6292r(), this.f6020z, TitleNViewUtil.getTitleNViewId(this.f6020z));
                if (titleNView2 instanceof ITitleNView) {
                    TitleNViewUtil.titleNViewButtonBadge((ITitleNView) titleNView2, jSONArray.optJSONObject(0), false);
                }
                str2 = null;
                return str2;
            case 34:
                Object titleNView3 = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, m6292r(), this.f6020z, TitleNViewUtil.getTitleNViewId(this.f6020z));
                if (titleNView3 instanceof ITitleNView) {
                    TitleNViewUtil.titleNViewButtonRedDot((ITitleNView) titleNView3, jSONArray.optJSONObject(0), true);
                }
                str2 = null;
                return str2;
            case 35:
                Object titleNView4 = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, m6292r(), this.f6020z, TitleNViewUtil.getTitleNViewId(this.f6020z));
                if (titleNView4 instanceof ITitleNView) {
                    TitleNViewUtil.titleNViewButtonRedDot((ITitleNView) titleNView4, jSONArray.optJSONObject(0), false);
                }
                str2 = null;
                return str2;
            case 36:
                Object titleNView5 = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, m6292r(), this.f6020z, TitleNViewUtil.getTitleNViewId(this.f6020z));
                if (titleNView5 instanceof ITitleNView) {
                    TitleNViewUtil.setTitleNViewSearchInputFocus((ITitleNView) titleNView5, jSONArray.optString(0));
                }
                str2 = null;
                return str2;
            case 37:
                Object titleNView6 = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, m6292r(), this.f6020z, TitleNViewUtil.getTitleNViewId(this.f6020z));
                if (titleNView6 instanceof ITitleNView) {
                    TitleNViewUtil.setTitleNViewSearchInputText((ITitleNView) titleNView6, jSONArray.optString(0));
                }
                str2 = null;
                return str2;
            case 38:
                Object titleNView7 = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, m6292r(), this.f6020z, TitleNViewUtil.getTitleNViewId(this.f6020z));
                if (titleNView7 instanceof ITitleNView) {
                    strWrapJsVar = JSUtil.wrapJsVar(TitleNViewUtil.getTitleNViewSearchInputText((ITitleNView) titleNView7));
                    return strWrapJsVar;
                }
                str2 = null;
                return str2;
            case 39:
                Object titleNView8 = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, m6292r(), this.f6020z, TitleNViewUtil.getTitleNViewId(this.f6020z));
                if (titleNView8 instanceof ITitleNView) {
                    TitleNViewUtil.setTitleNViewButtonStyle((ITitleNView) titleNView8, jSONArray.optString(0), jSONArray.optJSONObject(1), this.f6020z);
                }
                str2 = null;
                return str2;
            case 40:
                m6292r().setAssistantType(jSONArray.getString(0));
                str2 = null;
                return str2;
            case 41:
                String string9 = jSONArray.getString(0);
                m6231a(jSONArray.getString(1), string9, this.f5973i.get(iWebview.getWebviewANID()));
                if (!this.f6020z.obtainWebView().unReceiveTitle() && AbsoluteConst.EVENTS_TITLE_UPDATE.equals(string9)) {
                    onCallBack(AbsoluteConst.EVENTS_TITLE_UPDATE, this.f6020z.obtainWebView().getTitle());
                }
                str2 = null;
                return str2;
            case 42:
                m6236b(jSONArray.getString(1), jSONArray.getString(0));
                str2 = null;
                return str2;
            case 43:
                strWrapJsVar = Deprecated_JSUtil.wrapJsVar(String.valueOf(this.f5992G), false);
                return strWrapJsVar;
            case 44:
                boolean z2 = jSONArray.getBoolean(0);
                this.f5992G = z2;
                this.f6020z.setVisible(z2, true);
                str2 = null;
                return str2;
            case 45:
                boolean z3 = jSONArray.getBoolean(0);
                this.f5994I = z3;
                ((AdaFrameItem) this.f6020z.obtainWebView()).setVisibility(z3 ? AdaFrameItem.VISIBLE : AdaFrameItem.GONE);
                this.f6020z.obtainWebviewParent().setBgcolor(-1);
                str2 = null;
                return str2;
            case 46:
                strWrapJsVar = m6278c(JSONUtil.getString(jSONArray, 0)).mo6242h();
                return strWrapJsVar;
            case 47:
                strWrapJsVar = Deprecated_JSUtil.wrapJsVar(this.f6020z.obtainWebView().obtainPageTitle(), true);
                return strWrapJsVar;
            case 48:
                C2269c c2269c = this.f6009X;
                if (c2269c != null) {
                    strWrapJsVar = c2269c.mo6242h();
                } else {
                    strWrapJsVar = Deprecated_JSUtil.wrapJsVar(StringUtil.format("{'uuid':%s,'id':%s}", Constants.Name.UNDEFINED, Constants.Name.UNDEFINED), false);
                }
                return strWrapJsVar;
            case 49:
                strWrapJsVar = m6244a(this.f6010Y);
                return strWrapJsVar;
            case 50:
                C2269c c2269c2 = this.f5972h;
                if (c2269c2 != null && c2269c2.m6275b((AbstractC2268b) this)) {
                    c2269c2.m6280c(this);
                }
                str2 = null;
                return str2;
            case 51:
                C2269c c2269c3 = this.f5972h;
                if (c2269c3 != null) {
                    strWrapJsVar = c2269c3.mo6242h();
                } else {
                    strWrapJsVar = Deprecated_JSUtil.wrapJsVar(StringUtil.format("{'uuid':%s,'id':%s}", Constants.Name.UNDEFINED, Constants.Name.UNDEFINED), false);
                }
                return strWrapJsVar;
            case 52:
                strWrapJsVar = m6244a(this.f5999N);
                return strWrapJsVar;
            case 53:
                String string10 = JSONUtil.getString(jSONArray, 0);
                JSONObject jSONObject4 = JSONUtil.getJSONObject(jSONArray, 1);
                String nonString2 = "text/html";
                String nonString3 = "utf-8";
                if (jSONObject4 != null) {
                    nonString3 = PdrUtil.getNonString(jSONObject4.optString("encoding"), "utf-8");
                    nonString2 = PdrUtil.getNonString(jSONObject4.optString("mimeType"), "text/html");
                    nonString = PdrUtil.getNonString(jSONObject4.optString("baseURL"), "");
                }
                this.f6020z.obtainWebView().loadContentData(nonString, string10, nonString2, nonString3);
                str2 = null;
                return str2;
            case 54:
                m6285h(iWebview, JSONUtil.getString(jSONArray, 1));
                str2 = null;
                return str2;
            case Opcodes.LSTORE /* 55 */:
                String string11 = JSONUtil.getString(jSONArray, 0);
                AbstractC2268b abstractC2268bM6197a = this.f5974j.m6197a(string11);
                if (abstractC2268bM6197a == null) {
                    abstractC2268bM6197a = this.f5974j.m6200a(string11, string11, (String) null);
                }
                if (m6275b(abstractC2268bM6197a)) {
                    m6280c(abstractC2268bM6197a);
                }
                str2 = null;
                return str2;
            case 56:
                String string12 = JSONUtil.getString(jSONArray, 1);
                AbstractC2268b abstractC2268bM6197a2 = this.f5974j.m6197a(string12);
                if (abstractC2268bM6197a2 == null) {
                    abstractC2268bM6197a2 = this.f5974j.m6200a(string12, string12, (String) null);
                }
                if (!m6275b(abstractC2268bM6197a2) && abstractC2268bM6197a2 != null) {
                    m6267a(abstractC2268bM6197a2);
                }
                str2 = null;
                return str2;
            case Opcodes.DSTORE /* 57 */:
                String string13 = JSONUtil.getString(jSONArray, 1);
                String string14 = JSONUtil.getString(jSONArray, 0);
                switch (string14.hashCode()) {
                    case -1677935844:
                        b3 = !string14.equals("VideoPlayer") ? (byte) -1 : (byte) 2;
                        break;
                    case -1515621005:
                        if (string14.equals("LivePusher")) {
                            b3 = 3;
                            break;
                        }
                        break;
                    case -333584256:
                        if (string14.equals("barcode")) {
                            b3 = 1;
                            break;
                        }
                        break;
                    case 2115:
                        if (string14.equals("Ad")) {
                            b3 = 4;
                            break;
                        }
                        break;
                    case 2390711:
                        if (string14.equals(IFeature.F_MAPS)) {
                            b3 = 0;
                            break;
                        }
                        break;
                    default:
                        break;
                }
                if (b3 == 0) {
                    m6282d(iWebview, string13);
                    m6259j();
                } else if (b3 == 1) {
                    m6271b(iWebview, string13);
                    m6259j();
                } else if (b3 == 2) {
                    m6284f(iWebview, string13);
                    m6259j();
                } else if (b3 == 3) {
                    m6279c(iWebview, string13);
                    m6259j();
                } else if (b3 != 4) {
                    m6283e(iWebview, string13);
                } else {
                    m6264a(iWebview, string13);
                    m6259j();
                }
                str2 = null;
                return str2;
            case 58:
                m6265a(iWebview, jSONArray, this);
                str2 = null;
                return str2;
            case 59:
                this.f6020z.clearSnapshot(jSONArray.getString(0));
                str2 = null;
                return str2;
            case 60:
                m6254c(iWebview, jSONArray, this);
                str2 = null;
                return str2;
            case LockFreeTaskQueueCore.CLOSED_SHIFT /* 61 */:
                strWrapJsVar = JSUtil.wrapJsVar(((AdaFrameItem) this.f6020z).obtainFrameOptions().mUseHardwave);
                return strWrapJsVar;
            case 62:
                String string15 = JSONUtil.getString(jSONArray, 0);
                if (!PdrUtil.isEmpty(string15)) {
                    this.f6020z.obtainWebView().setCssFile(iAppObtainApp.convert2LocalFullPath(iWebview.obtainFullUrl(), string15), null);
                }
                str2 = null;
                return str2;
            case HtmlCompat.FROM_HTML_MODE_COMPACT /* 63 */:
                IWebview iWebviewObtainWebView6 = this.f6020z.obtainWebView();
                iWebviewObtainWebView6.setFixBottom((int) (jSONArray.getInt(0) * iWebviewObtainWebView6.getScale()));
                str2 = null;
                return str2;
            case 64:
            case CharsetProber.ASCII_A_CAPITAL /* 65 */:
                Object objProcessEvent2 = this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{this.f6020z.obtainWebView(), "nativeobj", "getNativeView", new Object[]{this.f6020z, TitleNViewUtil.getTitleNViewId(this.f6020z)}});
                if (objProcessEvent2 != null && (objProcessEvent2 instanceof INativeView) && (json = ((INativeView) objProcessEvent2).toJSON()) != null) {
                    strWrapJsVar = Deprecated_JSUtil.wrapJsVar(json.toString(), false);
                    return strWrapJsVar;
                }
                str2 = null;
                return str2;
            case 66:
                JSONObject jSONObject5 = JSONUtil.getJSONObject(jSONArray, 0);
                JSONObject jSONObject6 = JSONUtil.getJSONObject(jSONArray, 1);
                String string16 = JSONUtil.getString(jSONArray, 2);
                String string17 = JSONUtil.getString(jSONArray, 3);
                if (jSONObject5 != null && !TextUtils.isEmpty(JSONUtil.getString(jSONObject5, "direction")) && !TextUtils.isEmpty(JSONUtil.getString(jSONObject5, "moveMode"))) {
                    ViewOptions viewOptionsObtainFrameOptions2 = mo6238d().obtainFrameOptions();
                    String string18 = JSONUtil.getString(jSONObject6, WXBasicComponentType.VIEW);
                    C2269c c2269cM6200a = !TextUtils.isEmpty(string18) ? this.f5974j.m6200a("", string18, string18) : null;
                    View view = (c2269cM6200a == null && (objProcessEvent = this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "nativeobj", "getNativeView", new Object[]{this.f6020z, string18}})) != null && (objProcessEvent instanceof View)) ? (View) objProcessEvent : null;
                    C2269c c2269cM6200a2 = this.f5974j.m6200a(string16, string16, string16);
                    viewOptionsObtainFrameOptions2.setDragData(jSONObject5, jSONObject6, c2269cM6200a == null ? null : c2269cM6200a.f6020z, c2269cM6200a2 == null ? null : c2269cM6200a2.f6020z, string17 != null ? string17 : null, view);
                }
                str2 = null;
                return str2;
            case 67:
                this.f6020z.obtainWebView().setWebviewProperty("needTouchEvent", AbsoluteConst.TRUE);
                return AbsoluteConst.FALSE;
            case 68:
                String string19 = JSONUtil.getString(jSONArray, 0);
                if (!PdrUtil.isEmpty(string19)) {
                    this.f6020z.obtainWebView().setCssFile(null, string19);
                }
                str2 = null;
                return str2;
            case 69:
                String string20 = JSONUtil.getString(jSONArray, 1);
                if (this.f5974j.m6197a(string20) == null) {
                    m6250a(this.f5974j.m6200a(string20, string20, (String) null), this, strObtainAppId);
                }
                str2 = null;
                return str2;
            case IMgr.WindowEvent.WINDOW_ANIMATION_END /* 70 */:
                m6247a(iWebview, jSONArray);
                str2 = null;
                return str2;
            case IMgr.WindowEvent.ADD_ANIMATION_CALLBACK /* 71 */:
                this.f6020z.animate(iWebview, JSONUtil.getString(jSONArray, 0), JSONUtil.getString(jSONArray, 1));
                str2 = null;
                return str2;
            case IMgr.WindowEvent.WINDOW_CRATE_TITLENVIEW /* 72 */:
                this.f6020z.restore();
                str2 = null;
                return str2;
            case IMgr.WindowEvent.WINDOW_APPEND_TITLENVIEW /* 73 */:
                JSONObject jSONObject7 = JSONUtil.getJSONObject(jSONArray, 0);
                this.f6012a0 = jSONObject7.optString("type", this.f6012a0);
                this.f6013b0 = jSONObject7.optInt("interval", this.f6013b0);
                str2 = null;
                return str2;
            case IMgr.WindowEvent.WINDOW_BACKGROUND_SET_WEBPARENT /* 74 */:
                this.f6020z.interceptTouchEvent(Boolean.valueOf(JSONUtil.getString(jSONArray, 0)).booleanValue());
                str2 = null;
                return str2;
            case IMgr.WindowEvent.WINDOW_UPDATE_BACKGROUND /* 75 */:
                IFrameView iFrameView2 = this.f6020z;
                if (iFrameView2 instanceof AdaFrameView) {
                    AdaFrameView adaFrameView = (AdaFrameView) iFrameView2;
                    ArrayList<INativeView> arrayList = adaFrameView.mChildNativeViewList;
                    if (arrayList != null) {
                        JSONArray jSONArray2 = new JSONArray();
                        Iterator<INativeView> it = arrayList.iterator();
                        while (it.hasNext()) {
                            jSONArray2.put(it.next().toJSON());
                        }
                        strWrapJsVar = Deprecated_JSUtil.wrapJsVar(jSONArray2.toString(), false);
                    } else if (adaFrameView.obtainFrameOptions().mSubNViews != null) {
                        strWrapJsVar = Deprecated_JSUtil.wrapJsVar(adaFrameView.obtainFrameOptions().mSubNViews.toString(), false);
                    }
                    return strWrapJsVar;
                }
                str2 = null;
                return str2;
            case IMgr.WindowEvent.CHECK_RESTART_TOP_WEBVIEW /* 76 */:
                IFrameView iFrameView3 = this.f6020z;
                if (iFrameView3 instanceof AdaFrameView) {
                    SubNViewsUtil.updateSubNViews((AdaFrameView) iFrameView3, jSONArray.getJSONArray(0));
                }
                str2 = null;
                return str2;
            case IMgr.WindowEvent.TITLE_BAR_MENU_ITEM_CLICK /* 77 */:
                this.f6020z.obtainWebView().setWebviewProperty("setFavoriteOptions", jSONArray.getString(0));
                str2 = null;
                return str2;
            case IMgr.WindowEvent.OBTAIN_MP_TOP_PAGE_URL /* 78 */:
                String webviewProperty = this.f6020z.obtainWebView().getWebviewProperty("getFavoriteOptions");
                if (!TextUtils.isEmpty(webviewProperty)) {
                    strWrapJsVar = Deprecated_JSUtil.wrapJsVar(webviewProperty, false);
                    return strWrapJsVar;
                }
                str2 = null;
                return str2;
            case 79:
                this.f6020z.obtainWebView().setWebviewProperty("setShareOptions", jSONArray.getString(0));
                str2 = null;
                return str2;
            case 80:
                String webviewProperty2 = this.f6020z.obtainWebView().getWebviewProperty("getShareOptions");
                if (!TextUtils.isEmpty(webviewProperty2)) {
                    strWrapJsVar = Deprecated_JSUtil.wrapJsVar(webviewProperty2, false);
                    return strWrapJsVar;
                }
                str2 = null;
                return str2;
            case IMgr.WindowEvent.OBTAIN_APP_TOP_PAGE_DIRECT /* 81 */:
                DCKeyboardManager.getInstance().setHTMLInputRect(this.f6020z.obtainWebView(), jSONArray.getString(0));
                str2 = null;
                return str2;
            case 82:
                IWebview iWebviewObtainWebView7 = this.f6020z.obtainWebView();
                if (iWebviewObtainWebView7 != null) {
                    iWebviewObtainWebView7.pause();
                }
                str2 = null;
                return str2;
            case 83:
                IWebview iWebviewObtainWebView8 = this.f6020z.obtainWebView();
                if (iWebviewObtainWebView8 != null) {
                    iWebviewObtainWebView8.resume();
                }
                str2 = null;
                return str2;
            case 84:
                IWebview iWebviewObtainWebView9 = this.f6020z.obtainWebView();
                if (iWebviewObtainWebView9 != null) {
                    strWrapJsVar = JSUtil.wrapJsVar(iWebviewObtainWebView9.isPause());
                    return strWrapJsVar;
                }
                str2 = null;
                return str2;
            default:
                str2 = null;
                return str2;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:7:0x002c, code lost:
    
        if (r1.f6020z.obtainMainView().getVisibility() == 0) goto L12;
     */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m6247a(IWebview iWebview, JSONArray jSONArray) {
        String string = JSONUtil.getString(jSONArray, 0);
        String string2 = JSONUtil.getString(jSONArray, 1);
        C2269c c2269cM6200a = this.f5974j.m6200a(string, string, (String) null);
        if (c2269cM6200a != null) {
            try {
                if (c2269cM6200a.f6020z.obtainMainView().getParent() != null) {
                }
            } catch (Exception e2) {
                e2.printStackTrace();
                Deprecated_JSUtil.execCallback(iWebview, string2, "{\"code\":-100,\"message\":\"\"+sWeb.getContext().getString(R.string.dcloud_ui_webview_not_finished)+\"\"}", JSUtil.ERROR, true, false);
            }
        }
        Deprecated_JSUtil.execCallback(iWebview, string2, "{\"code\":-100,\"message\":\"" + iWebview.getContext().getString(C1853R.string.dcloud_ui_webview_not_finished) + "\"}", JSUtil.ERROR, true, false);
        return;
        IWebview iWebviewM6292r = c2269cM6200a.m6292r();
        JSONObject jSONObject = JSONUtil.getJSONObject(jSONArray, 2);
        String strOptString = (jSONObject == null || !jSONObject.has("type")) ? "auto" : jSONObject.optString("type", "auto");
        ViewGroup viewGroupObtainWindowView = iWebviewM6292r.obtainWindowView();
        if (viewGroupObtainWindowView != null) {
            viewGroupObtainWindowView.post(new e(iWebviewM6292r, strOptString, iWebview, string2));
        }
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
    /* JADX INFO: renamed from: a */
    private void m6250a(AbstractC2268b abstractC2268b, C2269c c2269c, String str) {
        C2269c c2269c2 = (C2269c) abstractC2268b;
        if (c2269c2.f5992G) {
            c2269c.f6016v = c2269c2.f6016v - 1;
            c2269c.f5992G = true;
            c2269c.f5995J = true;
            c2269c.f5993H = false;
            this.f5974j.m6204a(str, c2269c, this.f5974j.m6212c(this));
            this.f5974j.f5949d.processEvent(IMgr.MgrType.WindowMgr, 45, new Object[]{c2269c.f6020z, c2269c2.f6020z});
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6251a(C2269c c2269c, String str) {
        IApp iAppObtainApp;
        if (c2269c == null || PdrUtil.isEmpty(str) || (iAppObtainApp = c2269c.m6292r().obtainApp()) == null) {
            return;
        }
        C2269c c2269c2 = c2269c.f6009X;
        if (c2269c2 != null) {
            str = c2269c2.m6292r().obtainUrl();
        }
        String strObtainUrl = c2269c.m6292r().obtainUrl();
        if (!BaseInfo.isBase(c2269c.m6227a()) || TextUtils.isEmpty(str) || TextUtils.isEmpty(strObtainUrl) || str.startsWith(DeviceInfo.HTTP_PROTOCOL) || strObtainUrl.startsWith(DeviceInfo.HTTP_PROTOCOL)) {
            return;
        }
        Log.i(AbsoluteConst.HBUILDER_TAG, StringUtil.format(AbsoluteConst.OPENLOG, WebResUtil.getHBuilderPrintUrl(iAppObtainApp.convert2RelPath(WebResUtil.getOriginalUrl(str))), WebResUtil.getHBuilderPrintUrl(iAppObtainApp.convert2RelPath(WebResUtil.getOriginalUrl(strObtainUrl)))));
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
    /* JADX INFO: renamed from: a */
    void m6266a(IWebview iWebview, JSONArray jSONArray, C2269c c2269c, String str) {
        String str2;
        if (this.f5974j.m6206a(c2269c)) {
            Logger.m5244d(Logger.StreamApp_TAG, "showWebview url=" + c2269c.f5986A);
            c2269c.f5987B = 1;
            this.f5974j.m6221f(c2269c);
            c2269c.f5988C = new Object[]{iWebview, jSONArray, c2269c, str};
            return;
        }
        c2269c.f6016v = System.currentTimeMillis();
        c2269c.f5992G = true;
        String string = JSONUtil.getString(jSONArray, 0);
        String string2 = JSONUtil.getString(jSONArray, 1);
        String string3 = JSONUtil.getString(jSONArray, 3);
        this.f6001P = string3;
        if (!PdrUtil.isEmpty(string3)) {
            this.f6002Q = iWebview;
        }
        AnimOptions animOptions = ((AdaFrameItem) c2269c.f6020z).getAnimOptions();
        if (PdrUtil.isEquals("auto", string)) {
            str2 = animOptions.mAnimType;
        } else {
            str2 = PdrUtil.isEmpty(string) ? "none" : string;
        }
        animOptions.mAnimType = str2;
        boolean z = !PdrUtil.isEquals("none", str2);
        if (PdrUtil.isEmpty(string2)) {
            if (animOptions.mAnimType.equals(AnimOptions.ANIM_POP_IN)) {
                animOptions.duration_show = 300;
            }
        } else {
            animOptions.duration_show = PdrUtil.parseInt(string2, animOptions.duration_show);
        }
        if (!c2269c.f5993H && c2269c.f5995J) {
            z = false;
        }
        this.f5974j.m6204a(str, c2269c, this.f5974j.m6212c(this));
        m6248a(iWebview, JSONUtil.getJSONObject(jSONArray, 4), c2269c, string);
        if (c2269c.f5993H) {
            animOptions.mOption = (byte) 4;
            this.f5974j.f5949d.processEvent(IMgr.MgrType.WindowMgr, 24, c2269c.f6020z);
        } else {
            animOptions.mOption = (byte) 0;
            c2269c.f5995J = true;
            this.f5974j.f5949d.processEvent(IMgr.MgrType.WindowMgr, 1, new Object[]{c2269c.f6020z, Boolean.valueOf(z)});
        }
        c2269c.f5993H = false;
        Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "show " + c2269c.f6020z + ";webview_name=" + m6292r().obtainFrameId());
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
    private void m6248a(IWebview iWebview, JSONObject jSONObject, C2269c c2269c, String str) {
        Object obj;
        JSONObject jSONObjectOptJSONObject;
        if (jSONObject != null) {
            String strOptString = jSONObject.optString(AbsoluteConst.ACCELERATION);
            String str2 = TextUtils.isEmpty(strOptString) ? "auto" : strOptString;
            String strOptString2 = jSONObject.optString("action", "none");
            c2269c.f6020z.setAccelerationType(str2);
            if (jSONObject.has(AbsoluteConst.CAPTURE)) {
                JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject(AbsoluteConst.CAPTURE);
                if (jSONObjectOptJSONObject2 == null) {
                    return;
                }
                String strOptString3 = jSONObjectOptJSONObject2.optString("__id__");
                if (jSONObjectOptJSONObject2.has("type") && jSONObjectOptJSONObject2.optString("type").equals(AbsoluteConst.NATIVE_NVIEW)) {
                    obj = "getNativeView";
                    Object objProcessEvent = this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "nativeobj", "getNativeView", new Object[]{this.f6020z, strOptString3}});
                    if (objProcessEvent != null && (objProcessEvent instanceof INativeView)) {
                        c2269c.f6020z.setSnapshotView((INativeView) objProcessEvent, strOptString2);
                        c2269c.f6020z.setSnapshot(null);
                    }
                } else {
                    obj = "getNativeView";
                    INativeBitmap iNativeBitmapM6257g = m6257g(c2269c.f6020z.obtainWebView(), strOptString3);
                    c2269c.f6020z.setSnapshot(iNativeBitmapM6257g != null ? iNativeBitmapM6257g.getBitmap() : null);
                    c2269c.f6020z.setSnapshotView(null, "none");
                }
            } else {
                obj = "getNativeView";
            }
            IFrameView iFrameViewFindPageB = c2269c.f6020z.findPageB();
            if (iFrameViewFindPageB != null) {
                iFrameViewFindPageB.setAccelerationType(str2);
                if (!jSONObject.has("otherCapture") || (jSONObjectOptJSONObject = jSONObject.optJSONObject("otherCapture")) == null) {
                    return;
                }
                String strOptString4 = jSONObjectOptJSONObject.optString("__id__");
                if (jSONObjectOptJSONObject.has("type") && jSONObjectOptJSONObject.optString("type").equals(AbsoluteConst.NATIVE_NVIEW)) {
                    Object objProcessEvent2 = this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "nativeobj", obj, new Object[]{iFrameViewFindPageB, strOptString4}});
                    if (objProcessEvent2 == null || !(objProcessEvent2 instanceof INativeView)) {
                        return;
                    }
                    iFrameViewFindPageB.setSnapshotView((INativeView) objProcessEvent2, strOptString2);
                    iFrameViewFindPageB.setSnapshot(null);
                    return;
                }
                INativeBitmap iNativeBitmapM6257g2 = m6257g(iFrameViewFindPageB.obtainWebView(), strOptString4);
                iFrameViewFindPageB.setSnapshot(iNativeBitmapM6257g2 != null ? iNativeBitmapM6257g2.getBitmap() : null);
                iFrameViewFindPageB.setSnapshotView(null, "none");
                return;
            }
            return;
        }
        c2269c.f6020z.setSnapshot(null);
        c2269c.f6020z.setAccelerationType("auto");
        IFrameView iFrameViewFindPageB2 = c2269c.f6020z.findPageB();
        if (iFrameViewFindPageB2 != null) {
            iFrameViewFindPageB2.setSnapshot(null);
            iFrameViewFindPageB2.setAccelerationType("auto");
        }
    }

    /* JADX INFO: renamed from: a */
    void m6265a(IWebview iWebview, JSONArray jSONArray, C2269c c2269c) {
        String string = JSONUtil.getString(jSONArray, 0);
        String string2 = JSONUtil.getString(jSONArray, 1);
        c2269c.f6020z.captureSnapshot(string, TextUtils.isEmpty(string2) ? null : new f(iWebview, string2), TextUtils.isEmpty(string2) ? null : new g(iWebview, string2));
    }

    /* JADX INFO: renamed from: a */
    void m6268a(C2269c c2269c, boolean z) {
        c2269c.f6020z.obtainWebView().reload(z);
    }

    /* JADX INFO: renamed from: a */
    boolean m6270a(JSONObject jSONObject, boolean z) {
        boolean z2 = false;
        if (!jSONObject.isNull(AbsoluteConst.JSON_KEY_ZINDEX)) {
            try {
                int i2 = Integer.parseInt(JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_ZINDEX));
                if (i2 != this.f5991F) {
                    z2 = true;
                    this.f5991F = i2;
                    ((AdaFrameView) this.f6020z).mZIndex = i2;
                    if (z) {
                        this.f5974j.m6223g(this);
                    }
                }
            } catch (Exception unused) {
            }
        }
        return z2;
    }

    /* JADX INFO: renamed from: a */
    private static String m6244a(ArrayList arrayList) {
        StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i2 = 0; i2 < size; i2++) {
                AbstractC2268b abstractC2268b = (AbstractC2268b) arrayList.get(i2);
                if (abstractC2268b instanceof C2269c) {
                    stringBuffer.append(((C2269c) abstractC2268b).mo6242h());
                } else {
                    stringBuffer.append("'" + abstractC2268b.f5976l + "'");
                }
                if (i2 != size - 1) {
                    stringBuffer.append(",");
                }
            }
        }
        stringBuffer.append(Operators.ARRAY_END_STR);
        return stringBuffer.toString();
    }

    /* JADX WARN: Removed duplicated region for block: B:150:0x0114 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:153:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:35:0x013f  */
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
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:35:0x013f -> B:36:0x0140). Please report as a decompilation issue!!! */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m6246a(IWebview iWebview, C2269c c2269c, JSONObject jSONObject, JSONObject jSONObject2) {
        boolean z;
        boolean z2;
        boolean z3;
        String string;
        String strOptString;
        String strOptString2;
        String strOptString3;
        String str;
        String str2;
        JSONObject jSONObject3;
        JSONObject jSONObject4;
        String str3;
        String strChangeColorAlpha;
        String str4;
        Object obj;
        if (jSONObject == null) {
            AdaFrameItem adaFrameItem = (AdaFrameItem) c2269c.f6020z;
            ViewOptions viewOptionsObtainFrameOptions = adaFrameItem.obtainFrameOptions();
            String titleNViewId = TitleNViewUtil.getTitleNViewId(c2269c.f6020z);
            AbsMgr absMgr = this.f5974j.f5949d;
            IMgr.MgrType mgrType = IMgr.MgrType.WindowMgr;
            absMgr.processEvent(mgrType, 72, new Object[]{adaFrameItem, jSONObject2, titleNViewId});
            viewOptionsObtainFrameOptions.setTitleNView(jSONObject2, c2269c.m6292r());
            this.f5974j.f5949d.processEvent(mgrType, 73, new Object[]{adaFrameItem, iWebview.obtainFrameView()});
            if (c2269c.f6020z.obtainWebView().isUniWebView()) {
                ((AdaUniWebView) c2269c.f6020z.obtainWebView()).titleNViewRefresh();
                return;
            }
            return;
        }
        if (jSONObject2 == null) {
            return;
        }
        boolean zPaddingIsChanged = TitleNViewUtil.paddingIsChanged(jSONObject, jSONObject2);
        boolean zBackgroundIsChanged = TitleNViewUtil.backgroundIsChanged(jSONObject, jSONObject2);
        boolean zBackgroundImageIsChanged = TitleNViewUtil.backgroundImageIsChanged(jSONObject, jSONObject2);
        boolean zTitleAlignIsChanged = TitleNViewUtil.titleAlignIsChanged(jSONObject, jSONObject2);
        boolean zRedDotChange = TitleNViewUtil.redDotChange(jSONObject, jSONObject2);
        TitleNViewUtil.titleNViewStyleNoTitle(jSONObject);
        boolean zTitleIsChanged = TitleNViewUtil.titleIsChanged(jSONObject, jSONObject2);
        boolean zTitleColorIsChanged = TitleNViewUtil.titleColorIsChanged(jSONObject, jSONObject2);
        boolean zTitleSizeIsChanged = TitleNViewUtil.titleSizeIsChanged(jSONObject, jSONObject2);
        boolean zTitleOverflowIsChanged = TitleNViewUtil.titleOverflowIsChanged(jSONObject, jSONObject2);
        boolean zSplitLineIsChanged = TitleNViewUtil.splitLineIsChanged(jSONObject, jSONObject2);
        boolean zBackButtonIsChanged = TitleNViewUtil.backButtonIsChanged(jSONObject, jSONObject2);
        boolean zProgressIsChanged = TitleNViewUtil.progressIsChanged(jSONObject, jSONObject2);
        boolean zHas = jSONObject2.has("homeButton");
        boolean zIsButtonsIsChanged = TitleNViewUtil.isButtonsIsChanged(jSONObject, jSONObject2);
        boolean zIsSearchInputChange = TitleNViewUtil.isSearchInputChange(jSONObject, jSONObject2);
        boolean zSubTitleIconChanged = TitleNViewUtil.subTitleIconChanged(jSONObject, jSONObject2);
        boolean zIsShadowChanged = TitleNViewUtil.isShadowChanged(jSONObject, jSONObject2);
        String titleNViewId2 = TitleNViewUtil.getTitleNViewId(c2269c.f6020z);
        JSONObject jSONObjectCreateJSONObject = JSONUtil.createJSONObject(jSONObject.toString());
        JSONObject jSONObjectCreateJSONObject2 = JSONUtil.createJSONObject(jSONObject2.toString());
        JSONUtil.combinJSONObject(jSONObjectCreateJSONObject, jSONObjectCreateJSONObject2);
        int i2 = ((AdaFrameItem) c2269c.f6020z).obtainFrameOptions().coverage;
        if (jSONObjectCreateJSONObject != null) {
            z2 = zTitleAlignIsChanged;
            if (jSONObjectCreateJSONObject.has("coverage")) {
                z3 = zRedDotChange;
                z = zHas;
                ((AdaFrameItem) c2269c.f6020z).obtainFrameOptions().coverage = PdrUtil.convertToScreenInt(jSONObjectCreateJSONObject.optString("coverage"), PlatformUtil.SCREEN_WIDTH(c2269c.m6227a()), i2, c2269c.m6292r().getScale());
                if (jSONObjectCreateJSONObject == null) {
                    if (jSONObject2.has("titleText")) {
                        Object obj2 = jSONObjectCreateJSONObject.get("titleText");
                        string = (obj2 == null || !(obj2 instanceof String)) ? null : obj2.toString();
                    } else if (jSONObject2.has("titletext") && (obj = jSONObjectCreateJSONObject.get("titletext")) != null && (obj instanceof String)) {
                        string = obj.toString();
                    }
                    if (jSONObject2.has("titleColor")) {
                        strOptString = jSONObjectCreateJSONObject.optString("titleColor");
                    } else {
                        strOptString = jSONObject2.has("titlecolor") ? jSONObjectCreateJSONObject.optString("titlecolor") : null;
                    }
                    if (TextUtils.isEmpty(strOptString)) {
                        strOptString = jSONObjectCreateJSONObject.optString("titleColor");
                        if (TextUtils.isEmpty(strOptString)) {
                            strOptString = jSONObjectCreateJSONObject.optString("titlecolor");
                        }
                    }
                    if (Constant.TRANSPARENT.equals(jSONObject2.optString("type")) && !TextUtils.isEmpty(strOptString)) {
                        strOptString = TitleNViewUtil.changeColorAlpha(strOptString, 0.0f);
                    }
                    if (jSONObject2.has("titleSize")) {
                        strOptString2 = jSONObjectCreateJSONObject.optString("titleSize");
                    } else {
                        strOptString2 = jSONObject2.has("titlesize") ? jSONObjectCreateJSONObject.optString("titlesize") : null;
                    }
                    if (TextUtils.isEmpty(strOptString2)) {
                        strOptString2 = jSONObjectCreateJSONObject.optString("titleSize");
                        if (TextUtils.isEmpty(strOptString2)) {
                            strOptString2 = jSONObjectCreateJSONObject.optString("titlesize");
                        }
                    }
                    String str5 = strOptString2;
                    String strOptString4 = jSONObjectCreateJSONObject.optString("titleOverflow");
                    if (jSONObject2.has("backgroundColor")) {
                        strOptString3 = jSONObjectCreateJSONObject.optString("backgroundColor");
                    } else {
                        strOptString3 = jSONObject2.has("backgroundcolor") ? jSONObjectCreateJSONObject.optString("backgroundcolor") : null;
                    }
                    if (TextUtils.isEmpty(strOptString3)) {
                        strOptString3 = jSONObjectCreateJSONObject.optString("backgroundColor");
                        if (TextUtils.isEmpty(strOptString3)) {
                            strOptString3 = jSONObjectCreateJSONObject.optString("backgroundcolor");
                        }
                    }
                    String str6 = strOptString3;
                    String strOptString5 = jSONObject2.has(Constants.Name.BACKGROUND_IMAGE) ? jSONObjectCreateJSONObject.optString(Constants.Name.BACKGROUND_IMAGE) : null;
                    if (!zBackgroundIsChanged || TextUtils.isEmpty(str6)) {
                        str = str5;
                        str2 = "type";
                        jSONObject3 = jSONObjectCreateJSONObject;
                    } else {
                        if (Constant.TRANSPARENT.equals(jSONObjectCreateJSONObject.optString("type"))) {
                            strChangeColorAlpha = TitleNViewUtil.changeColorAlpha(str6, 0.0f);
                        } else {
                            strChangeColorAlpha = "float".equals(jSONObjectCreateJSONObject.optString("type")) ? str6 : TitleNViewUtil.changeColorAlpha(str6, 1.0f);
                        }
                        if (((AdaFrameItem) c2269c.f6020z).obtainFrameOptions().isStatusbar || !c2269c.f6020z.obtainApp().obtainStatusBarMgr().isImmersive) {
                            str4 = "";
                        } else {
                            str4 = ",'statusbar':{'background':'" + strChangeColorAlpha + "','backgroundnoalpha':'" + str6 + "'}";
                        }
                        AbsMgr absMgr2 = this.f5974j.f5949d;
                        IMgr.MgrType mgrType2 = IMgr.MgrType.FeatureMgr;
                        str2 = "type";
                        jSONObject3 = jSONObjectCreateJSONObject;
                        StringBuilder sb = new StringBuilder("['");
                        sb.append(titleNViewId2);
                        sb.append("','");
                        sb.append(titleNViewId2);
                        str = str5;
                        sb.append("',{'backgroundColor':'");
                        sb.append(strChangeColorAlpha);
                        sb.append("'");
                        sb.append(str4);
                        sb.append("}]");
                        absMgr2.processEvent(mgrType2, 1, new Object[]{c2269c.m6292r(), "nativeobj", "setStyle", JSONUtil.createJSONArray(sb.toString())});
                    }
                    JSONArray jSONArrayOptJSONArray = jSONObjectCreateJSONObject2.optJSONArray("tags");
                    if (jSONArrayOptJSONArray != null) {
                        this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{c2269c.m6292r(), "nativeobj", "view_draw", JSONUtil.createJSONArray("['" + titleNViewId2 + "','" + titleNViewId2 + "'," + jSONArrayOptJSONArray.toString() + Operators.ARRAY_END_STR)});
                    }
                    Object titleNView = TitleNViewUtil.getTitleNView(this.f5974j.f5949d, c2269c.m6292r(), c2269c.f6020z, titleNViewId2);
                    if (titleNView instanceof ITitleNView) {
                        ITitleNView iTitleNView = (ITitleNView) titleNView;
                        if (zTitleIsChanged) {
                            iTitleNView.setTitleText(string);
                        }
                        if (zTitleColorIsChanged) {
                            iTitleNView.setTitleColor(strOptString);
                        }
                        if (zTitleSizeIsChanged) {
                            iTitleNView.setTitleSize(str);
                        }
                        if (zTitleOverflowIsChanged) {
                            iTitleNView.setTitleOverflow(strOptString4);
                        }
                        if (zPaddingIsChanged) {
                            jSONObject4 = jSONObject3;
                            TitleNViewUtil.setTitleNViewPadding(iTitleNView, c2269c.m6292r(), jSONObject4);
                        } else {
                            jSONObject4 = jSONObject3;
                        }
                        if (zSplitLineIsChanged) {
                            str3 = "['";
                            TitleNViewUtil.setSplitLine(iTitleNView, c2269c.m6292r(), jSONObject.optJSONObject("splitLine"), jSONObject2.optJSONObject("splitLine"), false, jSONObject4.optString(str2));
                        } else {
                            str3 = "['";
                        }
                        if (zBackButtonIsChanged) {
                            TitleNViewUtil.setBackButton(iTitleNView, jSONObject4, c2269c.f6020z.getFrameType());
                        }
                        if (zProgressIsChanged) {
                            TitleNViewUtil.setProgress(iTitleNView, jSONObject4);
                        }
                        if (zIsSearchInputChange) {
                            TitleNViewUtil.setSearchInput(iTitleNView, jSONObject4, c2269c.f6020z.obtainWebView());
                        }
                        if (zIsButtonsIsChanged) {
                            iTitleNView.clearButtons();
                            TitleNViewUtil.setButtons(iTitleNView, jSONObject4, c2269c.f6020z.obtainWebView());
                            TitleNViewUtil.setBackButton(iTitleNView, jSONObject4, c2269c.f6020z.getFrameType());
                        }
                        if (z || zIsButtonsIsChanged) {
                            TitleNViewUtil.setHomeButton(iTitleNView, jSONObject4, c2269c.f6020z.getFrameType());
                        }
                        if (z3) {
                            TitleNViewUtil.setRedDotColor(iTitleNView, jSONObject4);
                        }
                        if (z2) {
                            TitleNViewUtil.setTitleAlign(iTitleNView, jSONObject4);
                        }
                        if (zBackgroundImageIsChanged && strOptString5 != null) {
                            this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{c2269c.m6292r(), "nativeobj", "setStyle", JSONUtil.createJSONArray(str3 + titleNViewId2 + "','" + titleNViewId2 + "',{'backgroundImage':'" + strOptString5 + "'}]")});
                        }
                        if (iTitleNView != null && jSONObject4.has("backgroundRepeat")) {
                            iTitleNView.setBackgroundRepeat(jSONObject4.optString("backgroundRepeat"));
                        }
                        if (zSubTitleIconChanged) {
                            TitleNViewUtil.setSubTitleIcon(iTitleNView, jSONObject4);
                        }
                        if (zIsShadowChanged) {
                            TitleNViewUtil.setShadow(iTitleNView, jSONObject4);
                        }
                    }
                    if (c2269c.f6020z.obtainWebView().isUniWebView()) {
                        ((AdaUniWebView) c2269c.f6020z.obtainWebView()).titleNViewRefresh();
                        return;
                    }
                    return;
                }
                return;
            }
            z = zHas;
        } else {
            z = zHas;
            z2 = zTitleAlignIsChanged;
        }
        z3 = zRedDotChange;
        if (jSONObjectCreateJSONObject == null) {
        }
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
    /* JADX INFO: renamed from: a */
    private void m6252a(C2269c c2269c, JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        this.f5974j.f5949d.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{c2269c.m6292r().obtainApp(), "weex,io.dcloud.feature.weex.WeexFeature", "weexViewUpdate", new Object[]{c2269c.m6292r(), c2269c.f6020z.obtainMainView(), jSONObject, BaseInfo.getUniNViewId(c2269c.f6020z)}});
    }
}
