package io.dcloud.p058h.p066c.p067b.p069b;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.View;
import androidx.core.app.NotificationCompat;
import com.facebook.common.callercontext.ContextChain;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.net.NetWork;
import io.dcloud.sdk.core.DCloudAOLManager;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import io.dcloud.sdk.core.util.Const;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import io.dcloud.sdk.core.util.RequestUtils;
import io.dcloud.sdk.poly.api.Platform;
import java.io.UnsupportedEncodingException;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Objects;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.b.b.b */
/* JADX INFO: loaded from: classes.dex */
public class C2486b implements IAdAdapter {

    /* JADX INFO: renamed from: io.dcloud.h.c.b.b.b$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a implements Application.ActivityLifecycleCallbacks {

        /* JADX INFO: renamed from: a */
        c f6412a;

        public a(c cVar) {
            this.f6412a = cVar;
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(Activity activity) {
            if (this.f6412a.getActivity() == activity) {
                this.f6412a.m6651H();
                this.f6412a.getActivity().getApplication().unregisterActivityLifecycleCallbacks(this);
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(Activity activity) {
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.b.b.b$b */
    /* JADX INFO: loaded from: classes2.dex */
    class b implements InvocationHandler {

        /* JADX INFO: renamed from: a */
        c f6414a;

        public b(c cVar) {
            this.f6414a = cVar;
        }

        @Override // java.lang.reflect.InvocationHandler
        public Object invoke(Object obj, Method method, Object[] objArr) throws Throwable {
            String strOptString;
            if (!method.getName().equals("onReceiver")) {
                if (method.getName().equals("equals")) {
                    return Boolean.valueOf(obj == objArr[0]);
                }
                return null;
            }
            if (objArr.length > 0) {
                Object obj2 = objArr[0];
                if (obj2.getClass().getName().equals("com.tencent.mm.opensdk.modelbiz.WXLaunchMiniProgram$Resp") && ((Integer) obj2.getClass().getMethod("getType", new Class[0]).invoke(obj2, new Object[0])).intValue() == 19) {
                    try {
                        JSONObject jSONObject = new JSONObject((String) obj2.getClass().getField("extMsg").get(obj2));
                        zOptBoolean = jSONObject.optBoolean("isEnded");
                        strOptString = jSONObject.optString("adpid");
                    } catch (Exception unused) {
                        strOptString = "";
                    }
                    if (strOptString.equalsIgnoreCase(this.f6414a.getDCloudId())) {
                        this.f6414a.m6649D();
                        if (this.f6414a.getVideoAdCallback() != null) {
                            if (zOptBoolean) {
                                this.f6414a.getVideoAdCallback().onVideoPlayEnd();
                            }
                            this.f6414a.getVideoAdCallback().onClose();
                        }
                    }
                }
            }
            this.f6414a.m6653K();
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.b.b.b$c */
    class c extends DCBaseAOLLoader {

        /* JADX INFO: renamed from: G */
        private Object f6416G;

        /* JADX INFO: renamed from: H */
        private String f6417H;

        /* JADX INFO: renamed from: I */
        private DialogC2485a f6418I;

        /* JADX INFO: renamed from: J */
        private Platform f6419J;

        /* JADX INFO: renamed from: K */
        private String f6420K;

        /* JADX INFO: renamed from: L */
        private Method f6421L;

        /* JADX INFO: renamed from: M */
        private Object f6422M;

        /* JADX INFO: renamed from: N */
        private long f6423N;

        /* JADX INFO: renamed from: io.dcloud.h.c.b.b.b$c$a */
        /* JADX INFO: loaded from: classes2.dex */
        class a extends HashMap<String, String> {
            a() {
                put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded;charset=utf-8");
            }
        }

        /* JADX INFO: renamed from: io.dcloud.h.c.b.b.b$c$b */
        /* JADX INFO: loaded from: classes2.dex */
        class b extends HashMap<String, String> {
            b() {
                put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded;charset=utf-8");
            }
        }

        /* JADX INFO: renamed from: io.dcloud.h.c.b.b.b$c$c, reason: collision with other inner class name */
        /* JADX INFO: loaded from: classes2.dex */
        class RunnableC3471c implements Runnable {
            RunnableC3471c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                Intent intent = new Intent("android.intent.action.VIEW");
                intent.setData(Uri.parse(c.this.f6420K));
                try {
                    c.this.getActivity().startActivity(intent);
                    c.this.m6641I();
                    RequestUtils.save(c.this.getActivity(), "lwmt", String.valueOf(System.currentTimeMillis()));
                    if (c.this.getVideoAdCallback() != null) {
                        c.this.getVideoAdCallback().onShow();
                    }
                    c.this.m6652J();
                } catch (Exception unused) {
                    if (c.this.getVideoAdCallback() != null) {
                        c.this.getVideoAdCallback().onShowError(-5013, AOLErrorUtil.getErrorMsg(-5013) + Operators.SUB + AOLErrorUtil.getErrorMsg(-51002));
                    }
                }
            }
        }

        /* JADX INFO: renamed from: E */
        private void m6639E() {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put(ContextChain.TAG_PRODUCT, "a");
                try {
                    jSONObject.put("did", RequestUtils.getDid(getActivity()));
                } catch (Exception unused) {
                }
                try {
                    jSONObject.put("oaid", RequestUtils.getOid(getActivity()));
                } catch (Exception unused2) {
                }
                jSONObject.put("adpid", getDCloudId());
                jSONObject.put("type", getMiniRequestType());
                jSONObject.put("lwmt", RequestUtils.get(getActivity(), "lwmt"));
                jSONObject.put("mc", RequestUtils.m7458mc(getActivity()));
            } catch (JSONException unused3) {
            }
            final String strM6648h = m6648h(jSONObject.toString());
            JSONObject rewardJson = this.f6419J.getRewardJson();
            if (rewardJson == null || !rewardJson.has("loadUrl")) {
                loadFail(-51004, AOLErrorUtil.getErrorMsg(-51004));
                return;
            }
            final String strOptString = rewardJson.optString("loadUrl");
            if (TextUtils.isEmpty(strOptString)) {
                loadFail(-51004, AOLErrorUtil.getErrorMsg(-51004));
            } else {
                RequestUtils.postMessage(new Runnable() { // from class: io.dcloud.h.c.b.b.b$c$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m6646b(strOptString, strM6648h);
                    }
                });
            }
        }

        /* JADX INFO: renamed from: F */
        private void m6640F() {
            JSONObject params = getParams();
            if (params == null) {
                params = new JSONObject();
            }
            try {
                params.put(ContextChain.TAG_PRODUCT, "a");
                params.put(AbsoluteConst.XML_APP, 1);
                try {
                    params.put("did", URLEncoder.encode(RequestUtils.getDid(getActivity()), "UTF-8"));
                } catch (Exception unused) {
                }
                if (!TextUtils.isEmpty(getSlot().getUserId())) {
                    try {
                        params.put("userId", URLEncoder.encode(getSlot().getUserId(), "UTF-8"));
                    } catch (Exception unused2) {
                    }
                }
                if (!TextUtils.isEmpty(getSlot().getExtra())) {
                    try {
                        params.put("extra", URLEncoder.encode(getSlot().getExtra(), "UTF-8"));
                    } catch (Exception unused3) {
                    }
                }
                try {
                    params.put("oaid", RequestUtils.getOid(getActivity()));
                } catch (Exception unused4) {
                }
                params.put("adpid", getDCloudId());
            } catch (Exception unused5) {
            }
            Iterator<String> itKeys = params.keys();
            ArrayList arrayList = new ArrayList();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                arrayList.add(next + "=" + params.optString(next));
            }
            this.f6417H = TextUtils.join("&", arrayList);
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: I */
        public void m6641I() {
            if (getAcpt() > 0) {
                this.f6423N = SystemClock.elapsedRealtime();
                getActivity().getApplication().registerActivityLifecycleCallbacks(C2486b.this.new a(this));
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: c */
        public /* synthetic */ void m6647c(String str, String str2) {
            byte[] bArrHttpPost = RequestUtils.httpPost(str, str2, new b());
            if (bArrHttpPost == null || bArrHttpPost.length <= 0) {
                if (getVideoAdCallback() != null) {
                    getVideoAdCallback().onShowError(-5013, AOLErrorUtil.getErrorMsg(-5013));
                    return;
                }
                return;
            }
            try {
                JSONObject jSONObject = new JSONObject(new String(bArrHttpPost));
                if (jSONObject.getInt("ret") != 0) {
                    if (getVideoAdCallback() != null) {
                        getVideoAdCallback().onShowError(-5013, AOLErrorUtil.getErrorMsg(-5013) + jSONObject.getInt("ret"));
                        return;
                    }
                    return;
                }
                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
                String strOptString = (jSONObjectOptJSONObject == null || !jSONObjectOptJSONObject.has("openlink")) ? "" : jSONObjectOptJSONObject.optString("openlink");
                if (!TextUtils.isEmpty(strOptString)) {
                    this.f6420K = strOptString;
                    MainHandlerUtil.getMainHandler().post(new RunnableC3471c());
                } else if (getVideoAdCallback() != null) {
                    getVideoAdCallback().onShowError(-5013, AOLErrorUtil.getErrorMsg(-5013));
                }
            } catch (JSONException unused) {
                if (getVideoAdCallback() != null) {
                    getVideoAdCallback().onShowError(-5013, AOLErrorUtil.getErrorMsg(-5013));
                }
            }
        }

        /* JADX INFO: renamed from: h */
        private String m6648h(String str) {
            if (!"1".equals(this.f6419J.getEr())) {
                return str;
            }
            try {
                JSONObject jSONObject = new JSONObject(this.f6419J.getEc());
                jSONObject.optString("method");
                String post = RequestUtils.getPost(str, jSONObject.optString(IApp.ConfigProperty.CONFIG_KEY), jSONObject.optString("iv"));
                try {
                    post = URLEncoder.encode(post, "utf-8");
                } catch (UnsupportedEncodingException unused) {
                }
                return "edata=" + post;
            } catch (Exception unused2) {
                return str;
            }
        }

        /* JADX INFO: renamed from: D */
        protected void m6649D() {
            DialogC2485a dialogC2485a = this.f6418I;
            if (dialogC2485a == null || !dialogC2485a.isShowing()) {
                return;
            }
            this.f6418I.dismiss();
            this.f6418I = null;
        }

        /* JADX INFO: renamed from: G */
        protected void m6650G() {
            if (getVideoAdCallback() != null) {
                if (isEnd()) {
                    getVideoAdCallback().onVideoPlayEnd();
                }
                getVideoAdCallback().onClose();
            }
            m6653K();
        }

        /* JADX INFO: renamed from: H */
        protected void m6651H() {
            if (SystemClock.elapsedRealtime() - this.f6423N > getAcpt()) {
                if (this.f6418I != null) {
                    m6650G();
                }
                m6649D();
            }
        }

        /* JADX INFO: renamed from: J */
        protected void m6652J() {
            DialogC2485a dialogC2485a = new DialogC2485a(getActivity());
            this.f6418I = dialogC2485a;
            dialogC2485a.m6638b(new View.OnClickListener() { // from class: io.dcloud.h.c.b.b.b$c$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m6643a(view);
                }
            });
            this.f6418I.m6637a(new View.OnClickListener() { // from class: io.dcloud.h.c.b.b.b$c$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m6644b(view);
                }
            });
            this.f6418I.setCancelable(false);
            this.f6418I.setCanceledOnTouchOutside(false);
            Handler mainHandler = MainHandlerUtil.getMainHandler();
            final DialogC2485a dialogC2485a2 = this.f6418I;
            Objects.requireNonNull(dialogC2485a2);
            mainHandler.post(new Runnable() { // from class: io.dcloud.h.c.b.b.b$c$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    dialogC2485a2.show();
                }
            });
        }

        @Override // io.dcloud.sdk.core.module.DCBaseAOL
        public void destroy() {
        }

        @Override // io.dcloud.sdk.core.module.DCBaseAOL
        public String getType() {
            return Const.TYPE_WM;
        }

        @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
        protected void init(String str, String str2) {
            if (TextUtils.isEmpty(str)) {
                return;
            }
            try {
                this.f6416G = Class.forName("com.tencent.mm.opensdk.openapi.WXAPIFactory").getMethod("createWXAPI", Context.class, String.class).invoke(null, getActivity(), str);
            } catch (Exception unused) {
            }
            RequestUtils.save(getActivity(), Const.TYPE_WM, str);
        }

        @Override // io.dcloud.sdk.core.module.DCBaseAOL
        public boolean isValid() {
            return true;
        }

        @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
        public void load() {
            if ("scheme".equalsIgnoreCase(getMiniRequestType())) {
                if (this.f6419J == null) {
                    loadFail(-51004, AOLErrorUtil.getErrorMsg(-51004));
                    return;
                } else if (getActivity().getPackageManager().getLaunchIntentForPackage("com.tencent.mm") != null) {
                    m6639E();
                    return;
                } else {
                    loadFail(-51002, AOLErrorUtil.getErrorMsg(-51002));
                    return;
                }
            }
            Object obj = this.f6416G;
            if (obj == null) {
                loadFail(-51001, AOLErrorUtil.getErrorMsg(-51001));
                return;
            }
            try {
                if (!((Boolean) obj.getClass().getMethod("isWXAppInstalled", new Class[0]).invoke(this.f6416G, new Object[0])).booleanValue()) {
                    loadFail(-51002, AOLErrorUtil.getErrorMsg(-51002));
                } else if (((Integer) this.f6416G.getClass().getMethod("getWXAppSupportAPI", new Class[0]).invoke(this.f6416G, new Object[0])).intValue() >= 620823808) {
                    m6639E();
                } else {
                    loadFail(-51003, AOLErrorUtil.getErrorMsg(-51003));
                }
            } catch (Exception unused) {
                loadFail(-51001, AOLErrorUtil.getErrorMsg(-51001));
            }
        }

        @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
        public void setPlatform(Platform platform, String str) {
            this.f6419J = platform;
        }

        @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
        public void show(Activity activity) {
            m6640F();
            if ("scheme".equalsIgnoreCase(getMiniRequestType())) {
                final String strM6648h = m6648h("{\"adpid\":\"" + getDCloudId() + "\",\"ext\":\"" + this.f6417H + "\",\"path\":\"" + getPath() + "\"}");
                JSONObject rewardJson = this.f6419J.getRewardJson();
                if (rewardJson == null || !rewardJson.has("url")) {
                    if (getVideoAdCallback() != null) {
                        getVideoAdCallback().onShowError(-5013, AOLErrorUtil.getErrorMsg(-5013));
                        return;
                    }
                    return;
                }
                final String strOptString = rewardJson.optString("url");
                if (!TextUtils.isEmpty(strOptString)) {
                    RequestUtils.postMessage(new Runnable() { // from class: io.dcloud.h.c.b.b.b$c$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m6647c(strOptString, strM6648h);
                        }
                    });
                    return;
                } else {
                    if (getVideoAdCallback() != null) {
                        getVideoAdCallback().onShowError(-5013, AOLErrorUtil.getErrorMsg(-5013));
                        return;
                    }
                    return;
                }
            }
            try {
                Class<?> cls = Class.forName("com.tencent.mm.opensdk.modelbiz.WXLaunchMiniProgram$Req");
                Object objNewInstance = cls.newInstance();
                cls.getField("userName").set(objNewInstance, getSlotId());
                if (!TextUtils.isEmpty(getPath())) {
                    Field field = cls.getField("path");
                    StringBuilder sb = new StringBuilder();
                    sb.append(getPath());
                    sb.append(Operators.CONDITION_IF_STRING);
                    sb.append(TextUtils.isEmpty(this.f6417H) ? "" : this.f6417H);
                    field.set(objNewInstance, sb.toString());
                }
                if (getMiniType() >= 0 && getMiniType() < 3) {
                    cls.getField("miniprogramType").set(objNewInstance, Integer.valueOf(getMiniType()));
                }
                if (((Boolean) this.f6416G.getClass().getMethod("sendReq", Class.forName("com.tencent.mm.opensdk.modelbase.BaseReq")).invoke(this.f6416G, objNewInstance)).booleanValue()) {
                    RequestUtils.save(getActivity(), "lwmt", String.valueOf(System.currentTimeMillis()));
                    m6641I();
                    if (getVideoAdCallback() != null) {
                        getVideoAdCallback().onShow();
                    }
                    m6652J();
                    try {
                        Class<?> cls2 = Class.forName("io.dcloud.common.DHInterface.FeatureMessageDispatcher");
                        Class<?> cls3 = Class.forName("io.dcloud.common.DHInterface.FeatureMessageDispatcher$MessageListener");
                        this.f6422M = Proxy.newProxyInstance(getClass().getClassLoader(), new Class[]{cls3}, C2486b.this.new b(this));
                        Method method = cls2.getMethod("registerListener", cls3);
                        this.f6421L = cls2.getMethod("unregisterListener", cls3);
                        method.invoke(null, this.f6422M);
                        return;
                    } catch (Exception unused) {
                        return;
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if (getVideoAdCallback() != null) {
                getVideoAdCallback().onShowError(-5013, AOLErrorUtil.getErrorMsg(-5013) + "(2)");
            }
        }

        public c(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
            super(dCloudAOLSlot, activity);
            this.f6417H = "";
            this.f6423N = 0L;
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: a */
        public /* synthetic */ void m6643a(View view) {
            this.f6418I.dismiss();
            m6650G();
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: b */
        public /* synthetic */ void m6646b(String str, String str2) {
            byte[] bArrHttpPost = RequestUtils.httpPost(str, str2, new a());
            if (bArrHttpPost == null || bArrHttpPost.length <= 0) {
                loadFail(-51005, AOLErrorUtil.getErrorMsg(-51005));
                return;
            }
            try {
                JSONObject jSONObject = new JSONObject(new String(bArrHttpPost));
                if (jSONObject.getInt("ret") == 0) {
                    loadSuccess();
                } else {
                    loadFail(jSONObject.optInt("ret", -1), jSONObject.optString(NotificationCompat.CATEGORY_MESSAGE));
                }
            } catch (JSONException unused) {
                loadFail(-51005, AOLErrorUtil.getErrorMsg(-51005));
            }
        }

        /* JADX INFO: renamed from: K */
        protected void m6653K() {
            try {
                Method method = this.f6421L;
                if (method != null) {
                    method.invoke(null, this.f6422M);
                }
            } catch (Exception unused) {
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: b */
        public /* synthetic */ void m6644b(View view) {
            this.f6418I.dismiss();
            if (getVideoAdCallback() != null) {
                getVideoAdCallback().onClose();
            }
            m6653K();
        }
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public DCBaseAOLLoader getAd(Activity activity, DCloudAOLSlot dCloudAOLSlot) {
        if (dCloudAOLSlot.getType() == 9) {
            return new c(dCloudAOLSlot, activity);
        }
        return null;
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public String getAdapterSDKVersion() {
        return "";
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public String getSDKVersion() {
        return null;
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public boolean isSupport() {
        return true;
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public void setPersonalAd(boolean z) {
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public void updatePrivacyConfig(DCloudAOLManager.PrivacyConfig privacyConfig) {
    }
}
