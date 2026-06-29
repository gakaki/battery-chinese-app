package io.dcloud.common.core.p031ui;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Paint;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.alibaba.fastjson.JSON;
import com.dcloud.android.widget.StatusBarView;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.ICore;
import io.dcloud.common.DHInterface.IDCloudWebviewClientListener;
import io.dcloud.common.DHInterface.IEventCallback;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.ITitleNView;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.DHInterface.IWebviewStateListener;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.p029ui.AdaUniWebView;
import io.dcloud.common.adapter.p029ui.AdaWebViewParent;
import io.dcloud.common.adapter.p029ui.AdaWebview;
import io.dcloud.common.adapter.p029ui.webview.WebViewFactory;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.AnimOptions;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.EventActionInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.ViewOptions;
import io.dcloud.common.adapter.util.ViewRect;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.SubNViewsUtil;
import io.dcloud.common.util.TestUtil;
import io.dcloud.common.util.TitleNViewUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.nineoldandroids.view.ViewHelper;
import io.dcloud.p036e.p038c.C2068g;
import io.dcloud.p093js.map.amap.util.AMapUtil;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import io.src.dcloud.adapter.DCloudBaseActivity;
import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Stack;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.l */
/* JADX INFO: loaded from: classes.dex */
public class C1983l extends AbsMgr implements IMgr.WindowEvent {

    /* JADX INFO: renamed from: a */
    HashMap<String, C1972a> f5103a;

    /* JADX INFO: renamed from: b */
    List<m> f5104b;

    /* JADX INFO: renamed from: c */
    String f5105c;

    /* JADX INFO: renamed from: d */
    Runnable f5106d;

    /* JADX INFO: renamed from: e */
    Runnable f5107e;

    /* JADX INFO: renamed from: f */
    boolean f5108f;

    /* JADX INFO: renamed from: g */
    WindowManager.LayoutParams f5109g;

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a implements IEventCallback {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5110a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IApp f5111b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ C1972a f5112c;

        a(C1973b c1973b, IApp iApp, C1972a c1972a) {
            this.f5110a = c1973b;
            this.f5111b = iApp;
            this.f5112c = c1972a;
        }

        @Override // io.dcloud.common.DHInterface.IEventCallback
        public Object onCallBack(String str, Object obj) {
            if (!PdrUtil.isEquals(str, AbsoluteConst.EVENTS_CLOSE)) {
                return null;
            }
            this.f5110a.removeFrameViewListener(this);
            C1983l.this.m5516a(this.f5111b, this.f5112c);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$b */
    /* JADX INFO: loaded from: classes2.dex */
    class b implements IWebviewStateListener {

        /* JADX INFO: renamed from: a */
        boolean f5114a = false;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IApp f5115b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ C1973b f5116c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ boolean f5117d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ boolean f5118e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ String f5119f;

        /* JADX INFO: renamed from: g */
        final /* synthetic */ AdaWebview f5120g;

        /* JADX INFO: renamed from: h */
        final /* synthetic */ C1972a f5121h;

        /* JADX INFO: renamed from: i */
        final /* synthetic */ int f5122i;

        /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$b$a */
        class a implements MessageHandler.IMessages {
            a() {
            }

            @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
            public void execute(Object obj) {
                if (((C1972a) b.this.f5115b.obtainWebAppRootView()).m5272a(5) == null) {
                    b.this.f5115b.checkOrLoadlaunchWebview();
                }
            }
        }

        b(IApp iApp, C1973b c1973b, boolean z, boolean z2, String str, AdaWebview adaWebview, C1972a c1972a, int i) {
            this.f5115b = iApp;
            this.f5116c = c1973b;
            this.f5117d = z;
            this.f5118e = z2;
            this.f5119f = str;
            this.f5120g = adaWebview;
            this.f5121h = c1972a;
            this.f5122i = i;
        }

        /* JADX WARN: Removed duplicated region for block: B:41:0x00ed  */
        @Override // io.dcloud.common.DHInterface.ICallBack
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public Object onCallBack(int i, Object obj) {
            int i2;
            int i3 = AbsoluteConst.EVENTS_TITLE_UPDATE.equals(C1983l.this.f5105c) ? 4 : AbsoluteConst.EVENTS_RENDERING.equals(C1983l.this.f5105c) ? 6 : 1;
            if (i == 3 && !this.f5114a) {
                Integer num = (Integer) obj;
                if (num.intValue() >= 50) {
                    this.f5114a = true;
                    Intent intent = new Intent();
                    intent.setAction(this.f5115b.getActivity().getPackageName() + ".streamdownload.downloadfinish." + this.f5115b.obtainAppId());
                    intent.putExtra("appid", this.f5115b.obtainAppId());
                    intent.putExtra("progress", num.intValue());
                    intent.putExtra("flag", AbsoluteConst.STREAMAPP_KEY_DIRECT_PAGE_PROGRESSED);
                    this.f5115b.getActivity().sendBroadcast(intent);
                }
            }
            if (i == 1) {
                if (this.f5116c.getFrameType() == 5) {
                    this.f5115b.checkOrLoadlaunchWebview();
                } else if (this.f5116c.getFrameType() == 4) {
                    MessageHandler.sendMessage(new a(), 3000L, null);
                }
            }
            if (i == i3 && this.f5117d) {
                if (this.f5118e || (PdrUtil.isNetPath(this.f5119f) && (i == 4 || i == 6))) {
                    boolean z = this.f5118e;
                    if (z) {
                        i2 = 1100;
                        C1983l c1983l = C1983l.this;
                        c1983l.f5108f = false;
                        c1983l.m5536a(this.f5120g, this.f5115b, z, this.f5121h, 1, this.f5116c, this.f5122i, i2);
                    } else {
                        if (i == 4) {
                            i2 = 1200;
                        } else if (i == 6) {
                            i2 = TestUtil.PointTime.AC_TYPE_1_3;
                        }
                        C1983l c1983l2 = C1983l.this;
                        c1983l2.f5108f = false;
                        c1983l2.m5536a(this.f5120g, this.f5115b, z, this.f5121h, 1, this.f5116c, this.f5122i, i2);
                    }
                } else {
                    this.f5115b.setConfigProperty("timeout", "-1");
                    C1972a c1972a = this.f5121h;
                    c1972a.m5277a(c1972a, this.f5116c, this.f5122i, true, 1100);
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$c */
    /* JADX INFO: loaded from: classes2.dex */
    class c implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ AdaFrameItem f5125a;

        c(AdaFrameItem adaFrameItem) {
            this.f5125a = adaFrameItem;
        }

        @Override // java.lang.Runnable
        public void run() {
            ((AdaFrameView) this.f5125a).changeWebParentViewRect();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$d */
    /* JADX INFO: loaded from: classes2.dex */
    class d implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5127a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ Object[] f5128b;

        d(C1973b c1973b, Object[] objArr) {
            this.f5127a = c1973b;
            this.f5128b = objArr;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            if (this.f5127a.f4959z) {
                return null;
            }
            this.f5127a.m5325c(((Boolean) this.f5128b[1]).booleanValue());
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$e */
    /* JADX INFO: loaded from: classes2.dex */
    class e implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5130a;

        e(C1973b c1973b) {
            this.f5130a = c1973b;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            this.f5130a.setVisible(true, false);
            this.f5130a.m5340q();
            this.f5130a.lastShowTime = System.currentTimeMillis();
            this.f5130a.f4949p.m5303l();
            C1973b c1973b = this.f5130a;
            if (!c1973b.isChildOfFrameView) {
                TestUtil.record("computeStackArray");
                C1973b c1973b2 = this.f5130a;
                c1973b2.f4949p.m5285b(c1973b2);
                C1973b c1973b3 = this.f5130a;
                c1973b3.onPushToStack(c1973b3.isAutoPop());
                TestUtil.print("computeStackArray", "计算满屏幕时间");
                if (this.f5130a.f4949p.m5292e().contains(this.f5130a)) {
                    this.f5130a.f4949p.m5304m();
                } else {
                    C1973b c1973b4 = this.f5130a;
                    c1973b4.f4949p.m5291e(c1973b4);
                }
            } else if (c1973b.getParentFrameItem() != null) {
                C1973b c1973b5 = this.f5130a;
                c1973b5.f4949p.m5298h(c1973b5);
            }
            C1973b c1973b6 = this.f5130a;
            if (!c1973b6.isChildOfFrameView) {
                int i2 = c1973b6.obtainApp().getInt(0);
                int i3 = this.f5130a.obtainApp().getInt(1);
                if ((i2 == this.f5130a.obtainFrameOptions().width && this.f5130a.obtainFrameOptions().height + 1 >= i3) || (this.f5130a.obtainFrameOptions().width == -1 && this.f5130a.obtainFrameOptions().height == -1)) {
                    C1980i.m5426a(this.f5130a, 0);
                }
                if (PdrUtil.isEquals(this.f5130a.getAnimOptions().mAnimType, "none")) {
                    this.f5130a.makeViewOptions_animate();
                    this.f5130a.m5337n();
                } else {
                    this.f5130a.m5343t();
                    this.f5130a.startAnimator(0);
                }
            } else if (PdrUtil.isEquals(c1973b6.getAnimOptions().mAnimType, AnimOptions.ANIM_FADE_IN)) {
                this.f5130a.m5343t();
                this.f5130a.startAnimator(0);
            } else {
                this.f5130a.makeViewOptions_animate();
                this.f5130a.m5337n();
            }
            C1973b c1973b7 = this.f5130a;
            c1973b7.f4949p.m5300i(c1973b7);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$f */
    /* JADX INFO: loaded from: classes2.dex */
    class f implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5132a;

        f(C1973b c1973b) {
            this.f5132a = c1973b;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            C1973b c1973b = this.f5132a;
            int iM5287c = c1973b.f4949p.m5287c(c1973b);
            this.f5132a.m5340q();
            boolean z = false;
            boolean z2 = this.f5132a.obtainMainView().getVisibility() == AdaFrameItem.VISIBLE;
            C1973b c1973b2 = this.f5132a;
            if (c1973b2.inStack && z2 && !c1973b2.isChildOfFrameView) {
                c1973b2.f4949p.m5285b(c1973b2);
                if (this.f5132a.m5329f()) {
                    C1983l.this.processEvent(IMgr.MgrType.WindowMgr, 28, this.f5132a.f4940g);
                    this.f5132a.f4940g = null;
                }
                int i2 = this.f5132a.obtainApp().getInt(0);
                int i3 = this.f5132a.obtainApp().getInt(1);
                if ((i2 == this.f5132a.obtainFrameOptions().width && this.f5132a.obtainFrameOptions().height + 1 >= i3) || (this.f5132a.obtainFrameOptions().width == -1 && this.f5132a.obtainFrameOptions().height == -1)) {
                    z = true;
                }
                if ((!PdrUtil.isEquals(this.f5132a.getAnimOptions().mAnimType_close, "none") || (BaseInfo.isDefaultAim && z)) && iM5287c >= 0) {
                    this.f5132a.m5343t();
                    if (z && !PdrUtil.isEquals(this.f5132a.getAnimOptions().mAnimType_close, "none")) {
                        C1980i.m5426a(this.f5132a, 1);
                    }
                    this.f5132a.startAnimator(1);
                } else {
                    this.f5132a.makeViewOptions_animate();
                    this.f5132a.m5336m();
                    this.f5132a.m5335l();
                }
            } else {
                c1973b2.makeViewOptions_animate();
                this.f5132a.m5336m();
                this.f5132a.m5335l();
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$g */
    /* JADX INFO: loaded from: classes2.dex */
    class g implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5134a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ int f5135b;

        g(C1973b c1973b, int i) {
            this.f5134a = c1973b;
            this.f5135b = i;
        }

        /* JADX WARN: Removed duplicated region for block: B:20:0x0088  */
        @Override // io.dcloud.common.DHInterface.ICallBack
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public Object onCallBack(int i, Object obj) {
            Object objValueOf;
            C1973b c1973b = this.f5134a;
            int iM5287c = c1973b.f4949p.m5287c(c1973b);
            this.f5134a.m5340q();
            C1973b c1973b2 = this.f5134a;
            if (!c1973b2.f4949p.m5290d(c1973b2)) {
                C1973b c1973b3 = this.f5134a;
                if (c1973b3.f4949p.f4886q) {
                    IApp iAppObtainApp = c1973b3.obtainApp();
                    this.f5134a.m5342s();
                    if (this.f5135b == 2) {
                        C1973b c1973b4 = this.f5134a;
                        if (c1973b4.inStack) {
                            c1973b4.getAnimOptions().mAnimType_close = AnimOptions.ANIM_ZOOM_FADE_IN;
                            this.f5134a.m5343t();
                            this.f5134a.startAnimator(1);
                        } else {
                            c1973b4.m5333j();
                        }
                        if (this.f5134a.getFrameType() == 3) {
                            C1983l.this.processEvent(IMgr.MgrType.WindowMgr, 42, this.f5134a);
                        }
                    } else {
                        this.f5134a.m5333j();
                    }
                    C1983l c1983l = C1983l.this;
                    IMgr.MgrType mgrType = IMgr.MgrType.AppMgr;
                    boolean z = Boolean.parseBoolean(String.valueOf(c1983l.processEvent(mgrType, 13, iAppObtainApp)));
                    if (z) {
                        C1983l.this.processEvent(mgrType, 10, iAppObtainApp);
                        objValueOf = Boolean.valueOf(z);
                    }
                } else {
                    C1973b c1973b5 = this.f5134a;
                    boolean z2 = c1973b5.isChildOfFrameView;
                    boolean z3 = c1973b5.obtainMainView().getVisibility() == 0;
                    boolean z4 = (this.f5134a.obtainApp().getInt(0) == this.f5134a.obtainFrameOptions().width && this.f5134a.obtainFrameOptions().height + 1 >= this.f5134a.obtainApp().getInt(1)) || (this.f5134a.obtainFrameOptions().width == -1 && this.f5134a.obtainFrameOptions().height == -1);
                    if (iM5287c >= 0 && z4 && !PdrUtil.isEquals(this.f5134a.getAnimOptions().mAnimType_close, "none")) {
                        C1980i.m5426a(this.f5134a, 1);
                    }
                    this.f5134a.m5342s();
                    if (this.f5135b != 2 || iM5287c < 0) {
                        this.f5134a.m5333j();
                    } else {
                        C1973b c1973b6 = this.f5134a;
                        if (c1973b6.inStack && z3 && !PdrUtil.isEquals(c1973b6.getAnimOptions().mAnimType_close, "none")) {
                            this.f5134a.m5343t();
                            this.f5134a.startAnimator(1);
                        } else {
                            this.f5134a.m5333j();
                        }
                        if (this.f5134a.getFrameType() == 3) {
                            C1983l.this.processEvent(IMgr.MgrType.WindowMgr, 42, this.f5134a);
                        }
                    }
                }
                objValueOf = AbsoluteConst.TRUE;
            }
            C1973b c1973b7 = this.f5134a;
            c1973b7.f4947n = false;
            c1973b7.f4946m = false;
            c1973b7.inStack = false;
            return objValueOf;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$h */
    /* JADX INFO: loaded from: classes2.dex */
    class h implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5137a;

        h(C1973b c1973b) {
            this.f5137a = c1973b;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            C1973b c1973b = this.f5137a;
            c1973b.f4949p.m5291e(c1973b);
            this.f5137a.setVisible(true, false);
            this.f5137a.f4949p.m5301j();
            return Boolean.FALSE;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$i */
    /* JADX INFO: loaded from: classes2.dex */
    class i implements IWebviewStateListener {

        /* JADX INFO: renamed from: a */
        boolean f5139a = false;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5140b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ boolean f5141c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ IApp f5142d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ C1972a f5143e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ String f5144f;

        /* JADX INFO: renamed from: g */
        final /* synthetic */ IWebview f5145g;

        /* JADX INFO: renamed from: h */
        final /* synthetic */ int f5146h;

        /* JADX INFO: renamed from: i */
        final /* synthetic */ C1973b f5147i;

        /* JADX INFO: renamed from: j */
        final /* synthetic */ int f5148j;

        /* JADX INFO: renamed from: k */
        final /* synthetic */ long f5149k;

        i(String str, boolean z, IApp iApp, C1972a c1972a, String str2, IWebview iWebview, int i, C1973b c1973b, int i2, long j) {
            this.f5140b = str;
            this.f5141c = z;
            this.f5142d = iApp;
            this.f5143e = c1972a;
            this.f5144f = str2;
            this.f5145g = iWebview;
            this.f5146h = i;
            this.f5147i = c1973b;
            this.f5148j = i2;
            this.f5149k = j;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            IActivityHandler iActivityHandler;
            int i2 = AbsoluteConst.EVENTS_TITLE_UPDATE.equals(C1983l.this.f5105c) ? 4 : AbsoluteConst.EVENTS_RENDERING.equals(C1983l.this.f5105c) ? 6 : 1;
            Logger.m5244d(Logger.MAIN_TAG, "autoCloseSplash4LaunchWebview  IWebviewStateListener pType= " + i + ";pArgs=" + obj);
            if (i != i2) {
                if (i != 3 || (iActivityHandler = DCloudAdapterUtil.getIActivityHandler(this.f5142d.getActivity())) == null) {
                    return null;
                }
                iActivityHandler.updateParam("progress", obj);
                return null;
            }
            if (this.f5140b.equals("id:*") && this.f5141c) {
                C1983l.this.m5516a(this.f5142d, this.f5143e);
            } else if (this.f5140b.equals("default") && this.f5141c) {
                if (PdrUtil.isNetPath(this.f5144f) && (i == 4 || i == 6)) {
                    int i3 = i == 4 ? 1200 : i == 6 ? TestUtil.PointTime.AC_TYPE_1_3 : 1100;
                    C1983l c1983l = C1983l.this;
                    c1983l.f5108f = false;
                    c1983l.m5536a(this.f5145g, this.f5142d, false, this.f5143e, this.f5146h, this.f5147i, this.f5148j, i3);
                } else {
                    this.f5142d.setConfigProperty("timeout", "-1");
                    C1972a c1972a = this.f5143e;
                    c1972a.m5277a(c1972a, this.f5147i, this.f5148j, true, 1100);
                }
            }
            BaseInfo.setLoadingLaunchePage(false, "f_need_auto_close_splash");
            long jCurrentTimeMillis = System.currentTimeMillis() - this.f5149k;
            this.f5142d.setConfigProperty(IApp.ConfigProperty.CONFIG_LOADED_TIME, String.valueOf(jCurrentTimeMillis));
            this.f5145g.evalJS(AbsoluteConst.PROTOCOL_JAVASCRIPT + StringUtil.format(AbsoluteConst.JS_RUNTIME_BASE, StringUtil.format(AbsoluteConst.JS_RUNTIME_LOADEDTIME, String.valueOf(jCurrentTimeMillis))));
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$j */
    /* JADX INFO: loaded from: classes2.dex */
    class j implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1972a f5151a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ C1973b f5152b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ int f5153c;

        j(C1972a c1972a, C1973b c1973b, int i) {
            this.f5151a = c1972a;
            this.f5152b = c1973b;
            this.f5153c = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            C1972a c1972a = this.f5151a;
            if (c1972a != null) {
                c1972a.m5277a(c1972a, this.f5152b, this.f5153c, true, 1000);
            }
            C1983l.this.f5106d = null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$k */
    /* JADX INFO: loaded from: classes2.dex */
    class k implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f5155a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ C1972a f5156b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IApp f5157c;

        k(C1973b c1973b, C1972a c1972a, IApp iApp) {
            this.f5155a = c1973b;
            this.f5156b = c1972a;
            this.f5157c = iApp;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (!this.f5155a.obtainWebView().isLoaded() || this.f5155a.obtainWebView().obtainUrl().endsWith("__uniappservice.html") || this.f5155a.obtainWebView().checkWhite("auto")) {
                    C1983l.this.m5516a(this.f5157c, this.f5156b);
                } else {
                    C1972a c1972a = this.f5156b;
                    c1972a.m5277a(c1972a, this.f5155a, 0, true, 1);
                }
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$l */
    /* JADX INFO: loaded from: classes2.dex */
    class l implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1972a f5159a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ boolean f5160b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ C1973b f5161c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ IWebview f5162d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ IApp f5163e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ int f5164f;

        /* JADX INFO: renamed from: g */
        final /* synthetic */ int f5165g;

        /* JADX INFO: renamed from: h */
        final /* synthetic */ int f5166h;

        l(C1972a c1972a, boolean z, C1973b c1973b, IWebview iWebview, IApp iApp, int i, int i2, int i3) {
            this.f5159a = c1972a;
            this.f5160b = z;
            this.f5161c = c1973b;
            this.f5162d = iWebview;
            this.f5163e = iApp;
            this.f5164f = i;
            this.f5165g = i2;
            this.f5166h = i3;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                C1972a c1972a = this.f5159a;
                if (c1972a == null || c1972a.f4886q || C1983l.this.f5108f) {
                    return;
                }
                if ((this.f5160b || this.f5161c.obtainFrameOptions().titleNView == null) && this.f5162d.checkWhite("auto")) {
                    C1983l.this.m5536a(this.f5162d, this.f5163e, this.f5160b, this.f5159a, this.f5166h, this.f5161c, this.f5164f, this.f5165g);
                    return;
                }
                System.currentTimeMillis();
                long j = BaseInfo.startTime;
                this.f5163e.setConfigProperty("timeout", "-1");
                C1972a c1972a2 = this.f5159a;
                c1972a2.m5277a(c1972a2, this.f5161c, this.f5164f, true, this.f5165g);
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.l$m */
    /* JADX INFO: loaded from: classes2.dex */
    public interface m {
        void onAnimationEnd();
    }

    public C1983l(ICore iCore) {
        super(iCore, "windowmgr", IMgr.MgrType.WindowMgr);
        this.f5103a = new HashMap<>(0);
        this.f5104b = Collections.synchronizedList(new ArrayList());
        this.f5105c = null;
        this.f5106d = null;
        this.f5108f = false;
        this.f5109g = null;
    }

    /* JADX INFO: renamed from: a */
    private boolean m5524a(int i2, int i3, int i4, int i5, int i6, int i7) {
        return i2 == 0 && i3 == 0 && i4 == i6 && i5 == i7;
    }

    /* JADX INFO: renamed from: b */
    private void m5530b(int i2, Object obj) {
        JSONObject jSONObjectCreateJSONObject;
        if (obj instanceof Object[]) {
            Object[] objArr = (Object[]) obj;
            IApp iApp = (IApp) objArr[0];
            boolean zBooleanValue = objArr.length >= 3 ? ((Boolean) objArr[2]).booleanValue() : false;
            String strObtainAppId = iApp.obtainAppId();
            C1972a c1972a = this.f5103a.get(strObtainAppId);
            C1973b c1973b = c1972a.f4873d;
            boolean z = c1973b == null;
            if (c1973b == null) {
                String stringExtra = iApp.obtainWebAppIntent().getStringExtra(IntentConst.FROM_STREAM_OPEN_STYLE);
                try {
                    if (TextUtils.isEmpty(stringExtra)) {
                        jSONObjectCreateJSONObject = JSONUtil.createJSONObject("{}");
                    } else {
                        jSONObjectCreateJSONObject = new JSONObject(stringExtra);
                        try {
                            iApp.obtainWebAppIntent().removeExtra(IntentConst.FROM_STREAM_OPEN_STYLE);
                        } catch (JSONException e2) {
                            e = e2;
                            e.printStackTrace();
                        }
                    }
                } catch (JSONException e3) {
                    e = e3;
                    jSONObjectCreateJSONObject = null;
                }
                c1973b = (C1973b) processEvent(IMgr.MgrType.WindowMgr, 3, new Object[]{3, iApp, new Object[]{objArr[1], jSONObjectCreateJSONObject}, c1972a});
                c1972a.f4873d = c1973b;
            }
            IWebview iWebviewObtainWebView = c1973b.obtainWebView();
            if (zBooleanValue) {
                iWebviewObtainWebView.obtainWindowView().setLayerType(0, null);
            } else {
                iWebviewObtainWebView.obtainWindowView().setLayerType(1, null);
            }
            Logger.m5244d(Logger.MAIN_TAG, "load " + strObtainAppId + " launchPage =" + objArr[1]);
            iWebviewObtainWebView.loadUrl(String.valueOf(objArr[1]));
            if (z) {
                c1972a.m5291e(c1973b);
            }
        }
    }

    /* JADX INFO: renamed from: c */
    protected synchronized void m5542c() {
        if (this.f5104b == null) {
            return;
        }
        try {
            ArrayList arrayList = new ArrayList();
            for (m mVar : this.f5104b) {
                mVar.onAnimationEnd();
                arrayList.add(mVar);
            }
            if (arrayList.size() > 0) {
                this.f5104b.removeAll(arrayList);
            }
            arrayList.clear();
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: d */
    public void m5544d(C1973b c1973b) {
        IApp iAppObtainApp = c1973b.obtainApp();
        iAppObtainApp.setMaskLayer(true);
        iAppObtainApp.obtainWebAppRootView().obtainMainView().invalidate();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:101:0x0258  */
    /* JADX WARN: Removed duplicated region for block: B:105:0x025e A[Catch: all -> 0x0034, TryCatch #2 {all -> 0x0034, blocks: (B:5:0x002a, B:304:0x071d, B:306:0x0721, B:308:0x072c, B:310:0x0732, B:312:0x073a, B:314:0x0740, B:315:0x0749, B:317:0x0750, B:319:0x0756, B:320:0x0761, B:322:0x0765, B:324:0x0774, B:326:0x077a, B:327:0x0783, B:329:0x0789, B:331:0x078f, B:332:0x079a, B:334:0x079e, B:336:0x07b0, B:338:0x07ba, B:337:0x07b5, B:339:0x0808, B:341:0x0816, B:342:0x081c, B:344:0x082a, B:345:0x0830, B:347:0x0847, B:348:0x0855, B:349:0x0889, B:350:0x089e, B:150:0x037a, B:152:0x037e, B:157:0x039e, B:153:0x038a, B:155:0x038e, B:168:0x03d2, B:170:0x03e7, B:171:0x03ec, B:172:0x03f4, B:174:0x03fe, B:176:0x0407, B:178:0x0412, B:181:0x041c, B:183:0x0420, B:184:0x0424, B:186:0x042e, B:187:0x0461, B:188:0x0469, B:190:0x046e, B:191:0x047c, B:193:0x0481, B:195:0x048b, B:198:0x0495, B:200:0x0499, B:201:0x049d, B:203:0x04a9, B:205:0x04af, B:207:0x04b3, B:210:0x04be, B:212:0x04c8, B:214:0x04ce, B:215:0x04d6, B:216:0x0517, B:219:0x051f, B:221:0x0525, B:223:0x0532, B:225:0x053e, B:227:0x0544, B:229:0x054a, B:231:0x054e, B:233:0x0558, B:235:0x0560, B:237:0x0568, B:238:0x0571, B:239:0x057c, B:240:0x0584, B:241:0x0587, B:243:0x058c, B:244:0x0594, B:245:0x05a9, B:247:0x05ad, B:252:0x05b6, B:253:0x05de, B:255:0x05e2, B:260:0x05eb, B:262:0x0615, B:264:0x0624, B:266:0x062e, B:267:0x0654, B:276:0x0690, B:278:0x0698, B:294:0x06f7, B:298:0x0701, B:302:0x070d, B:303:0x0716, B:279:0x06a2, B:281:0x06a6, B:282:0x06b2, B:284:0x06b6, B:288:0x06c7, B:291:0x06e5, B:138:0x02f0, B:139:0x02f6, B:141:0x030b, B:143:0x0313, B:145:0x0319, B:147:0x0353, B:148:0x035a, B:149:0x035f, B:22:0x0061, B:23:0x006e, B:24:0x0078, B:25:0x0082, B:26:0x008c, B:28:0x009a, B:30:0x00a4, B:31:0x00ae, B:33:0x00b3, B:35:0x00bf, B:37:0x00da, B:38:0x00e0, B:39:0x00e8, B:47:0x0123, B:50:0x014a, B:52:0x014e, B:54:0x0159, B:55:0x0163, B:56:0x016c, B:58:0x0174, B:60:0x0185, B:61:0x018c, B:68:0x019c, B:71:0x01a4, B:72:0x01b3, B:74:0x01bb, B:76:0x01cc, B:77:0x01d4, B:79:0x01d8, B:80:0x01e8, B:82:0x01f3, B:84:0x01f9, B:85:0x0211, B:87:0x022f, B:89:0x0237, B:91:0x023d, B:93:0x0242, B:95:0x0246, B:97:0x024c, B:103:0x025a, B:105:0x025e, B:107:0x0265, B:110:0x026b, B:114:0x0277, B:115:0x027b, B:117:0x027f, B:122:0x0289, B:126:0x0291, B:128:0x0296, B:98:0x024f, B:100:0x0253, B:129:0x02a7, B:131:0x02b1, B:136:0x02c2, B:137:0x02c8, B:134:0x02b7, B:268:0x065b, B:270:0x065f, B:275:0x0667), top: B:453:0x0028, inners: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:108:0x0268  */
    /* JADX WARN: Removed duplicated region for block: B:268:0x065b A[Catch: all -> 0x0034, TryCatch #2 {all -> 0x0034, blocks: (B:5:0x002a, B:304:0x071d, B:306:0x0721, B:308:0x072c, B:310:0x0732, B:312:0x073a, B:314:0x0740, B:315:0x0749, B:317:0x0750, B:319:0x0756, B:320:0x0761, B:322:0x0765, B:324:0x0774, B:326:0x077a, B:327:0x0783, B:329:0x0789, B:331:0x078f, B:332:0x079a, B:334:0x079e, B:336:0x07b0, B:338:0x07ba, B:337:0x07b5, B:339:0x0808, B:341:0x0816, B:342:0x081c, B:344:0x082a, B:345:0x0830, B:347:0x0847, B:348:0x0855, B:349:0x0889, B:350:0x089e, B:150:0x037a, B:152:0x037e, B:157:0x039e, B:153:0x038a, B:155:0x038e, B:168:0x03d2, B:170:0x03e7, B:171:0x03ec, B:172:0x03f4, B:174:0x03fe, B:176:0x0407, B:178:0x0412, B:181:0x041c, B:183:0x0420, B:184:0x0424, B:186:0x042e, B:187:0x0461, B:188:0x0469, B:190:0x046e, B:191:0x047c, B:193:0x0481, B:195:0x048b, B:198:0x0495, B:200:0x0499, B:201:0x049d, B:203:0x04a9, B:205:0x04af, B:207:0x04b3, B:210:0x04be, B:212:0x04c8, B:214:0x04ce, B:215:0x04d6, B:216:0x0517, B:219:0x051f, B:221:0x0525, B:223:0x0532, B:225:0x053e, B:227:0x0544, B:229:0x054a, B:231:0x054e, B:233:0x0558, B:235:0x0560, B:237:0x0568, B:238:0x0571, B:239:0x057c, B:240:0x0584, B:241:0x0587, B:243:0x058c, B:244:0x0594, B:245:0x05a9, B:247:0x05ad, B:252:0x05b6, B:253:0x05de, B:255:0x05e2, B:260:0x05eb, B:262:0x0615, B:264:0x0624, B:266:0x062e, B:267:0x0654, B:276:0x0690, B:278:0x0698, B:294:0x06f7, B:298:0x0701, B:302:0x070d, B:303:0x0716, B:279:0x06a2, B:281:0x06a6, B:282:0x06b2, B:284:0x06b6, B:288:0x06c7, B:291:0x06e5, B:138:0x02f0, B:139:0x02f6, B:141:0x030b, B:143:0x0313, B:145:0x0319, B:147:0x0353, B:148:0x035a, B:149:0x035f, B:22:0x0061, B:23:0x006e, B:24:0x0078, B:25:0x0082, B:26:0x008c, B:28:0x009a, B:30:0x00a4, B:31:0x00ae, B:33:0x00b3, B:35:0x00bf, B:37:0x00da, B:38:0x00e0, B:39:0x00e8, B:47:0x0123, B:50:0x014a, B:52:0x014e, B:54:0x0159, B:55:0x0163, B:56:0x016c, B:58:0x0174, B:60:0x0185, B:61:0x018c, B:68:0x019c, B:71:0x01a4, B:72:0x01b3, B:74:0x01bb, B:76:0x01cc, B:77:0x01d4, B:79:0x01d8, B:80:0x01e8, B:82:0x01f3, B:84:0x01f9, B:85:0x0211, B:87:0x022f, B:89:0x0237, B:91:0x023d, B:93:0x0242, B:95:0x0246, B:97:0x024c, B:103:0x025a, B:105:0x025e, B:107:0x0265, B:110:0x026b, B:114:0x0277, B:115:0x027b, B:117:0x027f, B:122:0x0289, B:126:0x0291, B:128:0x0296, B:98:0x024f, B:100:0x0253, B:129:0x02a7, B:131:0x02b1, B:136:0x02c2, B:137:0x02c8, B:134:0x02b7, B:268:0x065b, B:270:0x065f, B:275:0x0667), top: B:453:0x0028, inners: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:92:0x0241  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x0246 A[Catch: all -> 0x0034, TryCatch #2 {all -> 0x0034, blocks: (B:5:0x002a, B:304:0x071d, B:306:0x0721, B:308:0x072c, B:310:0x0732, B:312:0x073a, B:314:0x0740, B:315:0x0749, B:317:0x0750, B:319:0x0756, B:320:0x0761, B:322:0x0765, B:324:0x0774, B:326:0x077a, B:327:0x0783, B:329:0x0789, B:331:0x078f, B:332:0x079a, B:334:0x079e, B:336:0x07b0, B:338:0x07ba, B:337:0x07b5, B:339:0x0808, B:341:0x0816, B:342:0x081c, B:344:0x082a, B:345:0x0830, B:347:0x0847, B:348:0x0855, B:349:0x0889, B:350:0x089e, B:150:0x037a, B:152:0x037e, B:157:0x039e, B:153:0x038a, B:155:0x038e, B:168:0x03d2, B:170:0x03e7, B:171:0x03ec, B:172:0x03f4, B:174:0x03fe, B:176:0x0407, B:178:0x0412, B:181:0x041c, B:183:0x0420, B:184:0x0424, B:186:0x042e, B:187:0x0461, B:188:0x0469, B:190:0x046e, B:191:0x047c, B:193:0x0481, B:195:0x048b, B:198:0x0495, B:200:0x0499, B:201:0x049d, B:203:0x04a9, B:205:0x04af, B:207:0x04b3, B:210:0x04be, B:212:0x04c8, B:214:0x04ce, B:215:0x04d6, B:216:0x0517, B:219:0x051f, B:221:0x0525, B:223:0x0532, B:225:0x053e, B:227:0x0544, B:229:0x054a, B:231:0x054e, B:233:0x0558, B:235:0x0560, B:237:0x0568, B:238:0x0571, B:239:0x057c, B:240:0x0584, B:241:0x0587, B:243:0x058c, B:244:0x0594, B:245:0x05a9, B:247:0x05ad, B:252:0x05b6, B:253:0x05de, B:255:0x05e2, B:260:0x05eb, B:262:0x0615, B:264:0x0624, B:266:0x062e, B:267:0x0654, B:276:0x0690, B:278:0x0698, B:294:0x06f7, B:298:0x0701, B:302:0x070d, B:303:0x0716, B:279:0x06a2, B:281:0x06a6, B:282:0x06b2, B:284:0x06b6, B:288:0x06c7, B:291:0x06e5, B:138:0x02f0, B:139:0x02f6, B:141:0x030b, B:143:0x0313, B:145:0x0319, B:147:0x0353, B:148:0x035a, B:149:0x035f, B:22:0x0061, B:23:0x006e, B:24:0x0078, B:25:0x0082, B:26:0x008c, B:28:0x009a, B:30:0x00a4, B:31:0x00ae, B:33:0x00b3, B:35:0x00bf, B:37:0x00da, B:38:0x00e0, B:39:0x00e8, B:47:0x0123, B:50:0x014a, B:52:0x014e, B:54:0x0159, B:55:0x0163, B:56:0x016c, B:58:0x0174, B:60:0x0185, B:61:0x018c, B:68:0x019c, B:71:0x01a4, B:72:0x01b3, B:74:0x01bb, B:76:0x01cc, B:77:0x01d4, B:79:0x01d8, B:80:0x01e8, B:82:0x01f3, B:84:0x01f9, B:85:0x0211, B:87:0x022f, B:89:0x0237, B:91:0x023d, B:93:0x0242, B:95:0x0246, B:97:0x024c, B:103:0x025a, B:105:0x025e, B:107:0x0265, B:110:0x026b, B:114:0x0277, B:115:0x027b, B:117:0x027f, B:122:0x0289, B:126:0x0291, B:128:0x0296, B:98:0x024f, B:100:0x0253, B:129:0x02a7, B:131:0x02b1, B:136:0x02c2, B:137:0x02c8, B:134:0x02b7, B:268:0x065b, B:270:0x065f, B:275:0x0667), top: B:453:0x0028, inners: #0 }] */
    @Override // io.dcloud.common.DHInterface.IMgr
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object processEvent(IMgr.MgrType mgrType, int i2, Object obj) {
        Throwable th;
        String str;
        Object obj2;
        IDCloudWebviewClientListener iDCloudWebviewClientListener;
        C1972a c1972a;
        C1973b c1973bM5299i;
        C1972a c1972a2;
        String strObtainAppId;
        Activity activity;
        C1972a c1972a3;
        JSONObject jSONObject;
        Bundle bundle;
        String string;
        C1972a c1972a4;
        C1973b c1973bM5299i2;
        Object objProcessEvent;
        Object objM5273a;
        String str2 = "event";
        try {
            try {
                if (checkMgrId(mgrType)) {
                    try {
                        if (i2 == -1) {
                            obj2 = null;
                            TestUtil.debug(m5527b().obtainMainViewGroup());
                        } else if (i2 != 52) {
                            str = Logger.VIEW_VISIBLE_TAG;
                            switch (i2) {
                                case 1:
                                    Object[] objArr = (Object[]) obj;
                                    Object obj3 = objArr[0];
                                    if (obj3 instanceof C1973b) {
                                        C1973b c1973b = (C1973b) obj3;
                                        if (objArr.length < 3 || ((Boolean) objArr[2]).booleanValue()) {
                                            c1973b.lastShowTime = System.currentTimeMillis();
                                        }
                                        c1973b.m5318a(C1973b.f4934c);
                                        Logger.m5244d(Logger.ANIMATION_TAG, "showWindow" + c1973b);
                                        c1973b.f4949p.m5273a(c1973b.obtainWebView().obtainWindowView(), new d(c1973b, objArr));
                                    }
                                    obj2 = null;
                                    break;
                                case 2:
                                    C1973b c1973b2 = obj instanceof C1973b ? (C1973b) obj : null;
                                    if (c1973b2 == null) {
                                        return null;
                                    }
                                    c1973b2.m5318a(C1973b.f4936e);
                                    Logger.m5244d(Logger.ANIMATION_TAG, "closeWindow" + c1973b2);
                                    objM5273a = c1973b2.f4949p.m5273a(c1973b2.obtainWebView().obtainWindowView(), new g(c1973b2, i2));
                                    break;
                                    break;
                                case 3:
                                    Object[] objArr2 = (Object[]) obj;
                                    int i3 = Integer.parseInt(String.valueOf(objArr2[0]));
                                    IApp iApp = (IApp) objArr2[1];
                                    Object[] objArr3 = (Object[]) objArr2[2];
                                    if (objArr2.length <= 4 || PdrUtil.isEmpty(objArr2[4])) {
                                        iDCloudWebviewClientListener = null;
                                        if (objArr2.length < 4) {
                                            Object obj4 = objArr2[3];
                                            if (obj4 instanceof C1972a) {
                                                c1972a = (C1972a) obj4;
                                                c1973bM5299i = null;
                                                if (objArr2.length < 5) {
                                                    Object obj5 = objArr2[4];
                                                    IEventCallback iEventCallback = obj5 instanceof IEventCallback ? (IEventCallback) obj5 : null;
                                                    if (c1972a == null) {
                                                        c1972a = (C1972a) iApp.obtainWebAppRootView();
                                                    }
                                                    if (c1973bM5299i == null) {
                                                        c1973bM5299i = c1972a == null ? null : c1972a.m5299i();
                                                    }
                                                    if (objArr2.length == 6) {
                                                        Object obj6 = objArr2[5];
                                                    }
                                                    if (i3 != 1) {
                                                        try {
                                                            objM5273a = m5531a(i3, iApp, c1972a, c1973bM5299i, iEventCallback, objArr3, iDCloudWebviewClientListener);
                                                        } catch (Exception e2) {
                                                            e2.printStackTrace();
                                                            Logger.m5247e("winmgr", "Exception msg=" + e2);
                                                        }
                                                    }
                                                    obj2 = null;
                                                    break;
                                                }
                                            } else {
                                                if (obj4 instanceof C1973b) {
                                                    c1973bM5299i = (C1973b) obj4;
                                                    c1972a = null;
                                                    if (objArr2.length < 5) {
                                                    }
                                                }
                                                c1972a = null;
                                                c1973bM5299i = null;
                                                if (objArr2.length < 5) {
                                                }
                                            }
                                        } else {
                                            c1972a = null;
                                            c1973bM5299i = null;
                                            if (objArr2.length < 5) {
                                            }
                                        }
                                    } else {
                                        Object obj7 = objArr2[4];
                                        if (obj7 instanceof IDCloudWebviewClientListener) {
                                            iDCloudWebviewClientListener = (IDCloudWebviewClientListener) obj7;
                                        }
                                        if (objArr2.length < 4) {
                                        }
                                    }
                                    break;
                                case 4:
                                    Object[] objArr4 = (Object[]) obj;
                                    objM5273a = Boolean.valueOf(m5539a((IApp) objArr4[0], String.valueOf(objArr4[1])));
                                    break;
                                case 5:
                                case 10:
                                    m5514a(i2, obj);
                                    obj2 = null;
                                    break;
                                case 6:
                                    objM5273a = obj instanceof String ? this.f5103a.get((String) obj).m5289d() : m5527b().m5289d();
                                    break;
                                case 7:
                                    Object[] objArr5 = (Object[]) obj;
                                    C1973b c1973b3 = (C1973b) objArr5[0];
                                    boolean zBooleanValue = ((Boolean) objArr5[1]).booleanValue();
                                    boolean zBooleanValue2 = ((Boolean) objArr5[2]).booleanValue();
                                    boolean zBooleanValue3 = ((Boolean) objArr5[3]).booleanValue();
                                    StringBuilder sb = new StringBuilder("setStyle ");
                                    sb.append(c1973b3);
                                    sb.append(zBooleanValue ? "发生位置区域变化" : zBooleanValue2 ? "zindex发生了变化" : zBooleanValue3 ? "设置透明度变化" : "");
                                    Logger.m5244d(Logger.ANIMATION_TAG, sb.toString());
                                    c1973b3.f4942i = zBooleanValue3;
                                    c1973b3.m5340q();
                                    c1973b3.f4945l = !c1973b3.f4949p.m5292e().contains(c1973b3);
                                    if (!c1973b3.inStack || !zBooleanValue) {
                                        boolean z = zBooleanValue2 || zBooleanValue3 || zBooleanValue;
                                        c1973b3.f4937A = z;
                                        if (!c1973b3.isChildOfFrameView && z) {
                                            c1973b3.f4949p.m5285b(c1973b3);
                                            processEvent(IMgr.MgrType.WindowMgr, 28, c1973b3.f4940g);
                                            c1973b3.f4940g = null;
                                        }
                                        c1973b3.makeViewOptions_animate();
                                        c1973b3.m5339p();
                                        if (zBooleanValue) {
                                            c1973b3.obtainMainView().dispatchConfigurationChanged(AndroidResources.mResources.getConfiguration());
                                            if (Build.VERSION.SDK_INT < 20) {
                                                c1973b3.obtainMainView().requestLayout();
                                            }
                                        }
                                    } else if (c1973b3.isChildOfFrameView) {
                                        c1973b3.makeViewOptions_animate();
                                        c1973b3.m5339p();
                                        if (zBooleanValue) {
                                            c1973b3.obtainMainView().dispatchConfigurationChanged(AndroidResources.mResources.getConfiguration());
                                            if (Build.VERSION.SDK_INT < 20) {
                                                c1973b3.obtainMainView().requestLayout();
                                            }
                                            c1973b3.f4949p.resize();
                                        }
                                    } else {
                                        c1973b3.f4949p.m5285b(c1973b3);
                                        if (c1973b3.m5329f()) {
                                            processEvent(IMgr.MgrType.WindowMgr, 28, c1973b3.f4940g);
                                            c1973b3.f4940g = null;
                                        }
                                        c1973b3.m5343t();
                                        c1973b3.startAnimator(0);
                                    }
                                    obj2 = null;
                                    break;
                                case 8:
                                    C1973b c1973b4 = (C1973b) obj;
                                    if (c1973b4 != null && !c1973b4.f4949p.m5292e().contains(c1973b4)) {
                                        Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "setParent " + c1973b4);
                                        c1973b4.m5332i();
                                        c1973b4.f4949p.m5291e(c1973b4);
                                        if (c1973b4.f4945l) {
                                            c1973b4.resize();
                                            c1973b4.f4945l = false;
                                        }
                                    }
                                    c1973b4.inStack = true;
                                    c1973b4.f4947n = false;
                                    obj2 = null;
                                    break;
                                case 9:
                                    C1972a c1972a5 = this.f5103a.get(String.valueOf(obj));
                                    if (c1972a5 != null && !c1972a5.m5292e().isEmpty()) {
                                        objM5273a = c1972a5.m5292e().firstElement();
                                    }
                                    obj2 = null;
                                    break;
                                case 11:
                                    C1972a c1972a6 = ((C1973b) obj).f4949p;
                                    c1972a6.m5276a(c1972a6, 3);
                                    obj2 = null;
                                    break;
                                case 12:
                                    m5527b().reload(false);
                                    obj2 = null;
                                    break;
                                case 13:
                                    m5527b().reload(true);
                                    obj2 = null;
                                    break;
                                case 14:
                                    m5527b().reload(String.valueOf(obj));
                                    obj2 = null;
                                    break;
                                default:
                                    switch (i2) {
                                        case 16:
                                            Object[] objArr6 = (Object[]) obj;
                                            m5532a((ViewGroup) objArr6[0], (IApp) objArr6[1], (IWebview) objArr6[2], (ViewGroup.LayoutParams) objArr6[3]);
                                            obj2 = null;
                                            break;
                                        case 17:
                                            Object[] objArr7 = (Object[]) obj;
                                            IApp iApp2 = (IApp) objArr7[0];
                                            String str3 = (String) objArr7[1];
                                            IWebviewStateListener iWebviewStateListener = (IWebviewStateListener) objArr7[2];
                                            IDCloudWebviewClientListener iDCloudWebviewClientListener2 = (objArr7.length <= 3 || PdrUtil.isEmpty(objArr7[3])) ? null : (IDCloudWebviewClientListener) objArr7[3];
                                            m5539a(iApp2, iApp2.obtainAppId());
                                            IFrameView iFrameView = (IFrameView) processEvent(IMgr.MgrType.WindowMgr, 3, new Object[]{2, iApp2, new Object[]{str3}, this.f5103a.get(iApp2.obtainAppId()), iDCloudWebviewClientListener2});
                                            IWebview iWebviewObtainWebView = iFrameView.obtainWebView();
                                            if (iWebviewStateListener != null) {
                                                iWebviewObtainWebView.addStateListener(iWebviewStateListener);
                                                iWebviewStateListener.onCallBack(-1, iWebviewObtainWebView);
                                            }
                                            iWebviewObtainWebView.loadUrl(str3);
                                            objM5273a = iFrameView;
                                            break;
                                        case 18:
                                            objM5273a = m5511a();
                                            break;
                                        default:
                                            try {
                                                switch (i2) {
                                                    case 20:
                                                        boolean z2 = !SDK.isEnableBackground;
                                                        if (obj instanceof IApp) {
                                                            c1972a2 = (C1972a) ((IApp) obj).obtainWebAppRootView();
                                                        } else if (obj instanceof String) {
                                                            c1972a2 = this.f5103a.get((String) obj);
                                                        } else if (obj instanceof Map) {
                                                            Map map = (Map) obj;
                                                            String str4 = (String) map.get("appid");
                                                            if (TextUtils.isEmpty(str4)) {
                                                                return null;
                                                            }
                                                            c1972a2 = this.f5103a.get(str4);
                                                            boolean zBooleanValue4 = ((Boolean) map.get("isStopApp")).booleanValue();
                                                            if (map.containsKey("quitModel") && zBooleanValue4) {
                                                                c1972a2.f4879j.setQuitModel(((Integer) map.get("quitModel")).intValue());
                                                            }
                                                            z2 = zBooleanValue4;
                                                        } else {
                                                            c1972a2 = null;
                                                        }
                                                        if (SDK.isUniMPSDK() && !z2) {
                                                            if (c1972a2 == null) {
                                                                return null;
                                                            }
                                                            c1972a2.getActivity().moveTaskToBack(true);
                                                            return null;
                                                        }
                                                        if (c1972a2 != null) {
                                                            c1972a2.f4879j.setStatus((byte) 2);
                                                            c1972a2.f4877h = false;
                                                        }
                                                        processEvent(IMgr.MgrType.AppMgr, 10, obj);
                                                        obj2 = null;
                                                        break;
                                                        break;
                                                    case 21:
                                                        break;
                                                    case 22:
                                                        if (obj != null) {
                                                            C1973b c1973b5 = (C1973b) obj;
                                                            if (c1973b5.f4949p.m5292e().contains(c1973b5) && !c1973b5.obtainWebView().isUniService()) {
                                                                Logger.m5244d(Logger.VIEW_VISIBLE_TAG, "setUnParent " + c1973b5);
                                                                c1973b5.onPopFromStack(c1973b5.m5331h());
                                                                c1973b5.f4949p.removeFrameItem(c1973b5);
                                                                c1973b5.f4949p.m5292e().remove(c1973b5);
                                                            }
                                                            c1973b5.inStack = false;
                                                            c1973b5.f4946m = false;
                                                        }
                                                        obj2 = null;
                                                        break;
                                                    case 23:
                                                        C1973b c1973b6 = obj instanceof C1973b ? (C1973b) obj : null;
                                                        if (c1973b6 == null) {
                                                            return null;
                                                        }
                                                        Logger.m5244d(Logger.ANIMATION_TAG, "hideWindow" + c1973b6);
                                                        c1973b6.m5318a(C1973b.f4935d);
                                                        c1973b6.f4949p.m5273a(c1973b6.obtainWebView().obtainWindowView(), new f(c1973b6));
                                                        obj2 = null;
                                                        break;
                                                        break;
                                                    case 24:
                                                        C1973b c1973b7 = obj instanceof C1973b ? (C1973b) obj : null;
                                                        if (c1973b7 == null) {
                                                            return null;
                                                        }
                                                        Logger.m5244d(Logger.ANIMATION_TAG, "hideShowWindow" + c1973b7);
                                                        c1973b7.m5318a(C1973b.f4934c);
                                                        c1973b7.f4949p.m5273a(c1973b7.obtainWebView().obtainWindowView(), new e(c1973b7));
                                                        obj2 = null;
                                                        break;
                                                        break;
                                                    case 25:
                                                        C1972a c1972a7 = (C1972a) ((IApp) obj).obtainWebAppRootView();
                                                        c1972a7.dispose();
                                                        this.f5103a.remove(c1972a7.f4878i);
                                                        obj2 = null;
                                                        break;
                                                    case 26:
                                                        C1972a c1972a8 = (C1972a) obj;
                                                        if (c1972a8 != null) {
                                                            c1972a8.m5303l();
                                                            c1972a8.m5304m();
                                                        }
                                                        obj2 = null;
                                                        break;
                                                    case 27:
                                                        ArrayList arrayList = (ArrayList) obj;
                                                        if (arrayList != null) {
                                                            C1972a c1972a9 = null;
                                                            IApp iAppObtainApp = null;
                                                            for (int size = arrayList.size() - 1; size >= 0; size--) {
                                                                C1973b c1973b8 = (C1973b) arrayList.get(size);
                                                                if (c1973b8 != null) {
                                                                    if (c1972a9 == null) {
                                                                        c1972a9 = c1973b8.f4949p;
                                                                    }
                                                                    if (iAppObtainApp == null) {
                                                                        iAppObtainApp = c1973b8.obtainApp();
                                                                    }
                                                                    if (c1973b8.f4949p.m5292e().contains(c1973b8) && ((c1973b8.checkITypeofAble() || !c1973b8.f4939f) && !c1973b8.obtainWebView().isUniService())) {
                                                                        if (BaseInfo.isUniAppAppid(c1973b8.obtainApp()) && c1973b8.obtainWebView() != null) {
                                                                            c1973b8.obtainWebView().setIWebViewFocusable(false);
                                                                        }
                                                                        c1973b8.onPopFromStack(c1973b8.m5331h());
                                                                        Logger.m5244d(Logger.AUTO_POP_PUSH_TAG, "auto_pop " + c1973b8);
                                                                        Logger.m5244d(Logger.ANIMATION_TAG, "auto_pop " + c1973b8);
                                                                        c1973b8.f4949p.removeFrameItem(c1973b8);
                                                                        c1973b8.f4949p.m5292e().remove(c1973b8);
                                                                        c1973b8.f4947n = false;
                                                                        c1973b8.f4946m = true;
                                                                        c1973b8.inStack = false;
                                                                    }
                                                                }
                                                            }
                                                            if (c1972a9 != null && iAppObtainApp != null && BaseInfo.isUniAppAppid(iAppObtainApp)) {
                                                                int size2 = c1972a9.m5292e().size();
                                                                int i4 = 1;
                                                                for (int i5 = size2 - 1; i5 >= 0; i5--) {
                                                                    C1973b c1973b9 = c1972a9.m5292e().get(i5);
                                                                    if (c1973b9 != null && c1973b9.obtainWebView() != null && c1973b9.obtainMainView() != null) {
                                                                        if (i5 != size2 - i4) {
                                                                            c1973b9.obtainWebView().setIWebViewFocusable(false);
                                                                        } else if (c1973b9.obtainMainView().getVisibility() != 0 || c1973b9.m5326d() == C1973b.f4935d || c1973b9.m5326d() == C1973b.f4936e) {
                                                                            c1973b9.obtainWebView().setIWebViewFocusable(false);
                                                                            i4++;
                                                                        } else {
                                                                            c1973b9.obtainWebView().setIWebViewFocusable(true);
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        obj2 = null;
                                                        break;
                                                    case 28:
                                                        if (obj != null) {
                                                            ArrayList arrayList2 = (ArrayList) obj;
                                                            if (arrayList2.size() > 0) {
                                                                C1972a c1972a10 = null;
                                                                IApp iAppObtainApp2 = null;
                                                                boolean z3 = false;
                                                                for (int size3 = arrayList2.size() - 1; size3 >= 0; size3--) {
                                                                    C1973b c1973b10 = (C1973b) arrayList2.get(size3);
                                                                    if (c1973b10 != null) {
                                                                        if (c1972a10 == null) {
                                                                            c1972a10 = c1973b10.f4949p;
                                                                        }
                                                                        if (iAppObtainApp2 == null) {
                                                                            iAppObtainApp2 = c1973b10.obtainApp();
                                                                        }
                                                                        if (!c1972a10.m5292e().contains(c1973b10)) {
                                                                            c1973b10.onPushToStack(true);
                                                                            Logger.m5244d(Logger.AUTO_POP_PUSH_TAG, "auto_push " + c1973b10);
                                                                            Logger.m5244d(Logger.ANIMATION_TAG, "auto_push " + c1973b10);
                                                                            z3 |= c1973b10.f4945l;
                                                                            c1973b10.f4945l = false;
                                                                            c1973b10.f4949p.m5291e(c1973b10);
                                                                        }
                                                                        c1973b10.f4947n = true;
                                                                        c1973b10.f4946m = false;
                                                                        c1973b10.inStack = true;
                                                                    }
                                                                }
                                                                if (z3) {
                                                                    ((C1973b) arrayList2.get(0)).f4949p.resize();
                                                                }
                                                            }
                                                        }
                                                        obj2 = null;
                                                        break;
                                                    case 29:
                                                        m5544d((C1973b) obj);
                                                        obj2 = null;
                                                        break;
                                                    case 30:
                                                        m5541b((C1973b) obj);
                                                        obj2 = null;
                                                        break;
                                                    case 31:
                                                        IFrameView iFrameView2 = (IFrameView) obj;
                                                        View viewObtainMainView = iFrameView2.obtainMainView();
                                                        IActivityHandler iActivityHandler = DCloudAdapterUtil.getIActivityHandler(iFrameView2.obtainApp().getActivity());
                                                        if (iActivityHandler != null) {
                                                            iActivityHandler.setWebViewIntoPreloadView(viewObtainMainView);
                                                        }
                                                        obj2 = null;
                                                        break;
                                                    case 32:
                                                        if (obj instanceof IApp) {
                                                            IApp iApp3 = (IApp) obj;
                                                            activity = iApp3.getActivity();
                                                            strObtainAppId = iApp3.obtainAppId();
                                                        } else if (obj instanceof Object[]) {
                                                            Object[] objArr8 = (Object[]) obj;
                                                            activity = (Activity) objArr8[0];
                                                            strObtainAppId = (String) objArr8[1];
                                                        } else {
                                                            strObtainAppId = null;
                                                            activity = null;
                                                        }
                                                        Boolean bool = Boolean.FALSE;
                                                        for (String str5 : this.f5103a.keySet()) {
                                                            if (!PdrUtil.isEquals(str5, strObtainAppId) && activity == this.f5103a.get(str5).getActivity()) {
                                                                return Boolean.TRUE;
                                                            }
                                                        }
                                                        return bool;
                                                    default:
                                                        switch (i2) {
                                                            case 41:
                                                                obj2 = null;
                                                                m5530b(i2, obj);
                                                                break;
                                                            case 42:
                                                                C1973b c1973b11 = (C1973b) obj;
                                                                C1972a c1972a11 = c1973b11.f4949p;
                                                                if (c1973b11 == c1972a11.f4873d) {
                                                                    obj2 = null;
                                                                    c1972a11.f4873d = null;
                                                                } else {
                                                                    obj2 = null;
                                                                }
                                                                break;
                                                            case 43:
                                                                objM5273a = ((C1972a) ((IApp) obj).obtainWebAppRootView()).f4873d;
                                                                break;
                                                            case 44:
                                                                objM5273a = this.f5103a.get(((IApp) obj).obtainAppId()).m5299i();
                                                                break;
                                                            case 45:
                                                                Object[] objArr9 = (Object[]) obj;
                                                                C1973b c1973b12 = (C1973b) objArr9[0];
                                                                C1973b c1973b13 = (C1973b) objArr9[1];
                                                                if (BaseInfo.isUniAppAppid(c1973b12.obtainApp())) {
                                                                    c1973b12.obtainWebView().setIWebViewFocusable(true);
                                                                    c1973b13.obtainWebView().setIWebViewFocusable(true);
                                                                }
                                                                c1973b12.lastShowTime = c1973b13.lastShowTime - 1;
                                                                Stack<C1973b> stackM5292e = c1973b12.f4949p.m5292e();
                                                                ArrayList<C1973b> arrayListM5289d = c1973b12.f4949p.m5289d();
                                                                stackM5292e.remove(c1973b12);
                                                                arrayListM5289d.remove(c1973b12);
                                                                arrayListM5289d.add(arrayListM5289d.indexOf(c1973b13), c1973b12);
                                                                c1973b12.f4949p.m5273a(c1973b12.obtainWebView().obtainWindowView(), new h(c1973b12));
                                                                obj2 = null;
                                                                break;
                                                            case 46:
                                                                C1972a c1972a12 = this.f5103a.get(String.valueOf(obj));
                                                                if (c1972a12 != null) {
                                                                    objM5273a = c1972a12.m5293f();
                                                                }
                                                                obj2 = null;
                                                                break;
                                                            case 47:
                                                                C1972a c1972a13 = this.f5103a.get(String.valueOf(obj));
                                                                if (c1972a13 != null) {
                                                                    objM5273a = c1972a13.m5295g();
                                                                }
                                                                obj2 = null;
                                                                break;
                                                            case 48:
                                                                if (obj instanceof IApp) {
                                                                    C1972a c1972a14 = (C1972a) ((IApp) obj).obtainWebAppRootView();
                                                                    C1973b c1973bM5293f = m5526a((IApp) obj) ? c1972a14.m5293f() : c1972a14.m5272a(5);
                                                                    JSONObject jSONObjectObtainThridInfo = ((IApp) obj).obtainThridInfo(IApp.ConfigProperty.ThridInfo.DirectPageJsonData);
                                                                    JSONArray jSONArray = new JSONArray();
                                                                    jSONArray.put("NWindow");
                                                                    jSONArray.put("setStyle");
                                                                    JSONArray jSONArray2 = new JSONArray();
                                                                    jSONArray2.put(c1973bM5293f.hashCode());
                                                                    JSONArray jSONArray3 = new JSONArray();
                                                                    jSONArray3.put(jSONObjectObtainThridInfo);
                                                                    jSONArray2.put(jSONArray3);
                                                                    jSONArray.put(jSONArray2);
                                                                    processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{c1973bM5293f.obtainWebView(), "UI", "execMethod", jSONArray});
                                                                }
                                                                obj2 = null;
                                                                break;
                                                            case 49:
                                                                if (obj instanceof IApp) {
                                                                    C1972a c1972a15 = (C1972a) ((IApp) obj).obtainWebAppRootView();
                                                                    C1973b c1973bM5293f2 = c1972a15.m5293f();
                                                                    if (c1973bM5293f2 != null && c1973bM5293f2.obtainWebView() != null) {
                                                                        ((AdaWebview) c1973bM5293f2.obtainWebView()).checkInjectSitemap();
                                                                    }
                                                                    C1973b c1973bM5295g = c1972a15.m5295g();
                                                                    if (c1973bM5295g != null && c1973bM5295g.obtainWebView() != null) {
                                                                        ((AdaWebview) c1973bM5295g.obtainWebView()).checkInjectSitemap();
                                                                    }
                                                                }
                                                                obj2 = null;
                                                                break;
                                                            case 50:
                                                                if ((obj instanceof IApp) && (c1972a3 = (C1972a) ((IApp) obj).obtainWebAppRootView()) != null) {
                                                                    C1973b c1973bM5293f3 = c1972a3.m5293f();
                                                                    if (c1973bM5293f3 != null && m5526a((IApp) obj) && c1973bM5293f3.obtainWebView() != null) {
                                                                        ((AdaWebview) c1973bM5293f3.obtainWebView()).checkPreLoadJsContent();
                                                                    }
                                                                    C1973b c1973bM5272a = c1972a3.m5272a(5);
                                                                    if (c1973bM5272a != null && c1973bM5272a.obtainWebView() != null) {
                                                                        ((AdaWebview) c1973bM5272a.obtainWebView()).checkPreLoadJsContent();
                                                                    }
                                                                }
                                                                obj2 = null;
                                                                break;
                                                            default:
                                                                obj2 = null;
                                                                switch (i2) {
                                                                    case IMgr.WindowEvent.WINDOW_ANIMATION_END /* 70 */:
                                                                        m5542c();
                                                                        break;
                                                                    case IMgr.WindowEvent.ADD_ANIMATION_CALLBACK /* 71 */:
                                                                        m5538a((m) obj);
                                                                        break;
                                                                    case IMgr.WindowEvent.WINDOW_CRATE_TITLENVIEW /* 72 */:
                                                                        Object[] objArr10 = (Object[]) obj;
                                                                        C1973b c1973b14 = (C1973b) objArr10[0];
                                                                        m5521a(c1973b14, c1973b14.obtainApp().obtainStatusBarMgr().isImmersive, (JSONObject) objArr10[1], (String) objArr10[2]);
                                                                        break;
                                                                    case IMgr.WindowEvent.WINDOW_APPEND_TITLENVIEW /* 73 */:
                                                                        Object[] objArr11 = (Object[]) obj;
                                                                        m5519a((C1973b) objArr11[0], (C1973b) objArr11[1]);
                                                                        break;
                                                                    case IMgr.WindowEvent.WINDOW_BACKGROUND_SET_WEBPARENT /* 74 */:
                                                                        m5520a((C1973b) ((Object[]) obj)[0], true);
                                                                        break;
                                                                    case IMgr.WindowEvent.WINDOW_UPDATE_BACKGROUND /* 75 */:
                                                                        C1973b c1973b15 = (C1973b) ((Object[]) obj)[0];
                                                                        ViewOptions viewOptionsObtainFrameOptions = c1973b15.obtainWebviewParent().obtainFrameOptions();
                                                                        if (!viewOptionsObtainFrameOptions.hasBackground() || c1973b15.obtainFrameOptions().isTabHasBg()) {
                                                                            viewOptionsObtainFrameOptions = c1973b15.obtainFrameOptions();
                                                                        }
                                                                        c1973b15.m5322b(viewOptionsObtainFrameOptions, c1973b15, c1973b15.obtainWebviewParent(), (AdaFrameItem) c1973b15.obtainWebView());
                                                                        break;
                                                                    case IMgr.WindowEvent.CHECK_RESTART_TOP_WEBVIEW /* 76 */:
                                                                        IApp iApp4 = (IApp) obj;
                                                                        C1973b c1973bM5299i3 = this.f5103a.get(iApp4.obtainAppId()).m5299i();
                                                                        if (c1973bM5299i3 != null && (c1973bM5299i3 instanceof C1974c)) {
                                                                            c1973bM5299i3 = ((C1974c) c1973bM5299i3).m5349v();
                                                                        }
                                                                        if (c1973bM5299i3 == null || c1973bM5299i3.obtainFrameOptions().mDebugRefresh == null) {
                                                                            iApp4.setConfigProperty(IApp.ConfigProperty.UNI_RESTART_TO_DIRECT, String.valueOf(false));
                                                                        } else {
                                                                            iApp4.setConfigProperty(AbsoluteConst.JSON_KEY_DEBUG_REFRESH, c1973bM5299i3.obtainFrameOptions().mDebugRefresh.toString());
                                                                            iApp4.setConfigProperty(IApp.ConfigProperty.UNI_RESTART_TO_DIRECT, String.valueOf(true));
                                                                        }
                                                                        break;
                                                                    case IMgr.WindowEvent.TITLE_BAR_MENU_ITEM_CLICK /* 77 */:
                                                                        if (obj != null) {
                                                                            Object[] objArr12 = (Object[]) obj;
                                                                            IWebview iWebview = (IWebview) objArr12[0];
                                                                            Bundle bundle2 = (Bundle) objArr12[1];
                                                                            if (iWebview.getActivity() instanceof IActivityHandler) {
                                                                                ((IActivityHandler) iWebview.getActivity()).callBack("TITLE_BAR_MENU_CLICK", bundle2);
                                                                            }
                                                                        }
                                                                        break;
                                                                    case IMgr.WindowEvent.OBTAIN_MP_TOP_PAGE_URL /* 78 */:
                                                                        if (obj != null) {
                                                                            C1973b c1973bM5299i4 = this.f5103a.get((String) obj).m5299i();
                                                                            if (c1973bM5299i4 != null && (c1973bM5299i4 instanceof C1974c)) {
                                                                                c1973bM5299i4 = ((C1974c) c1973bM5299i4).m5349v();
                                                                            }
                                                                            if (c1973bM5299i4 != null && c1973bM5299i4.obtainFrameOptions().mUniPageUrl != null && (jSONObject = c1973bM5299i4.obtainFrameOptions().mUniPageUrl) != null) {
                                                                                String string2 = jSONObject.getString("path");
                                                                                if (!jSONObject.has("query")) {
                                                                                    return string2;
                                                                                }
                                                                                String string3 = jSONObject.getString("query");
                                                                                if (TextUtils.isEmpty(string3)) {
                                                                                    return string2;
                                                                                }
                                                                                objM5273a = ((Object) string2) + Operators.CONDITION_IF_STRING + string3;
                                                                            }
                                                                        }
                                                                        break;
                                                                    case 79:
                                                                        if (obj != null && (c1972a4 = this.f5103a.get((string = (bundle = (Bundle) obj).getString("appid")))) != null && (c1973bM5299i2 = c1972a4.m5299i()) != null && (objProcessEvent = processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{c1973bM5299i2.obtainApp(), AbsoluteConst.F_UI, "findWebview", new String[]{string, "__uniapp__service"}})) != null && (objProcessEvent instanceof AdaUniWebView)) {
                                                                            HashMap map2 = new HashMap();
                                                                            if (bundle.getString("dataType").equals("JSON")) {
                                                                                map2.put("data", JSON.parse(bundle.getString("data")));
                                                                            } else {
                                                                                map2.put("data", bundle.getString("data"));
                                                                            }
                                                                            map2.put("event", bundle.getString("event"));
                                                                            ((AdaUniWebView) objProcessEvent).fireEvent(new EventActionInfo("uniMPNativeEvent", map2));
                                                                        }
                                                                        break;
                                                                    case 80:
                                                                        Object[] objArr13 = (Object[]) obj;
                                                                        IWebview iWebview2 = (IWebview) objArr13[0];
                                                                        Bundle bundle3 = (Bundle) objArr13[1];
                                                                        if (iWebview2.getActivity() instanceof IActivityHandler) {
                                                                            ((IActivityHandler) iWebview2.getActivity()).callBack(SDK.UNIMP_CAPSULE_BUTTON_CLICK, bundle3);
                                                                        }
                                                                        break;
                                                                    case IMgr.WindowEvent.OBTAIN_APP_TOP_PAGE_DIRECT /* 81 */:
                                                                        C1973b c1973bM5299i5 = this.f5103a.get(((IApp) obj).obtainAppId()).m5299i();
                                                                        if (c1973bM5299i5 != null && (c1973bM5299i5 instanceof C1974c)) {
                                                                            c1973bM5299i5 = ((C1974c) c1973bM5299i5).m5349v();
                                                                        }
                                                                        String string4 = (c1973bM5299i5 == null || c1973bM5299i5.obtainFrameOptions().mDebugRefresh == null) ? null : c1973bM5299i5.obtainFrameOptions().mDebugRefresh.toString();
                                                                        if (string4 != null || c1973bM5299i5 == null || c1973bM5299i5.obtainFrameOptions().mUniPageUrl == null) {
                                                                            return string4;
                                                                        }
                                                                        JSONObject jSONObject2 = c1973bM5299i5.obtainFrameOptions().mUniPageUrl;
                                                                        JSONObject jSONObject3 = new JSONObject();
                                                                        jSONObject3.put("arguments", jSONObject2.toString());
                                                                        objM5273a = jSONObject3.toString();
                                                                        break;
                                                                }
                                                                break;
                                                        }
                                                        break;
                                                }
                                            } catch (Throwable th2) {
                                                th = th2;
                                                Logger.m5254w("WindowMgr.processEvent", th);
                                                return str;
                                            }
                                            break;
                                    }
                                    break;
                            }
                        } else {
                            obj2 = null;
                            Object[] objArr14 = (Object[]) obj;
                            Object obj8 = objArr14[0];
                            m5534a((IApp) obj8, m5528b((IApp) obj8).f4950q, (JSONObject) objArr14[1]);
                        }
                        return obj2;
                    } catch (Throwable th3) {
                        th = th3;
                        th = th;
                        str = str2;
                        Logger.m5254w("WindowMgr.processEvent", th);
                        return str;
                    }
                }
                objM5273a = this.mCore.dispatchEvent(mgrType, i2, obj);
                return objM5273a;
            } catch (Throwable th4) {
                th = th4;
                str = null;
                Logger.m5254w("WindowMgr.processEvent", th);
                return str;
            }
        } catch (Throwable th5) {
            th = th5;
            str2 = null;
        }
    }

    /* JADX INFO: renamed from: a */
    public synchronized void m5538a(m mVar) {
        if (!this.f5104b.contains(mVar)) {
            this.f5104b.add(mVar);
        }
    }

    @Override // io.dcloud.common.DHInterface.AbsMgr
    public void dispose() {
        try {
            List<m> list = this.f5104b;
            if (list != null) {
                list.clear();
            }
            Iterator<String> it = this.f5103a.keySet().iterator();
            while (it.hasNext()) {
                this.f5103a.get(it.next()).dispose();
            }
            this.f5103a.clear();
            if (BaseInfo.ISDEBUG) {
                C1977f.m5350b();
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    void m5532a(ViewGroup viewGroup, IApp iApp, IWebview iWebview, ViewGroup.LayoutParams layoutParams) {
        m5539a(iApp, iApp.obtainAppId());
        C1972a c1972a = this.f5103a.get(iApp.obtainAppId());
        C1973b c1973b = (C1973b) iWebview.obtainFrameView();
        c1973b.f4949p = c1972a;
        View viewObtainMainView = c1973b.obtainMainView();
        if (viewObtainMainView.getParent() != null) {
            ((ViewGroup) viewObtainMainView.getParent()).removeView(viewObtainMainView);
        }
        viewGroup.addView(viewObtainMainView, layoutParams);
    }

    /* JADX INFO: renamed from: a */
    synchronized boolean m5539a(IApp iApp, String str) {
        boolean z;
        Logger.m5247e("streamsdk", "come into createAppRootView pAppid===" + str);
        C1972a c1972a = this.f5103a.get(str);
        z = false;
        if (c1972a == null || !c1972a.f4877h) {
            if (c1972a != null && !c1972a.f4877h) {
                this.f5103a.remove(str);
            }
            Logger.m5247e("streamsdk", "come into createAppRootView and new le rootview  pAppid===" + str);
            Logger.m5244d(Logger.MAIN_TAG, "create " + str + " AppRootView");
            C1972a c1972a2 = new C1972a(iApp.getActivity(), iApp, null);
            c1972a2.onAppStart(iApp);
            c1972a2.obtainFrameOptions().setParentViewRect(iApp.getAppViewRect());
            z = true;
            c1972a2.obtainFrameOptions().updateViewData(JSONUtil.createJSONObject("{}"), iApp.getInt(0), iApp.getInt(1));
            this.f5103a.put(str, c1972a2);
            iApp.obtainAppId();
        }
        return z;
    }

    /* JADX INFO: renamed from: c */
    public void m5543c(C1973b c1973b) {
        c1973b.m5318a(C1973b.f4935d);
        c1973b.m5340q();
        c1973b.f4949p.m5285b(c1973b);
        if (c1973b.m5329f()) {
            processEvent(IMgr.MgrType.WindowMgr, 28, c1973b.f4940g);
            c1973b.f4940g = null;
        }
        c1973b.makeViewOptions_animate();
        c1973b.m5336m();
        c1973b.m5335l();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:100:0x0222  */
    /* JADX WARN: Removed duplicated region for block: B:110:0x0265  */
    /* JADX WARN: Removed duplicated region for block: B:111:0x0280  */
    /* JADX WARN: Removed duplicated region for block: B:114:0x0287  */
    /* JADX WARN: Removed duplicated region for block: B:115:0x028f  */
    /* JADX WARN: Removed duplicated region for block: B:118:0x029d  */
    /* JADX WARN: Removed duplicated region for block: B:119:0x02a5  */
    /* JADX WARN: Removed duplicated region for block: B:122:0x02bf  */
    /* JADX WARN: Removed duplicated region for block: B:159:0x0380  */
    /* JADX WARN: Removed duplicated region for block: B:187:0x0420  */
    /* JADX WARN: Removed duplicated region for block: B:209:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r0v32, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r11v10 */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v3, types: [org.json.JSONObject] */
    /* JADX WARN: Type inference failed for: r11v8 */
    /* JADX WARN: Type inference failed for: r11v9 */
    /* JADX WARN: Type inference failed for: r18v0 */
    /* JADX WARN: Type inference failed for: r1v3, types: [io.dcloud.common.core.ui.c] */
    /* JADX WARN: Type inference failed for: r24v0 */
    /* JADX WARN: Type inference failed for: r24v1 */
    /* JADX WARN: Type inference failed for: r24v10 */
    /* JADX WARN: Type inference failed for: r24v11 */
    /* JADX WARN: Type inference failed for: r24v12 */
    /* JADX WARN: Type inference failed for: r24v13 */
    /* JADX WARN: Type inference failed for: r24v14 */
    /* JADX WARN: Type inference failed for: r24v15 */
    /* JADX WARN: Type inference failed for: r24v2 */
    /* JADX WARN: Type inference failed for: r24v3 */
    /* JADX WARN: Type inference failed for: r24v4 */
    /* JADX WARN: Type inference failed for: r24v5 */
    /* JADX WARN: Type inference failed for: r24v6 */
    /* JADX WARN: Type inference failed for: r24v7 */
    /* JADX WARN: Type inference failed for: r24v8 */
    /* JADX WARN: Type inference failed for: r24v9, types: [java.lang.CharSequence] */
    /* JADX WARN: Type inference failed for: r26v0, types: [io.dcloud.common.core.ui.l] */
    /* JADX WARN: Type inference failed for: r2v7, types: [java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r4v4, types: [java.lang.Object, java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r5v14 */
    /* JADX WARN: Type inference failed for: r5v16 */
    /* JADX WARN: Type inference failed for: r5v4 */
    /* JADX WARN: Type inference failed for: r5v6, types: [java.lang.CharSequence, java.lang.String] */
    /* JADX WARN: Type inference failed for: r6v0 */
    /* JADX WARN: Type inference failed for: r6v1 */
    /* JADX WARN: Type inference failed for: r6v10 */
    /* JADX WARN: Type inference failed for: r6v12 */
    /* JADX WARN: Type inference failed for: r6v13 */
    /* JADX WARN: Type inference failed for: r6v2 */
    /* JADX WARN: Type inference failed for: r6v3 */
    /* JADX WARN: Type inference failed for: r6v9 */
    /* JADX WARN: Type inference failed for: r8v9, types: [java.lang.String] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m5514a(int i2, Object obj) {
        C1972a c1972a;
        String str;
        String str2;
        String str3;
        boolean z;
        JSONObject jSONObject;
        JSONObject jSONObject2;
        ?? OptString;
        boolean z2;
        ?? r24;
        ?? r11;
        JSONObject jSONObject3;
        Paint paint;
        IWebview iWebviewObtainWebView;
        boolean z3;
        String str4;
        String strConvert2AbsFullPath;
        String strConvert2AbsFullPath2;
        ?? r242;
        ?? r243;
        C1972a c1972a2;
        JSONObject jSONObjectCreateJSONObject;
        Logger.m5247e("StreamSDK", "come into activeAppRootView");
        if (obj instanceof Object[]) {
            Object[] objArr = (Object[]) obj;
            IApp iApp = (IApp) objArr[0];
            if (!BaseInfo.isWap2AppAppid(null) || C2068g.m5768c()) {
                boolean zBooleanValue = objArr.length >= 3 ? ((Boolean) objArr[2]).booleanValue() : false;
                ?? r6 = 4;
                String str5 = objArr.length >= 4 ? (String) objArr[3] : "default";
                String strValueOf = String.valueOf(objArr[1]);
                String strObtainAppId = iApp.obtainAppId();
                C1972a c1972a3 = this.f5103a.get(strObtainAppId);
                if (10 == i2) {
                    Logger.m5251i("winmgr", "RESTART_APP_ROOT_VIEW");
                    c1972a3.m5284b();
                    c1972a3.m5302k();
                    c1972a3.onAppStart(iApp);
                    m5518a(c1972a3);
                }
                String stringExtra = iApp.obtainWebAppIntent().getStringExtra(IntentConst.FROM_STREAM_OPEN_STYLE);
                try {
                    try {
                        if (!TextUtils.isEmpty(stringExtra)) {
                            JSONObject jSONObject4 = new JSONObject(stringExtra);
                            iApp.obtainWebAppIntent().removeExtra(IntentConst.FROM_STREAM_OPEN_STYLE);
                            r6 = jSONObject4;
                        } else {
                            JSONObject jSONObjectObtainThridInfo = iApp.obtainThridInfo(IApp.ConfigProperty.ThridInfo.LaunchWebviewJsonData);
                            r6 = jSONObjectObtainThridInfo;
                            if (jSONObjectObtainThridInfo == null) {
                                if (m5526a(iApp)) {
                                    jSONObjectCreateJSONObject = iApp.obtainThridInfo(IApp.ConfigProperty.ThridInfo.DirectPageJsonData);
                                } else {
                                    jSONObjectCreateJSONObject = JSONUtil.createJSONObject("{}");
                                }
                                r6 = jSONObjectCreateJSONObject;
                            }
                        }
                    } catch (JSONException e2) {
                        e = e2;
                        e.printStackTrace();
                    }
                } catch (JSONException e3) {
                    e = e3;
                    r6 = 0;
                }
                ?? r18 = r6;
                if (PdrUtil.isEmpty(BaseInfo.sDefWebViewUserAgent)) {
                    BaseInfo.sDefWebViewUserAgent = WebViewFactory.getDefWebViewUA(iApp.getActivity());
                }
                if (BaseInfo.isUniAppAppid(iApp) && BaseInfo.isWeexUniJs(iApp) && !Boolean.valueOf(iApp.obtainConfigProperty(AbsoluteConst.UNIAPP_WEEX_JS_SERVICE)).booleanValue()) {
                    JSONObject jSONObject5 = new JSONObject();
                    try {
                        jSONObject5.put("path", "_www/app-service.js");
                    } catch (JSONException e4) {
                        e4.printStackTrace();
                    }
                    c1972a = c1972a3;
                    str = strObtainAppId;
                    z = true;
                    str2 = str5;
                    str3 = "path";
                    m5535a(iApp, c1972a, "__uniapp__service", "__uniapp__service", jSONObject5);
                } else {
                    c1972a = c1972a3;
                    str = strObtainAppId;
                    str2 = str5;
                    str3 = "path";
                    z = true;
                }
                m5515a(iApp, (ViewGroup) c1972a.obtainMainView());
                C1972a c1972a4 = c1972a;
                ?? M5529b = m5529b(iApp, c1972a4);
                C1973b c1973b = c1972a4.f4875f;
                boolean zBooleanValue2 = Boolean.valueOf(iApp.obtainConfigProperty(IApp.ConfigProperty.UNI_RESTART_TO_DIRECT)).booleanValue();
                String strObtainConfigProperty = iApp.obtainConfigProperty(AbsoluteConst.JSON_KEY_DEBUG_REFRESH);
                if (BaseInfo.SyncDebug && !PdrUtil.isEmpty(DCloudBaseActivity.loadDexDirectInfo)) {
                    strObtainConfigProperty = DCloudBaseActivity.loadDexDirectInfo;
                    DCloudBaseActivity.loadDexDirectInfo = null;
                    iApp.setConfigProperty(AbsoluteConst.JSON_KEY_DEBUG_REFRESH, strObtainConfigProperty);
                    iApp.setConfigProperty(IApp.ConfigProperty.UNI_RESTART_TO_DIRECT, String.valueOf(z));
                    zBooleanValue2 = true;
                }
                if (TextUtils.isEmpty(strObtainConfigProperty)) {
                    jSONObject = null;
                    jSONObject2 = null;
                    OptString = jSONObject2;
                } else {
                    try {
                        jSONObject = new JSONObject(strObtainConfigProperty);
                        try {
                            try {
                                jSONObject2 = jSONObject.getJSONObject("arguments");
                            } catch (JSONException unused) {
                                jSONObject2 = new JSONObject(jSONObject.getString("arguments"));
                            }
                            try {
                                OptString = jSONObject2.optString(str3);
                            } catch (JSONException unused2) {
                                OptString = 0;
                            }
                        } catch (JSONException unused3) {
                            jSONObject2 = null;
                            OptString = jSONObject2;
                        }
                    } catch (JSONException unused4) {
                        jSONObject = null;
                        jSONObject2 = null;
                    }
                }
                if (c1973b != null && m5526a(iApp)) {
                    jSONObject3 = jSONObject;
                    iWebviewObtainWebView = c1973b.obtainWebView();
                    z2 = zBooleanValue2;
                    r243 = OptString;
                    z3 = false;
                } else {
                    if (zBooleanValue2) {
                        JSONObject jSONObject6 = new JSONObject();
                        try {
                            jSONObject6.put("id", "1");
                            z2 = zBooleanValue2;
                            try {
                                jSONObject6.put(AbsoluteConst.JSON_KEY_RENDER, "always");
                                if (!TextUtils.isEmpty(OptString)) {
                                    String str6 = BaseInfo.sCacheFsAppsPath + str + DeviceInfo.sSeparatorChar + BaseInfo.REAL_PRIVATE_WWW_DIR + OptString + ".js";
                                    if (new File(str6).exists()) {
                                        JSONObject jSONObject7 = new JSONObject();
                                        jSONObject7.put(str3, str6);
                                        if (jSONObject == null || jSONObject2 == null) {
                                            r242 = OptString;
                                        } else {
                                            r242 = OptString;
                                            try {
                                                String strOptString = jSONObject2.optString("query");
                                                r242 = r242;
                                                if (!TextUtils.isEmpty(strOptString)) {
                                                    jSONObject7.put(str3, str6 + Operators.CONDITION_IF_STRING + strOptString);
                                                    r242 = r242;
                                                }
                                            } catch (JSONException e5) {
                                                e = e5;
                                                e.printStackTrace();
                                                r11 = jSONObject6;
                                                r24 = r242;
                                            }
                                        }
                                        jSONObject6.put(AbsoluteConst.JSON_KEY_UNINVIEW, jSONObject7);
                                        r11 = jSONObject6;
                                        r24 = r242;
                                    } else {
                                        r24 = OptString;
                                        r11 = jSONObject6;
                                    }
                                }
                            } catch (JSONException e6) {
                                e = e6;
                                r242 = OptString;
                                e.printStackTrace();
                                r11 = jSONObject6;
                                r24 = r242;
                                jSONObject3 = jSONObject;
                                c1973b = (C1973b) processEvent(IMgr.MgrType.WindowMgr, 3, new Object[]{2, iApp, new Object[]{objArr[1], r11}, c1972a4});
                                if (c1973b.obtainWebView().isUniWebView()) {
                                }
                                IWebview iWebviewObtainWebView2 = c1973b.obtainWebView();
                                if (zBooleanValue) {
                                }
                                if (!r11.has("id")) {
                                }
                                iWebviewObtainWebView2.setWebViewCacheMode(str2);
                                c1973b.obtainFrameOptions().name = str;
                                c1973b.obtainFrameOptions().mUseHardwave = zBooleanValue;
                                if (BaseInfo.isWap2AppAppid(str)) {
                                }
                                iWebviewObtainWebView = iWebviewObtainWebView2;
                                z3 = true;
                                r243 = r24;
                                if (M5529b != 0) {
                                }
                                c1972a2 = m5526a(iApp) ? c1972a4 : c1972a4;
                                m5540b(iApp, iWebviewObtainWebView);
                                if (c1972a2.f4874e != null) {
                                }
                            }
                        } catch (JSONException e7) {
                            e = e7;
                            z2 = zBooleanValue2;
                        }
                    } else {
                        z2 = zBooleanValue2;
                        r24 = OptString;
                        r11 = r18;
                    }
                    jSONObject3 = jSONObject;
                    c1973b = (C1973b) processEvent(IMgr.MgrType.WindowMgr, 3, new Object[]{2, iApp, new Object[]{objArr[1], r11}, c1972a4});
                    if (c1973b.obtainWebView().isUniWebView()) {
                        paint = null;
                    } else {
                        paint = null;
                        processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{c1973b.obtainWebView(), "UI", "", null});
                    }
                    IWebview iWebviewObtainWebView22 = c1973b.obtainWebView();
                    if (zBooleanValue) {
                        iWebviewObtainWebView22.obtainWindowView().setLayerType(1, paint);
                    } else {
                        iWebviewObtainWebView22.obtainWindowView().setLayerType(0, paint);
                    }
                    if (!r11.has("id")) {
                        iWebviewObtainWebView22.setFrameId(r11.optString("id"));
                    } else {
                        iWebviewObtainWebView22.setFrameId(str);
                    }
                    iWebviewObtainWebView22.setWebViewCacheMode(str2);
                    c1973b.obtainFrameOptions().name = str;
                    c1973b.obtainFrameOptions().mUseHardwave = zBooleanValue;
                    if (BaseInfo.isWap2AppAppid(str)) {
                        if (iWebviewObtainWebView22.getWebviewProperty("plusrequire").equals("none")) {
                            str4 = null;
                        } else {
                            str4 = null;
                            iWebviewObtainWebView22.appendPreloadJsFile(iApp.convert2AbsFullPath(null, "_www/__wap2app.js"));
                            iWebviewObtainWebView22.appendPreloadJsFile(iApp.convert2AbsFullPath(null, "_www/__wap2appconfig.js"));
                        }
                        iWebviewObtainWebView22.setPreloadJsFile(iApp.convert2AbsFullPath(str4, "_www/server_index_append.js"), true);
                        String strConvert2AbsFullPath3 = iApp.convert2AbsFullPath(str4, "_www/server_index_append.css");
                        if (new File(strConvert2AbsFullPath3).exists()) {
                            iWebviewObtainWebView22.setCssFile(strConvert2AbsFullPath3, str4);
                        } else if (iApp.obtainRunningAppMode() == 1 && !TextUtils.isEmpty(strConvert2AbsFullPath3)) {
                            iWebviewObtainWebView22.setCssFile(strConvert2AbsFullPath3, str4);
                        } else {
                            String strConvert2AbsFullPath4 = iApp.convert2AbsFullPath(str4, "_www/__wap2app.css");
                            if (new File(strConvert2AbsFullPath4).exists()) {
                                iWebviewObtainWebView22.setCssFile(strConvert2AbsFullPath4, str4);
                            }
                        }
                        if (r11.has("appendCss")) {
                            strConvert2AbsFullPath = iApp.convert2AbsFullPath(str4, r11.optString("appendCss"));
                        } else {
                            strConvert2AbsFullPath = r11.has("preloadcss") ? iApp.convert2AbsFullPath(str4, r11.optString("preloadcss")) : str4;
                        }
                        if (!TextUtils.isEmpty(strConvert2AbsFullPath)) {
                            iWebviewObtainWebView22.setCssFile(str4, strConvert2AbsFullPath);
                        }
                        if (r11.has("appendJs")) {
                            strConvert2AbsFullPath2 = iApp.convert2AbsFullPath(str4, r11.optString("appendJs"));
                        } else {
                            strConvert2AbsFullPath2 = r11.has("preloadjs") ? iApp.convert2AbsFullPath(str4, r11.optString("preloadjs")) : str4;
                        }
                        if (!TextUtils.isEmpty(strConvert2AbsFullPath2)) {
                            iWebviewObtainWebView22.appendPreloadJsFile(strConvert2AbsFullPath2);
                        }
                    }
                    iWebviewObtainWebView = iWebviewObtainWebView22;
                    z3 = true;
                    r243 = r24;
                }
                if (M5529b != 0) {
                    if (!z2 || jSONObject3 == null || jSONObject3.optBoolean("isTab")) {
                        M5529b.m5347c(c1973b);
                    } else if (!TextUtils.isEmpty(r243) && M5529b.checkPagePathIsTab(r243)) {
                        M5529b.m5347c(c1973b);
                    }
                }
                if (m5526a(iApp) ? iApp.manifestBeParsed() : z3) {
                    c1972a2 = c1972a4;
                    m5513a(i2, c1972a4, str, c1973b, iApp, strValueOf, iWebviewObtainWebView);
                    Logger.m5244d(Logger.MAIN_TAG, "load " + str + " launchPage =" + objArr[1]);
                    if ("about:blank".equals(objArr[1])) {
                        iWebviewObtainWebView.loadContentData("", "<html><head><meta charset=\"utf-8\"></head><body></body><html>", "text/html", "utf-8");
                    } else {
                        iWebviewObtainWebView.loadUrl(String.valueOf(objArr[1]));
                    }
                    if (Boolean.parseBoolean(iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_SPLASHSCREEN))) {
                        c1973b.f4952s = (byte) 1;
                    } else {
                        c1973b.f4952s = (byte) 0;
                    }
                }
                m5540b(iApp, iWebviewObtainWebView);
                if (c1972a2.f4874e != null) {
                    m5533a(iApp, iWebviewObtainWebView);
                    return;
                }
                return;
            }
            return;
        }
        boolean z4 = obj instanceof String;
    }

    /* JADX INFO: renamed from: b */
    void m5540b(IApp iApp, IWebview iWebview) {
        if (iApp.obtainThridInfo(IApp.ConfigProperty.ThridInfo.SecondWebviewJsonData) != null || (BaseInfo.isWap2AppAppid(iApp.obtainAppId()) && !TextUtils.isEmpty(iApp.getOriginalDirectPage()))) {
            processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{iWebview, "UI", "n_createSecondWebview", null});
        }
    }

    /* JADX INFO: renamed from: b */
    private C1973b m5528b(IApp iApp) {
        C1972a c1972a = (C1972a) iApp.obtainWebAppRootView();
        if (c1972a != null) {
            return c1972a.m5299i();
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    private C1972a m5527b() {
        return this.f5103a.get(String.valueOf(processEvent(IMgr.MgrType.AppMgr, 11, null)));
    }

    /* JADX INFO: renamed from: b */
    public void m5541b(C1973b c1973b) {
        IApp iAppObtainApp = c1973b.obtainApp();
        iAppObtainApp.setMaskLayer(false);
        iAppObtainApp.obtainWebAppRootView().obtainMainView().invalidate();
    }

    /* JADX INFO: renamed from: b */
    private C1974c m5529b(IApp iApp, C1972a c1972a) {
        JSONObject jSONObjectObtainThridInfo = iApp.obtainThridInfo(IApp.ConfigProperty.ThridInfo.Tabbar);
        if (jSONObjectObtainThridInfo == null) {
            return null;
        }
        C1974c c1974c = new C1974c(iApp.getActivity(), this, iApp, c1972a, 8, jSONObjectObtainThridInfo);
        int i2 = iApp.getInt(0);
        int i3 = iApp.getInt(1);
        ViewOptions viewOptionsObtainFrameOptions = c1974c.obtainFrameOptions();
        ViewOptions viewOptionsObtainFrameOptions2 = c1972a.obtainFrameOptions();
        if (viewOptionsObtainFrameOptions2.height > i3) {
            viewOptionsObtainFrameOptions2.updateViewData(viewOptionsObtainFrameOptions2.mJsonViewOption, i2, i3);
        }
        viewOptionsObtainFrameOptions.setParentViewRect(viewOptionsObtainFrameOptions2);
        viewOptionsObtainFrameOptions.popGesture = iApp.getPopGesture();
        View viewObtainMainView = c1974c.obtainMainView();
        viewOptionsObtainFrameOptions.width = -1;
        viewOptionsObtainFrameOptions.height = -1;
        AdaFrameItem.LayoutParamsUtil.setViewLayoutParams(viewObtainMainView, viewOptionsObtainFrameOptions.left, viewOptionsObtainFrameOptions.top, -1, -1);
        c1972a.addFrameItem(c1974c, new ViewGroup.LayoutParams(-1, -1));
        c1974c.f4949p.m5291e(c1974c);
        processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{c1974c.obtainWebView(), "UI", "", null});
        return c1974c;
    }

    /* JADX INFO: renamed from: a */
    public void m5535a(IApp iApp, C1972a c1972a, String str, String str2, JSONObject jSONObject) {
        String strOptString = (jSONObject == null || !jSONObject.has("path")) ? null : jSONObject.optString("path");
        if (PdrUtil.isEmpty(strOptString)) {
            return;
        }
        iApp.setConfigProperty(AbsoluteConst.UNIAPP_WEEX_JS_SERVICE, String.valueOf(true));
        int i2 = iApp.getInt(0);
        int i3 = iApp.getInt(1);
        C1973b c1973b = new C1973b(iApp.getActivity(), this, iApp, c1972a, 7, null);
        C1975d c1975d = new C1975d(iApp.getActivity(), c1973b, strOptString, str, jSONObject, true);
        c1975d.initWebviewUUID(str);
        ViewOptions viewOptionsObtainFrameOptions = c1973b.obtainFrameOptions();
        ViewOptions viewOptionsObtainFrameOptions2 = c1972a.obtainFrameOptions();
        if (viewOptionsObtainFrameOptions2.height > i3) {
            viewOptionsObtainFrameOptions2.updateViewData(viewOptionsObtainFrameOptions2.mJsonViewOption, i2, i3);
        }
        viewOptionsObtainFrameOptions.setParentViewRect(viewOptionsObtainFrameOptions2);
        viewOptionsObtainFrameOptions.popGesture = iApp.getPopGesture();
        View viewObtainMainView = c1973b.obtainMainView();
        int i4 = viewOptionsObtainFrameOptions.width;
        if (i4 == i2) {
            i4 = -1;
        }
        int i5 = viewOptionsObtainFrameOptions.height;
        if (i5 == i3) {
            i5 = -1;
        }
        AdaFrameItem.LayoutParamsUtil.setViewLayoutParams(viewObtainMainView, viewOptionsObtainFrameOptions.left, viewOptionsObtainFrameOptions.top, i4, i5);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -1);
        c1973b.addFrameItem(c1973b.obtainWebviewParent(), layoutParams);
        c1973b.setVisible(false, false);
        c1972a.addFrameItem(c1973b, layoutParams);
        c1975d.setFrameId(str2);
        c1973b.f4949p.m5291e(c1973b);
        processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{c1975d, "UI", "", null});
    }

    /* JADX INFO: renamed from: a */
    private void m5515a(IApp iApp, ViewGroup viewGroup) {
        if (!BaseInfo.isUniNViewBackgroud() || BaseInfo.isWeexUniJs(iApp)) {
            return;
        }
        Object objProcessEvent = processEvent(IMgr.MgrType.AppMgr, 24, null);
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("template", String.valueOf(objProcessEvent));
            jSONObject.put("path", iApp.obtainAppDataPath() + "nvue_service.js");
        } catch (JSONException e2) {
            e2.printStackTrace();
        }
        processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iApp, "weex,io.dcloud.feature.weex.WeexFeature", "createServiceUniNView", new Object[]{iApp, jSONObject, viewGroup, "__uniapp__nvue"}});
    }

    /* JADX INFO: renamed from: a */
    private boolean m5526a(IApp iApp) {
        return (TextUtils.isEmpty(iApp.getOriginalDirectPage()) || iApp.obtainWebAppIntent().hasExtra(IntentConst.DIRECT_PAGE)) ? false : true;
    }

    /* JADX INFO: renamed from: a */
    private void m5513a(int i2, C1972a c1972a, String str, C1973b c1973b, IApp iApp, String str2, IWebview iWebview) {
        boolean z;
        C1972a c1972a2;
        IWebviewStateListener iWebviewStateListenerObtainLaunchPageStateListener = iApp.obtainLaunchPageStateListener();
        if (iWebviewStateListenerObtainLaunchPageStateListener != null) {
            boolean z2 = PdrUtil.parseBoolean(String.valueOf(iWebviewStateListenerObtainLaunchPageStateListener.onCallBack(-1, iWebview)), true, false);
            iWebview.addStateListener(iApp.obtainLaunchPageStateListener());
            z = z2;
        } else {
            z = true;
        }
        int i3 = Integer.parseInt(iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_DELAY));
        boolean z3 = Boolean.parseBoolean(iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_AUTOCLOSE));
        long jCurrentTimeMillis = System.currentTimeMillis();
        boolean z4 = BaseInfo.isWap2AppAppid(str) && Boolean.parseBoolean(iApp.obtainConfigProperty("w2a_autoclose"));
        Intent intentObtainWebAppIntent = iApp.obtainWebAppIntent();
        String strObtainConfigProperty = iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_TARGET);
        if (TextUtils.isEmpty(strObtainConfigProperty)) {
            strObtainConfigProperty = "default";
        }
        boolean z5 = z3 || z4;
        int intExtra = intentObtainWebAppIntent.getIntExtra(IntentConst.FROM_STREAM_OPEN_TIMEOUT, 6000);
        boolean booleanExtra = intentObtainWebAppIntent.getBooleanExtra(IntentConst.FROM_STREAM_OPEN_AUTOCLOSE, z5);
        int i4 = (strObtainConfigProperty.startsWith("id:") && booleanExtra) ? ADSim.INTISPLSH : intExtra;
        int i5 = z4 ? Integer.parseInt(iApp.obtainConfigProperty("w2a_delay")) : i3;
        if (BaseInfo.isWap2AppAppid(str) && PdrUtil.isNetPath(str2)) {
            this.f5105c = AbsoluteConst.EVENTS_RENDERING;
        } else {
            this.f5105c = AbsoluteConst.EVENTS_LOADED;
        }
        String strObtainConfigProperty2 = iApp.obtainConfigProperty("event");
        if (!TextUtils.isEmpty(strObtainConfigProperty2)) {
            this.f5105c = strObtainConfigProperty2;
        }
        Logger.m5244d(Logger.MAIN_TAG, "_need_auto_close_splash = " + z3 + ";_delay=" + i3 + ";appid=" + str + ";f_event=" + this.f5105c);
        int i6 = i5;
        int i7 = i4;
        iWebview.addStateListener(new i(strObtainConfigProperty, booleanExtra, iApp, c1972a, str2, iWebview, i2, c1973b, i6, jCurrentTimeMillis));
        if (booleanExtra) {
            c1972a2 = c1972a;
            m5512a(i7, c1972a2, c1973b, i6);
        } else {
            c1972a2 = c1972a;
        }
        if (!z || c1973b.isChildOfFrameView) {
            return;
        }
        c1972a2.m5291e(c1973b);
    }

    /* JADX INFO: renamed from: a */
    private void m5512a(int i2, C1972a c1972a, C1973b c1973b, int i3) {
        if (this.f5106d != null) {
            c1972a.obtainMainView().removeCallbacks(this.f5106d);
        }
        this.f5106d = new j(c1972a, c1973b, i3);
        c1972a.obtainMainView().postDelayed(this.f5106d, i2);
    }

    /* JADX INFO: renamed from: a */
    private void m5518a(C1972a c1972a) {
        if (this.f5106d == null || c1972a == null) {
            return;
        }
        c1972a.obtainMainView().removeCallbacks(this.f5106d);
        this.f5106d = null;
    }

    /* JADX INFO: renamed from: a */
    void m5534a(IApp iApp, IWebview iWebview, JSONObject jSONObject) {
        JSONArray jSONArray = new JSONArray();
        try {
            jSONArray.put(0, (Object) null);
            jSONArray.put(1, (Object) null);
            JSONArray jSONArray2 = new JSONArray();
            jSONArray2.put(0, (Object) null);
            jSONArray.put(2, jSONArray2);
            jSONArray.put(3, jSONObject);
        } catch (JSONException e2) {
            e2.printStackTrace();
        }
        processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{iWebview, "UI", "n_createHDWebview", jSONArray});
    }

    /* JADX INFO: renamed from: a */
    void m5533a(IApp iApp, IWebview iWebview) {
        if (BaseInfo.isWap2AppAppid(iApp.obtainAppId()) && iApp.obtainWebAppIntent().hasExtra(IntentConst.DIRECT_PAGE)) {
            processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{iWebview, "UI", "n_createDirectWebview", null});
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5516a(IApp iApp, C1972a c1972a) {
        C1973b c1973bM5299i;
        if (c1972a == null || c1972a.f4886q || (c1973bM5299i = c1972a.m5299i()) == null) {
            return;
        }
        k kVar = new k(c1973bM5299i, c1972a, iApp);
        Runnable runnable = this.f5107e;
        if (runnable != null) {
            this.f5108f = true;
            MessageHandler.removeCallbacks(runnable);
        }
        MessageHandler.postDelayed(kVar, 100L);
    }

    /* JADX INFO: renamed from: a */
    public void m5536a(IWebview iWebview, IApp iApp, boolean z, C1972a c1972a, int i2, C1973b c1973b, int i3, int i4) {
        l lVar = new l(c1972a, z, c1973b, iWebview, iApp, i3, i4, i2);
        this.f5107e = lVar;
        MessageHandler.postDelayed(lVar, 100L);
    }

    /* JADX WARN: Removed duplicated region for block: B:104:0x024a  */
    /* JADX WARN: Removed duplicated region for block: B:105:0x0254  */
    /* JADX WARN: Removed duplicated region for block: B:108:0x028f  */
    /* JADX WARN: Removed duplicated region for block: B:115:0x02ce  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x032f  */
    /* JADX WARN: Removed duplicated region for block: B:183:0x0405 A[LOOP:0: B:181:0x03ff->B:183:0x0405, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:187:0x0422  */
    /* JADX WARN: Removed duplicated region for block: B:189:0x0429  */
    /* JADX WARN: Removed duplicated region for block: B:198:0x047c  */
    /* JADX WARN: Removed duplicated region for block: B:230:0x0516  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00b0  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00b8  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x00c9  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0112  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x011c  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x013a  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0143  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x01b3  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x01bc  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x01c4  */
    /* JADX WARN: Removed duplicated region for block: B:98:0x020b  */
    /* JADX WARN: Removed duplicated region for block: B:99:0x0224  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    C1973b m5531a(int i2, IApp iApp, C1972a c1972a, C1973b c1973b, IEventCallback iEventCallback, Object[] objArr, IDCloudWebviewClientListener iDCloudWebviewClientListener) {
        C1973b c1973b2;
        int i3;
        int i4;
        C1973b c1973b3;
        boolean z;
        ViewOptions viewOptionsObtainFrameOptions;
        ViewRect viewRectObtainFrameOptions;
        int i5;
        int i6;
        String strObtainAppId;
        int i7;
        String str;
        JSONObject jSONObject;
        String str2;
        boolean z2;
        AdaWebview c1976e;
        JSONObject jSONObject2;
        String str3;
        int i8;
        int i9;
        JSONObject jSONObjectOptJSONObject;
        String string;
        String strObtainConfigProperty;
        Iterator<String> itKeys;
        String strOptString;
        TestUtil.record("createFrameView", "createFrameView");
        String strValueOf = String.valueOf(objArr[0]);
        Logger.m5244d(Logger.LAYOUT_TAG, "WindowMgr createWindow");
        int i10 = iApp.getInt(0);
        int i11 = iApp.getInt(1);
        if (i2 == 2) {
            c1973b2 = c1972a.f4875f;
        } else if (i2 == 4) {
            c1973b2 = c1972a.f4876g;
        } else {
            c1973b2 = i2 == 5 ? c1972a.f4874e : null;
        }
        if (c1973b2 == null) {
            i3 = i11;
            i4 = i10;
            C1973b c1973b4 = new C1973b(iApp.getActivity(), this, iApp, c1972a, i2, null);
            if (i2 == 2) {
                c1973b2 = c1973b4;
                c1972a.f4875f = c1973b2;
            } else {
                c1973b2 = c1973b4;
                if (i2 == 4) {
                    c1972a.f4876g = c1973b2;
                    C1973b c1973b5 = c1972a.f4874e;
                    if (c1973b5 != null) {
                        c1973b5.lastShowTime = c1973b2.lastShowTime + 1;
                    }
                } else {
                    if (i2 == 5) {
                        c1972a.f4874e = c1973b2;
                        c1973b3 = c1973b2;
                        z = true;
                    }
                    viewOptionsObtainFrameOptions = c1973b3.obtainFrameOptions();
                    viewOptionsObtainFrameOptions.mWebviewScale = getContext().getResources().getDisplayMetrics().density;
                    viewRectObtainFrameOptions = c1972a.obtainFrameOptions();
                    i5 = i3;
                    if (viewRectObtainFrameOptions.height <= i5) {
                        i6 = i4;
                        viewRectObtainFrameOptions.updateViewData(viewRectObtainFrameOptions.mJsonViewOption, i6, i5);
                    } else {
                        i6 = i4;
                    }
                    viewOptionsObtainFrameOptions.setParentViewRect(viewRectObtainFrameOptions);
                    viewOptionsObtainFrameOptions.popGesture = iApp.getPopGesture();
                    if (objArr.length <= 1) {
                        JSONObject jSONObject3 = (JSONObject) objArr[1];
                        viewOptionsObtainFrameOptions.updateViewData(jSONObject3);
                        if (jSONObject3 != null) {
                            if (jSONObject3.has(AbsoluteConst.JSON_KEY_RENDER)) {
                                strObtainAppId = "";
                                c1973b3.setNeedRender(PdrUtil.isEquals(jSONObject3.optString(AbsoluteConst.JSON_KEY_RENDER, "onscreen"), "always"));
                            } else {
                                strObtainAppId = "";
                            }
                            if (jSONObject3.has("name")) {
                                strOptString = jSONObject3.optString("name");
                            } else if (jSONObject3.has("id")) {
                                strOptString = jSONObject3.optString("id");
                            }
                            i7 = 2;
                            if (objArr.length > 2) {
                                strObtainAppId = (String) objArr[2];
                            }
                            str = strOptString;
                            jSONObject = jSONObject3;
                        } else {
                            strObtainAppId = "";
                        }
                        strOptString = strObtainAppId;
                        i7 = 2;
                        if (objArr.length > 2) {
                        }
                        str = strOptString;
                        jSONObject = jSONObject3;
                    } else {
                        strObtainAppId = "";
                        i7 = 2;
                        viewOptionsObtainFrameOptions.width = i6;
                        viewOptionsObtainFrameOptions.height = i5;
                        str = strObtainAppId;
                        jSONObject = null;
                    }
                    if (i2 == i7 && TextUtils.isEmpty(strObtainAppId)) {
                        strObtainAppId = iApp.obtainAppId();
                    }
                    str2 = strObtainAppId;
                    if (c1973b3.obtainWebView() == null) {
                        c1976e = (AdaWebview) c1973b3.obtainWebView();
                        z2 = z;
                    } else {
                        JSONObject jSONObject4 = viewOptionsObtainFrameOptions.mUniNViewJson;
                        z2 = z;
                        if (jSONObject4 != null && jSONObject4.has("path")) {
                            String strOptString2 = viewOptionsObtainFrameOptions.mUniNViewJson.optString("path");
                            if (!TextUtils.isEmpty(strOptString2) && !strOptString2.endsWith(".js") && !strOptString2.contains(".js?")) {
                                strOptString2 = strOptString2 + ".js";
                            }
                            c1976e = new C1975d(iApp.getActivity(), c1973b3, strOptString2, str2, viewOptionsObtainFrameOptions.mUniNViewJson, false);
                        } else if (iDCloudWebviewClientListener != null) {
                            c1976e = new C1976e(iApp.getActivity(), this, c1973b3, iDCloudWebviewClientListener);
                        } else {
                            c1976e = new C1976e(iApp.getActivity(), this, c1973b3);
                        }
                    }
                    c1976e.setOriginalUrl(strValueOf);
                    if (!TextUtils.isEmpty(str2)) {
                        c1976e.initWebviewUUID(str2);
                    }
                    if (BaseInfo.isUniAppAppid(iApp)) {
                        c1976e.setIWebViewFocusable(false);
                    }
                    jSONObject2 = viewOptionsObtainFrameOptions.mPullToRefresh;
                    if (jSONObject2 != null) {
                        c1976e.setWebViewEvent(AbsoluteConst.PULL_DOWN_REFRESH, jSONObject2);
                    }
                    Logger.m5246e("createWindow before _url=" + strValueOf);
                    if (iApp.manifestBeParsed() && ((i2 != 2 || !m5526a(iApp)) && i2 != 5)) {
                        Logger.m5246e("createWindow not manifestBeParsed");
                        return c1973b3;
                    }
                    Logger.m5246e("createWindow after _url=" + strValueOf);
                    if (c1973b3.getFrameType() != 2) {
                        viewOptionsObtainFrameOptions.isStatusbar = Boolean.valueOf(iApp.obtainConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_LAUNCH_ISSTATUS)).booleanValue();
                        viewOptionsObtainFrameOptions.mStatusbarColor = iApp.obtainConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_LAUNCH_STATUSBAR_COLOR);
                    } else if (c1973b3.getFrameType() == 4) {
                        viewOptionsObtainFrameOptions.isStatusbar = Boolean.valueOf(iApp.obtainConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_SECOND_ISATATUS)).booleanValue();
                        viewOptionsObtainFrameOptions.mStatusbarColor = iApp.obtainConfigProperty(AbsoluteConst.JSONKEY_STATUSBAR_SECOND_STATUSBAR_COLOR);
                    }
                    m5522a(c1973b3, objArr);
                    if (viewOptionsObtainFrameOptions.mUseHardwave) {
                        c1976e.obtainWindowView().setLayerType(1, null);
                    } else {
                        c1976e.obtainWindowView().setLayerType(0, null);
                    }
                    c1976e.setWebViewCacheMode(viewOptionsObtainFrameOptions.mCacheMode);
                    c1976e.init();
                    c1973b3.addFrameViewListener(iEventCallback);
                    c1973b3.setFrameOptions_Birth(ViewOptions.createViewOptionsData(viewOptionsObtainFrameOptions, c1972a.obtainFrameOptions()));
                    AdaWebViewParent adaWebViewParentObtainWebviewParent = c1973b3.obtainWebviewParent();
                    c1976e.setWebviewProperty(AbsoluteConst.JSON_KEY_BLOCK_NETWORK_IMAGE, JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_BLOCK_NETWORK_IMAGE));
                    c1976e.setWebviewProperty(AbsoluteConst.JSON_KEY_SHAREABLE, JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_SHAREABLE));
                    if (jSONObject != null) {
                        c1973b3.obtainMainView().setVisibility(jSONObject.optBoolean("visible", true) ? 0 : 8);
                    }
                    c1976e.setWebviewProperty("injection", JSONUtil.getString(jSONObject, "injection"));
                    c1976e.setWebviewProperty(AbsoluteConst.JSON_KEY_VIDEO_FULL_SCREEN, JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_VIDEO_FULL_SCREEN));
                    str3 = str;
                    if (c1973b3.getFrameType() != 2) {
                        viewOptionsObtainFrameOptions.setTitleNView(c1973b3.obtainApp().obtainThridInfo(IApp.ConfigProperty.ThridInfo.TitleNViewJsonData), c1976e);
                        JSONObject jSONObjectObtainThridInfo = c1973b3.obtainApp().obtainThridInfo(IApp.ConfigProperty.ThridInfo.LaunchWebviewJsonData);
                        if (jSONObjectObtainThridInfo != null) {
                            viewOptionsObtainFrameOptions.setBackButtonAutoControl(jSONObjectObtainThridInfo);
                            JSONObject jSONObjectOptJSONObject2 = jSONObjectObtainThridInfo.has(IApp.ConfigProperty.CONFIG_ADDITIONAL_HTTPHEADERS) ? jSONObjectObtainThridInfo.optJSONObject(IApp.ConfigProperty.CONFIG_ADDITIONAL_HTTPHEADERS) : null;
                            string = JSONUtil.getString(jSONObjectObtainThridInfo, "bounce");
                            if (!"vertical".equalsIgnoreCase(string) && !Constants.Value.HORIZONTAL.equalsIgnoreCase(string) && !"all".equalsIgnoreCase(string)) {
                                viewOptionsObtainFrameOptions.mBounce = false;
                            } else {
                                viewOptionsObtainFrameOptions.mBounce = true;
                            }
                            viewOptionsObtainFrameOptions.historyBack = jSONObjectObtainThridInfo.optString(AbsoluteConst.JSON_KEY_HISTORYBACK, viewOptionsObtainFrameOptions.historyBack);
                            i8 = i5;
                            i9 = i6;
                            jSONObjectOptJSONObject = jSONObjectOptJSONObject2;
                        } else {
                            i8 = i5;
                            i9 = i6;
                            string = "none";
                            jSONObjectOptJSONObject = null;
                        }
                    } else {
                        i8 = i5;
                        i9 = i6;
                        if (c1973b3.getFrameType() == 4) {
                            JSONObject jSONObjectObtainThridInfo2 = c1973b3.obtainApp().obtainThridInfo(IApp.ConfigProperty.ThridInfo.SecondWebviewJsonData);
                            if (jSONObjectObtainThridInfo2 != null) {
                                if (jSONObjectObtainThridInfo2.has("titleNView")) {
                                    viewOptionsObtainFrameOptions.setTitleNView(JSONUtil.getJSONObject(jSONObjectObtainThridInfo2, "titleNView"), c1976e);
                                } else if (jSONObjectObtainThridInfo2.has("navigationbar")) {
                                    viewOptionsObtainFrameOptions.setTitleNView(JSONUtil.getJSONObject(jSONObjectObtainThridInfo2, "navigationbar"), c1976e);
                                }
                                viewOptionsObtainFrameOptions.setBackButtonAutoControl(jSONObjectObtainThridInfo2);
                                jSONObjectOptJSONObject = jSONObjectObtainThridInfo2.has(IApp.ConfigProperty.CONFIG_ADDITIONAL_HTTPHEADERS) ? jSONObjectObtainThridInfo2.optJSONObject(IApp.ConfigProperty.CONFIG_ADDITIONAL_HTTPHEADERS) : null;
                                string = JSONUtil.getString(jSONObjectObtainThridInfo2, "bounce");
                                if (!"vertical".equalsIgnoreCase(string) && !Constants.Value.HORIZONTAL.equalsIgnoreCase(string) && !"all".equalsIgnoreCase(string)) {
                                    viewOptionsObtainFrameOptions.mBounce = false;
                                } else {
                                    viewOptionsObtainFrameOptions.mBounce = true;
                                }
                                viewOptionsObtainFrameOptions.historyBack = jSONObjectObtainThridInfo2.optString(AbsoluteConst.JSON_KEY_HISTORYBACK, viewOptionsObtainFrameOptions.historyBack);
                            } else {
                                string = "none";
                                jSONObjectOptJSONObject = null;
                            }
                        } else {
                            if (jSONObject.has("titleNView")) {
                                viewOptionsObtainFrameOptions.setTitleNView(JSONUtil.getJSONObject(jSONObject, "titleNView"), c1976e);
                            } else if (jSONObject.has("navigationbar")) {
                                viewOptionsObtainFrameOptions.setTitleNView(JSONUtil.getJSONObject(jSONObject, "navigationbar"), c1976e);
                            }
                            jSONObjectOptJSONObject = jSONObject.has(IApp.ConfigProperty.CONFIG_ADDITIONAL_HTTPHEADERS) ? jSONObject.optJSONObject(IApp.ConfigProperty.CONFIG_ADDITIONAL_HTTPHEADERS) : null;
                            viewOptionsObtainFrameOptions.setBackButtonAutoControl(jSONObject);
                            string = JSONUtil.getString(jSONObject, "bounce");
                            if (!"vertical".equalsIgnoreCase(string) && !Constants.Value.HORIZONTAL.equalsIgnoreCase(string) && !"all".equalsIgnoreCase(string)) {
                                viewOptionsObtainFrameOptions.mBounce = false;
                            } else {
                                viewOptionsObtainFrameOptions.mBounce = true;
                            }
                        }
                    }
                    if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.length() > 0) {
                        itKeys = jSONObjectOptJSONObject.keys();
                        HashMap<String, String> map = new HashMap<>(jSONObjectOptJSONObject.length());
                        while (itKeys.hasNext()) {
                            String next = itKeys.next();
                            map.put(next, jSONObjectOptJSONObject.optString(next));
                        }
                        c1976e.setLoadURLHeads(strValueOf, map);
                    }
                    c1976e.setWebviewProperty("bounce", string);
                    c1973b3.m5320a(viewOptionsObtainFrameOptions, c1973b3, adaWebViewParentObtainWebviewParent, c1976e);
                    if (!viewOptionsObtainFrameOptions.hasBackground()) {
                        m5520a(c1973b3, false);
                    } else {
                        View viewObtainMainView = c1973b3.obtainMainView();
                        int i12 = viewOptionsObtainFrameOptions.width;
                        if (i12 == i9) {
                            i12 = -1;
                        }
                        int i13 = viewOptionsObtainFrameOptions.height;
                        if (i13 == i8) {
                            i13 = -1;
                        }
                        AdaFrameItem.LayoutParamsUtil.setViewLayoutParams(viewObtainMainView, viewOptionsObtainFrameOptions.left, viewOptionsObtainFrameOptions.top, i12, i13);
                        c1973b3.addFrameItem(c1973b3.obtainWebviewParent(), new ViewGroup.LayoutParams(-1, -1));
                    }
                    m5517a(c1973b3, iApp);
                    m5519a(c1973b3, c1973b);
                    SubNViewsUtil.initFrameSubNViews(c1973b3);
                    Logger.m5244d("winmgr", "createWindow end !");
                    TestUtil.print("createFrameView", "createFrameView耗时：");
                    strObtainConfigProperty = iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_TARGET);
                    if (m5525a(i2, str3, strObtainConfigProperty, z2)) {
                        return c1973b3;
                    }
                    String strObtainAppId2 = iApp.obtainAppId();
                    if (BaseInfo.isWap2AppAppid(strObtainAppId2) && PdrUtil.isNetPath(strValueOf)) {
                        this.f5105c = AbsoluteConst.EVENTS_RENDERING;
                    } else {
                        this.f5105c = AbsoluteConst.EVENTS_LOADED;
                    }
                    String strObtainConfigProperty2 = iApp.obtainConfigProperty("event");
                    if (!TextUtils.isEmpty(strObtainConfigProperty2)) {
                        this.f5105c = strObtainConfigProperty2;
                    }
                    String strObtainConfigProperty3 = iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_AUTOCLOSE);
                    boolean z3 = BaseInfo.isWap2AppAppid(strObtainAppId2) && Boolean.parseBoolean(iApp.obtainConfigProperty("w2a_autoclose"));
                    boolean z4 = Boolean.parseBoolean(strObtainConfigProperty3) || z3;
                    int i14 = z3 ? Integer.parseInt(iApp.obtainConfigProperty("w2a_delay")) : Integer.parseInt(iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_DELAY));
                    boolean zStartsWith = strObtainConfigProperty.startsWith("id:");
                    if (zStartsWith && !strObtainConfigProperty.equals("id:*")) {
                        c1973b3.addFrameViewListener(new a(c1973b3, iApp, c1972a));
                    }
                    C1973b c1973b6 = c1973b3;
                    c1976e.addStateListener(new b(iApp, c1973b3, z4, zStartsWith, strValueOf, c1976e, c1972a, i14));
                    return c1973b6;
                }
            }
        } else {
            i3 = i11;
            i4 = i10;
            if (i2 == 2 && m5526a(iApp)) {
                return c1973b2;
            }
        }
        c1973b3 = c1973b2;
        z = false;
        viewOptionsObtainFrameOptions = c1973b3.obtainFrameOptions();
        viewOptionsObtainFrameOptions.mWebviewScale = getContext().getResources().getDisplayMetrics().density;
        viewRectObtainFrameOptions = c1972a.obtainFrameOptions();
        i5 = i3;
        if (viewRectObtainFrameOptions.height <= i5) {
        }
        viewOptionsObtainFrameOptions.setParentViewRect(viewRectObtainFrameOptions);
        viewOptionsObtainFrameOptions.popGesture = iApp.getPopGesture();
        if (objArr.length <= 1) {
        }
        if (i2 == i7) {
            strObtainAppId = iApp.obtainAppId();
        }
        str2 = strObtainAppId;
        if (c1973b3.obtainWebView() == null) {
        }
        c1976e.setOriginalUrl(strValueOf);
        if (!TextUtils.isEmpty(str2)) {
        }
        if (BaseInfo.isUniAppAppid(iApp)) {
        }
        jSONObject2 = viewOptionsObtainFrameOptions.mPullToRefresh;
        if (jSONObject2 != null) {
        }
        Logger.m5246e("createWindow before _url=" + strValueOf);
        if (iApp.manifestBeParsed()) {
        }
        Logger.m5246e("createWindow after _url=" + strValueOf);
        if (c1973b3.getFrameType() != 2) {
        }
        m5522a(c1973b3, objArr);
        if (viewOptionsObtainFrameOptions.mUseHardwave) {
        }
        c1976e.setWebViewCacheMode(viewOptionsObtainFrameOptions.mCacheMode);
        c1976e.init();
        c1973b3.addFrameViewListener(iEventCallback);
        c1973b3.setFrameOptions_Birth(ViewOptions.createViewOptionsData(viewOptionsObtainFrameOptions, c1972a.obtainFrameOptions()));
        AdaWebViewParent adaWebViewParentObtainWebviewParent2 = c1973b3.obtainWebviewParent();
        c1976e.setWebviewProperty(AbsoluteConst.JSON_KEY_BLOCK_NETWORK_IMAGE, JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_BLOCK_NETWORK_IMAGE));
        c1976e.setWebviewProperty(AbsoluteConst.JSON_KEY_SHAREABLE, JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_SHAREABLE));
        if (jSONObject != null) {
        }
        c1976e.setWebviewProperty("injection", JSONUtil.getString(jSONObject, "injection"));
        c1976e.setWebviewProperty(AbsoluteConst.JSON_KEY_VIDEO_FULL_SCREEN, JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_VIDEO_FULL_SCREEN));
        str3 = str;
        if (c1973b3.getFrameType() != 2) {
        }
        if (jSONObjectOptJSONObject != null) {
            itKeys = jSONObjectOptJSONObject.keys();
            HashMap<String, String> map2 = new HashMap<>(jSONObjectOptJSONObject.length());
            while (itKeys.hasNext()) {
            }
            c1976e.setLoadURLHeads(strValueOf, map2);
        }
        c1976e.setWebviewProperty("bounce", string);
        c1973b3.m5320a(viewOptionsObtainFrameOptions, c1973b3, adaWebViewParentObtainWebviewParent2, c1976e);
        if (!viewOptionsObtainFrameOptions.hasBackground()) {
        }
        m5517a(c1973b3, iApp);
        m5519a(c1973b3, c1973b);
        SubNViewsUtil.initFrameSubNViews(c1973b3);
        Logger.m5244d("winmgr", "createWindow end !");
        TestUtil.print("createFrameView", "createFrameView耗时：");
        strObtainConfigProperty = iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_TARGET);
        if (m5525a(i2, str3, strObtainConfigProperty, z2)) {
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5520a(C1973b c1973b, boolean z) {
        int i2 = c1973b.obtainApp().getInt(0);
        int i3 = c1973b.obtainApp().getInt(1);
        AdaWebViewParent adaWebViewParentObtainWebviewParent = c1973b.obtainWebviewParent();
        ViewOptions viewOptionsObtainFrameOptions = c1973b.obtainFrameOptions();
        ViewOptions viewOptionsObtainFrameOptions2 = adaWebViewParentObtainWebviewParent.obtainFrameOptions();
        C1972a c1972a = (C1972a) c1973b.obtainWebAppRootView();
        ViewOptions viewOptionsObtainFrameOptions3 = c1972a.obtainFrameOptions();
        viewOptionsObtainFrameOptions2.setParentViewRect(viewOptionsObtainFrameOptions3);
        viewOptionsObtainFrameOptions2.updateViewData(viewOptionsObtainFrameOptions);
        viewOptionsObtainFrameOptions.left = 0;
        viewOptionsObtainFrameOptions.top = 0;
        viewOptionsObtainFrameOptions.anim_top = 0;
        viewOptionsObtainFrameOptions.anim_left = 0;
        ViewHelper.setY(c1973b.obtainMainView(), 0.0f);
        ViewHelper.setX(c1973b.obtainMainView(), 0.0f);
        viewOptionsObtainFrameOptions.width = i2;
        viewOptionsObtainFrameOptions.height = i3;
        int i4 = viewOptionsObtainFrameOptions2.left;
        int i5 = viewOptionsObtainFrameOptions2.top;
        int i6 = viewOptionsObtainFrameOptions2.width;
        int i7 = viewOptionsObtainFrameOptions2.height;
        adaWebViewParentObtainWebviewParent.setFrameOptions_Birth(ViewOptions.createViewOptionsData(viewOptionsObtainFrameOptions2, viewOptionsObtainFrameOptions3, viewOptionsObtainFrameOptions2));
        viewOptionsObtainFrameOptions2.allowUpdate = false;
        viewOptionsObtainFrameOptions2.maskColor = viewOptionsObtainFrameOptions.maskColor;
        adaWebViewParentObtainWebviewParent.mNeedOrientationUpdate = true;
        viewOptionsObtainFrameOptions.checkValueIsPercentage("left", -1, -1, false, true);
        viewOptionsObtainFrameOptions.checkValueIsPercentage("top", -1, -1, false, true);
        viewOptionsObtainFrameOptions.checkValueIsPercentage("width", -1, -1, false, true);
        viewOptionsObtainFrameOptions.checkValueIsPercentage("height", -1, -1, false, true);
        if (m5524a(i4, i5, i6, i7, c1972a.obtainFrameOptions().width, c1972a.obtainFrameOptions().height)) {
            Logger.m5244d("winmgr", "createWindow use LayoutParams.MATCH_PARENT !");
            c1973b.addFrameItem(c1973b.obtainWebviewParent(), new ViewGroup.LayoutParams(-1, -1));
            return;
        }
        c1973b.addFrameItem(c1973b.obtainWebviewParent(), AdaFrameItem.LayoutParamsUtil.createLayoutParams(i4, i5, i6, i7));
        if (z) {
            c1973b.m5319a(i2, i3);
            return;
        }
        int i8 = i4 + i6;
        if (i8 > i2 || i5 + i7 > i3) {
            StringBuilder sb = new StringBuilder("updateLayoutParams allW=");
            sb.append(i8);
            sb.append(";pdrW=");
            sb.append(i2);
            sb.append(";pdrH=");
            sb.append(i3);
            sb.append(";allH=");
            int i9 = i5 + i7;
            sb.append(i9);
            Logger.m5244d("winmgr", sb.toString());
            c1973b.m5319a(Math.max(i8, i2), Math.max(i9, i3));
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m5525a(int i2, String str, String str2, boolean z) {
        return (TextUtils.isEmpty(str2) || !str2.startsWith("id:") || PdrUtil.isEmpty(str)) ? i2 == 4 ? !TextUtils.isEmpty(str2) && str2.equals("second") : i2 == 5 && z : str2.substring(3).equals(str);
    }

    /* JADX INFO: renamed from: a */
    private void m5517a(AdaFrameItem adaFrameItem, IApp iApp) {
        int statusHeight;
        int iStringToColor;
        ViewOptions viewOptionsObtainFrameOptions = adaFrameItem.obtainFrameOptions();
        if (viewOptionsObtainFrameOptions.isStatusbar) {
            if ((PdrUtil.isEmpty(viewOptionsObtainFrameOptions.mStatusbarColor) || iApp.obtainStatusBarMgr().isImmersive) && -1 != (statusHeight = DeviceInfo.getStatusHeight(adaFrameItem.getContext()))) {
                int iHashCode = adaFrameItem.hashCode();
                int statusBarDefaultColor = iApp.obtainStatusBarMgr().getStatusBarDefaultColor();
                if (!PdrUtil.isEmpty(viewOptionsObtainFrameOptions.mStatusbarColor)) {
                    try {
                        iStringToColor = Color.parseColor(viewOptionsObtainFrameOptions.mStatusbarColor);
                    } catch (Exception unused) {
                        iStringToColor = PdrUtil.stringToColor(viewOptionsObtainFrameOptions.mStatusbarColor);
                    }
                    if (PdrUtil.checkStatusbarColor(iStringToColor)) {
                        statusBarDefaultColor = iStringToColor;
                    }
                }
                ViewGroup viewGroup = (ViewGroup) adaFrameItem.obtainMainView();
                if (viewGroup.findViewById(iHashCode) == null && viewOptionsObtainFrameOptions.height != 0) {
                    StatusBarView statusBarView = new StatusBarView(adaFrameItem.getContext());
                    statusBarView.setStatusBarHeight(statusHeight);
                    statusBarView.setBackgroundColor(statusBarDefaultColor);
                    statusBarView.setId(iHashCode);
                    ViewGroup viewGroup2 = (ViewGroup) ((AdaFrameView) adaFrameItem).obtainWebviewParent().obtainMainView();
                    if (viewOptionsObtainFrameOptions.isStatusbarDodifyHeight) {
                        viewGroup.getLayoutParams().height = viewOptionsObtainFrameOptions.height + DeviceInfo.sStatusBarHeight;
                        viewGroup.addView(statusBarView);
                    } else {
                        viewGroup.addView(statusBarView);
                    }
                    JSONObject jSONObject = viewOptionsObtainFrameOptions.titleNView;
                    if (jSONObject == null || !TitleNViewUtil.isTitleTypeForDef(jSONObject)) {
                        viewGroup2.post(new c(adaFrameItem));
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private C1973b m5511a() {
        C1972a c1972aM5527b = m5527b();
        if (c1972aM5527b != null) {
            return c1972aM5527b.m5299i();
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public void m5537a(C1973b c1973b) {
        c1973b.m5318a(C1973b.f4936e);
        c1973b.m5340q();
        c1973b.f4949p.m5285b(c1973b);
        if (c1973b.m5329f()) {
            processEvent(IMgr.MgrType.WindowMgr, 28, c1973b.f4940g);
            c1973b.f4940g = null;
        }
        c1973b.m5342s();
        c1973b.m5333j();
        c1973b.f4947n = false;
        c1973b.f4946m = false;
        c1973b.inStack = false;
    }

    /* JADX WARN: Removed duplicated region for block: B:15:0x006d A[PHI: r1
      0x006d: PHI (r1v17 java.lang.String) = 
      (r1v16 java.lang.String)
      (r1v16 java.lang.String)
      (r1v16 java.lang.String)
      (r1v18 java.lang.String)
      (r1v18 java.lang.String)
     binds: [B:19:0x0089, B:21:0x008f, B:26:0x00a0, B:8:0x0053, B:13:0x0065] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00c6  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00ca  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x00d2  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m5522a(C1973b c1973b, Object[] objArr) {
        JSONObject jSONObject;
        String strValueOf;
        JSONObject jSONObject2;
        JSONObject jSONObject3;
        boolean z = c1973b.obtainApp().obtainStatusBarMgr().isImmersive;
        if (c1973b.getFrameType() == 2) {
            jSONObject = c1973b.obtainApp().obtainThridInfo(IApp.ConfigProperty.ThridInfo.TitleNViewJsonData);
            strValueOf = String.valueOf(c1973b.obtainWebView().obtainWindowView().hashCode());
        } else if (c1973b.getFrameType() == 4) {
            strValueOf = String.valueOf(c1973b.obtainWebView().obtainWindowView().hashCode());
            JSONObject jSONObjectObtainThridInfo = c1973b.obtainApp().obtainThridInfo(IApp.ConfigProperty.ThridInfo.SecondWebviewJsonData);
            if (jSONObjectObtainThridInfo == null) {
                jSONObject = null;
            } else if (jSONObjectObtainThridInfo.has("titleNView")) {
                jSONObject = JSONUtil.getJSONObject(jSONObjectObtainThridInfo, "titleNView");
            } else if (jSONObjectObtainThridInfo.has("navigationbar")) {
                jSONObject = JSONUtil.getJSONObject(jSONObjectObtainThridInfo, "navigationbar");
            }
        } else if (c1973b.getFrameType() == 5) {
            strValueOf = String.valueOf(c1973b.obtainWebView().obtainWindowView().hashCode());
            if (objArr.length > 1 && (jSONObject3 = (JSONObject) objArr[1]) != null) {
                if (jSONObject3.has("titleNView")) {
                    jSONObject = JSONUtil.getJSONObject(jSONObject3, "titleNView");
                } else if (jSONObject3.has("navigationbar")) {
                    jSONObject = JSONUtil.getJSONObject(jSONObject3, "navigationbar");
                }
            }
        } else if (objArr.length > 1) {
            JSONObject jSONObject4 = (JSONObject) objArr[1];
            if (jSONObject4 != null) {
                if (jSONObject4.has("titleNView")) {
                    jSONObject2 = JSONUtil.getJSONObject(jSONObject4, "titleNView");
                } else if (jSONObject4.has("navigationbar")) {
                    jSONObject2 = JSONUtil.getJSONObject(jSONObject4, "navigationbar");
                }
                if (objArr.length <= 2) {
                }
            } else {
                jSONObject2 = null;
                if (objArr.length <= 2) {
                    JSONObject jSONObject5 = jSONObject2;
                    strValueOf = (String) objArr[2];
                    jSONObject = jSONObject5;
                } else {
                    jSONObject = jSONObject2;
                    strValueOf = null;
                }
            }
        } else {
            jSONObject = null;
            strValueOf = null;
        }
        m5521a(c1973b, z, jSONObject, strValueOf);
    }

    /* JADX WARN: Removed duplicated region for block: B:32:0x007a  */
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
    private void m5521a(C1973b c1973b, boolean z, JSONObject jSONObject, String str) {
        String strChangeColorAlpha;
        String str2;
        String str3;
        String str4;
        if (jSONObject == null || TextUtils.isEmpty(str)) {
            return;
        }
        try {
            if ((!jSONObject.has("backgroundcolor") || TextUtils.isEmpty(jSONObject.optString("backgroundcolor"))) && (!jSONObject.has("backgroundColor") || TextUtils.isEmpty(jSONObject.optString("backgroundColor")))) {
                jSONObject.remove("backgroundcolor");
                jSONObject.put("backgroundColor", "#F8F8F8");
            }
        } catch (JSONException e2) {
            e2.printStackTrace();
        }
        String strOptString = jSONObject.optString("backgroundColor");
        if (TextUtils.isEmpty(strOptString)) {
            strOptString = jSONObject.optString("backgroundcolor");
        }
        String str5 = strOptString;
        boolean zEquals = Constant.TRANSPARENT.equals(jSONObject.optString("type"));
        String str6 = AbsoluteConst.JSON_VALUE_POSITION_ABSOLUTE;
        if (zEquals) {
            if (TextUtils.isEmpty(str5)) {
                strChangeColorAlpha = str5;
            } else {
                try {
                    strChangeColorAlpha = TitleNViewUtil.changeColorAlpha(str5, 0.0f);
                } catch (Exception e3) {
                    e3.printStackTrace();
                    strChangeColorAlpha = str5;
                }
            }
        } else if (!"float".equals(jSONObject.optString("type"))) {
            strChangeColorAlpha = TitleNViewUtil.changeColorAlpha(str5, 1.0f);
            str6 = "dock";
        }
        int statusHeight = DeviceInfo.getStatusHeight(c1973b.getContext());
        int scale = (!z || c1973b.obtainFrameOptions().isStatusbar || -1 == statusHeight) ? 0 : (int) (statusHeight / c1973b.obtainWebView().getScale());
        JSONObject jSONObjectObtainThridInfo = c1973b.obtainApp().obtainThridInfo(IApp.ConfigProperty.ThridInfo.SecondWebviewJsonData);
        if (2 == c1973b.getFrameType() && jSONObjectObtainThridInfo != null && "parent".equals(jSONObjectObtainThridInfo.optString("mode"))) {
            scale = 0;
        }
        JSONArray jSONArrayOptJSONArray = jSONObject.has("tags") ? jSONObject.optJSONArray("tags") : null;
        C1983l c1983l = c1973b.mWindowMgr;
        IMgr.MgrType mgrType = IMgr.MgrType.FeatureMgr;
        Object[] objArr = new Object[4];
        objArr[0] = c1973b.obtainWebView();
        objArr[1] = "nativeobj";
        objArr[2] = "View";
        Object[] objArr2 = new Object[7];
        objArr2[0] = c1973b;
        objArr2[1] = c1973b.obtainWebView();
        objArr2[2] = str;
        objArr2[3] = str;
        StringBuilder sb = new StringBuilder("{'top':'0px','left':'0px','height':'44px','width':'100%',");
        String str7 = "";
        if (scale > 0) {
            str2 = "'statusbar':{'background':'" + strChangeColorAlpha + "','backgroundnoalpha':'" + str5 + "'},";
        } else {
            str2 = "";
        }
        sb.append(str2);
        if (jSONObject.has("blurEffect")) {
            str3 = "'blurEffect':'" + jSONObject.optString("blurEffect") + "',";
        } else {
            str3 = "";
        }
        sb.append(str3);
        sb.append("'backgroundColor':'");
        sb.append(strChangeColorAlpha);
        sb.append("','position':'");
        sb.append(str6);
        sb.append("','dock':'top'");
        if (jSONObject.has(Constants.Name.BACKGROUND_IMAGE)) {
            str4 = ",'backgroundImage':'" + jSONObject.optString(Constants.Name.BACKGROUND_IMAGE) + "'";
        } else {
            str4 = "";
        }
        sb.append(str4);
        if (jSONObject.has("redDotColor")) {
            str7 = ",'redDotColor':'" + jSONObject.optString("redDotColor") + "'";
        }
        sb.append(str7);
        sb.append(Operators.BLOCK_END_STR);
        objArr2[4] = JSONUtil.createJSONObject(sb.toString());
        objArr2[5] = jSONArrayOptJSONArray;
        objArr2[6] = AbsoluteConst.NATIVE_TITLE_N_VIEW;
        objArr[3] = objArr2;
        c1983l.processEvent(mgrType, 10, objArr);
    }

    /* JADX WARN: Removed duplicated region for block: B:62:0x00ea  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x00f9  */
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
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m5519a(C1973b c1973b, C1973b c1973b2) {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String strOptString;
        String strOptString2;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        String strOptString3;
        String strChangeColorAlpha;
        String strOptString4;
        Object obj;
        String string;
        if (c1973b.obtainFrameOptions().titleNView != null) {
            JSONObject jSONObject = c1973b.obtainFrameOptions().titleNView;
            String titleNViewId = TitleNViewUtil.getTitleNViewId(c1973b);
            String str11 = Operators.SPACE_STR;
            if (jSONObject == null || TextUtils.isEmpty(titleNViewId)) {
                str = "";
                str2 = "";
                str3 = str2;
                str4 = str3;
                str5 = str4;
                strOptString = str5;
                strOptString2 = strOptString;
                str6 = Operators.SPACE_STR;
                str7 = null;
                str8 = null;
                str9 = null;
                str10 = strOptString2;
            } else {
                try {
                    if ((!jSONObject.has("titletext") || jSONObject.getString("titletext") == null || Constants.Name.UNDEFINED.equals(jSONObject.getString("titletext"))) && (!jSONObject.has("titleText") || jSONObject.getString("titleText") == null || Constants.Name.UNDEFINED.equals(jSONObject.getString("titleText")))) {
                        jSONObject.remove("titletext");
                    }
                    if ((!jSONObject.has("titlecolor") || TextUtils.isEmpty(jSONObject.optString("titlecolor"))) && (!jSONObject.has("titleColor") || TextUtils.isEmpty(jSONObject.optString("titleColor")))) {
                        jSONObject.remove("titlecolor");
                        jSONObject.put("titleColor", AMapUtil.HtmlBlack);
                    }
                    if ((!jSONObject.has("titlesize") || TextUtils.isEmpty(jSONObject.optString("titlesize"))) && (!jSONObject.has("titleSize") || TextUtils.isEmpty(jSONObject.optString("titleSize")))) {
                        jSONObject.remove("titlesize");
                        jSONObject.put("titleSize", "17px");
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
                if (jSONObject.has("titleText")) {
                    Object obj2 = jSONObject.get("titleText");
                    if (obj2 != null && (obj2 instanceof String)) {
                        string = obj2.toString();
                        str11 = string;
                    }
                    strOptString3 = jSONObject.optString("titleColor");
                    if (TextUtils.isEmpty(strOptString3)) {
                        strOptString3 = jSONObject.optString("titlecolor");
                    }
                    strChangeColorAlpha = strOptString3;
                    strOptString4 = jSONObject.optString("titleSize");
                    if (TextUtils.isEmpty(strOptString4)) {
                        strOptString4 = jSONObject.optString("titlesize");
                    }
                    String str12 = strOptString4;
                    if (Constant.TRANSPARENT.equals(jSONObject.optString("type")) && !TextUtils.isEmpty(strChangeColorAlpha)) {
                        try {
                            strChangeColorAlpha = TitleNViewUtil.changeColorAlpha(strChangeColorAlpha, 0.0f);
                        } catch (Exception e3) {
                            e3.printStackTrace();
                        }
                    }
                    String strOptString5 = jSONObject.optString("titleOverflow");
                    String strOptString6 = jSONObject.optString("titleAlign");
                    String strOptString7 = jSONObject.optString("titleIcon");
                    String strOptString8 = jSONObject.optString("titleIconRadius");
                    String strOptString9 = jSONObject.optString("subtitleText");
                    String strOptString10 = jSONObject.optString("subtitleColor");
                    String strOptString11 = jSONObject.optString("subtitleSize");
                    strOptString = jSONObject.optString("subtitleOverflow");
                    strOptString2 = jSONObject.optString("titleIconWidth");
                    str4 = strOptString10;
                    str5 = strOptString11;
                    str2 = strOptString8;
                    str3 = strOptString9;
                    str9 = strOptString5;
                    str8 = str12;
                    str = strOptString6;
                    str6 = str11;
                    str10 = strOptString7;
                    str7 = strChangeColorAlpha;
                } else {
                    if (jSONObject.has("titletext") && (obj = jSONObject.get("titletext")) != null && (obj instanceof String)) {
                        string = obj.toString();
                        str11 = string;
                    }
                    strOptString3 = jSONObject.optString("titleColor");
                    if (TextUtils.isEmpty(strOptString3)) {
                    }
                    strChangeColorAlpha = strOptString3;
                    strOptString4 = jSONObject.optString("titleSize");
                    if (TextUtils.isEmpty(strOptString4)) {
                    }
                    String str122 = strOptString4;
                    if (Constant.TRANSPARENT.equals(jSONObject.optString("type"))) {
                        strChangeColorAlpha = TitleNViewUtil.changeColorAlpha(strChangeColorAlpha, 0.0f);
                    }
                    String strOptString52 = jSONObject.optString("titleOverflow");
                    String strOptString62 = jSONObject.optString("titleAlign");
                    String strOptString72 = jSONObject.optString("titleIcon");
                    String strOptString82 = jSONObject.optString("titleIconRadius");
                    String strOptString92 = jSONObject.optString("subtitleText");
                    String strOptString102 = jSONObject.optString("subtitleColor");
                    String strOptString112 = jSONObject.optString("subtitleSize");
                    strOptString = jSONObject.optString("subtitleOverflow");
                    strOptString2 = jSONObject.optString("titleIconWidth");
                    str4 = strOptString102;
                    str5 = strOptString112;
                    str2 = strOptString82;
                    str3 = strOptString92;
                    str9 = strOptString52;
                    str8 = str122;
                    str = strOptString62;
                    str6 = str11;
                    str10 = strOptString72;
                    str7 = strChangeColorAlpha;
                }
            }
            C1983l c1983l = c1973b.mWindowMgr;
            IMgr.MgrType mgrType = IMgr.MgrType.FeatureMgr;
            String str13 = str5;
            c1983l.processEvent(mgrType, 1, new Object[]{c1973b.obtainWebView(), "nativeobj", AbsoluteConst.EVENTS_WEBVIEW_SHOW, JSONUtil.createJSONArray("['" + titleNViewId + "','" + titleNViewId + "']")});
            c1973b.mWindowMgr.processEvent(mgrType, 10, new Object[]{c1973b.obtainWebView(), "nativeobj", "addNativeView", new Object[]{c1973b, titleNViewId}});
            Object titleNView = TitleNViewUtil.getTitleNView(c1973b.mWindowMgr, c1973b.obtainWebView(), c1973b, titleNViewId);
            if (titleNView instanceof ITitleNView) {
                ITitleNView iTitleNView = (ITitleNView) titleNView;
                TitleNViewUtil.drawTitle(c1973b, iTitleNView, str6, str7, str8, str9, str, str10, str2, str3, str4, str13, strOptString, strOptString2);
                TitleNViewUtil.setTitleNViewPadding(iTitleNView, c1973b.obtainWebView(), c1973b.obtainFrameOptions().titleNView);
                TitleNViewUtil.setButtons(iTitleNView, c1973b.obtainFrameOptions().titleNView, c1973b2 != null ? c1973b2.obtainWebView() : null);
                TitleNViewUtil.setBackButton(iTitleNView, c1973b.obtainFrameOptions().titleNView, c1973b.getFrameType());
                if (jSONObject.optJSONObject("splitLine") != null) {
                    TitleNViewUtil.setSplitLine(iTitleNView, c1973b.obtainWebView(), null, jSONObject.optJSONObject("splitLine"), true, jSONObject.optString("type"));
                }
                TitleNViewUtil.setProgress(iTitleNView, c1973b.obtainFrameOptions().titleNView);
                TitleNViewUtil.setHomeButton(iTitleNView, c1973b.obtainFrameOptions().titleNView, c1973b.getFrameType());
                TitleNViewUtil.setCapsuleButtonStyle(iTitleNView, c1973b.obtainFrameOptions().titleNView);
                if (jSONObject.optJSONObject("searchInput") != null) {
                    TitleNViewUtil.setSearchInput(iTitleNView, c1973b.obtainFrameOptions().titleNView, c1973b2 != null ? c1973b2.obtainWebView() : null);
                }
                if (!PdrUtil.isEmpty(jSONObject.optString("backgroundRepeat")) && iTitleNView != null) {
                    iTitleNView.setBackgroundRepeat(jSONObject.optString("backgroundRepeat"));
                }
                if (jSONObject.optJSONObject("shadow") != null) {
                    TitleNViewUtil.setShadow(iTitleNView, c1973b.obtainFrameOptions().titleNView);
                }
            }
        }
    }
}
