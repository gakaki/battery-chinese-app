package io.dcloud.p058h.p066c.p067b.p068a;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.view.ViewGroup;
import com.autonavi.base.p001ae.gmap.glanimation.AbstractAdglAnimation;
import io.dcloud.WebAppActivity;
import io.dcloud.p058h.p059a.C2458b;
import io.dcloud.p058h.p059a.p060c.AbstractC2459a;
import io.dcloud.p058h.p059a.p061d.C2460a;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.sdk.base.dcloud.ADHandler;
import io.dcloud.sdk.base.dcloud.C2632j;
import io.dcloud.sdk.base.dcloud.InterfaceC2628f;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import io.dcloud.sdk.poly.api.Platform;
import io.dcloud.sdk.poly.base.utils.C2668e;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.b.a.b */
/* JADX INFO: loaded from: classes.dex */
public class C2484b extends DCBaseAOLLoader implements AbstractC2459a.c {

    /* JADX INFO: renamed from: G */
    private C2460a f6401G;

    /* JADX INFO: renamed from: H */
    private Platform f6402H;

    /* JADX INFO: renamed from: I */
    private String f6403I;

    /* JADX INFO: renamed from: J */
    private ADHandler.C2619e f6404J;

    /* JADX INFO: renamed from: K */
    private Handler f6405K;

    /* JADX INFO: renamed from: L */
    private int f6406L;

    /* JADX INFO: renamed from: io.dcloud.h.c.b.a.b$a */
    class a extends Handler {
        a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            C2484b.this.loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.b.a.b$b */
    class b implements InterfaceC2628f {
        b() {
        }

        @Override // io.dcloud.sdk.base.dcloud.InterfaceC2628f
        public void onClicked() {
            if (C2484b.this.getVideoAdCallback() != null) {
                C2484b.this.getVideoAdCallback().onClick();
            }
        }

        @Override // io.dcloud.sdk.base.dcloud.InterfaceC2628f
        public void onFinishShow() {
            if (C2484b.this.getVideoAdCallback() != null) {
                C2484b.this.getVideoAdCallback().onClose();
            }
        }

        @Override // io.dcloud.sdk.base.dcloud.InterfaceC2628f
        public void onShow() {
            if (C2484b.this.getVideoAdCallback() != null) {
                C2484b.this.getVideoAdCallback().onShow();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.b.a.b$c */
    class c implements ADHandler.InterfaceC2621g {
        c() {
        }

        @Override // io.dcloud.sdk.base.dcloud.ADHandler.InterfaceC2621g
        /* JADX INFO: renamed from: a */
        public void mo6635a() {
            if (C2484b.this.getAdStatus() != -1) {
                return;
            }
            ADHandler.C2619e c2619eM7264b = ADHandler.m7264b(C2484b.this.getActivity(), C2482a.m6616d().m6621b().getAppId());
            if (!c2619eM7264b.m7274a()) {
                C2484b.this.loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
                return;
            }
            C2484b.this.f6404J = c2619eM7264b;
            C2484b.this.f6404J.m7273a(C2484b.this.getDCloudId());
            C2484b.this.loadSuccess();
        }

        @Override // io.dcloud.sdk.base.dcloud.ADHandler.InterfaceC2621g
        /* JADX INFO: renamed from: b */
        public void mo6636b() {
            if (C2484b.this.getAdStatus() != -1) {
                return;
            }
            ADHandler.C2619e c2619eM7264b = ADHandler.m7264b(C2484b.this.getActivity(), C2482a.m6616d().m6621b().getAppId());
            if (!c2619eM7264b.m7274a()) {
                C2484b.this.loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
                return;
            }
            C2484b.this.f6404J = c2619eM7264b;
            C2484b.this.f6404J.m7273a(C2484b.this.getDCloudId());
            C2484b.this.loadSuccess();
        }
    }

    public C2484b(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        super(dCloudAOLSlot, activity);
        this.f6403I = "";
        this.f6405K = new a(Looper.getMainLooper());
        this.f6406L = 5000;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: D */
    public /* synthetic */ void m6627D() {
        C2460a c2460aM6420a = C2458b.m6420a(this, getActivity(), this.f6402H.getSplash(), getSlotId(), this.f6402H.getEr(), this.f6402H.getEc());
        this.f6401G = c2460aM6420a;
        c2460aM6420a.m6447c();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public /* synthetic */ void m6631b(ViewGroup viewGroup) {
        this.f6401G.m6424a(viewGroup);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public void m6630a(ViewGroup viewGroup) {
        new C2632j(getActivity(), this.f6404J, viewGroup, new b()).m7338b();
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void destroy() {
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public String getTid() {
        Platform platform = this.f6402H;
        if (platform != null) {
            return platform.getTid();
        }
        ADHandler.C2619e c2619e = this.f6404J;
        return c2619e != null ? c2619e.f6952l : "";
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public String getType() {
        Platform platform = this.f6402H;
        return platform == null ? this.f6403I : platform.getType();
    }

    @Override // io.dcloud.p058h.p059a.p060c.AbstractC2459a.c
    /* JADX INFO: renamed from: i */
    public void mo6429i() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onClose();
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void init(String str, String str2) {
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public boolean isValid() {
        return true;
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void load() {
        if (TextUtils.isEmpty(this.f6403I)) {
            loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
            return;
        }
        if (this.f6403I.equals("dcloud")) {
            C2668e.m7493a("uniAd", "load base");
            this.f6405K.sendEmptyMessageDelayed(this.f6406L, WebAppActivity.SPLASH_SECOND);
        } else if (this.f6402H == null) {
            loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
        } else {
            MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.b.a.b$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m6627D();
                }
            });
        }
    }

    @Override // io.dcloud.p058h.p059a.p060c.AbstractC2459a.c
    /* JADX INFO: renamed from: m */
    public void mo6430m() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onSkip();
        }
    }

    @Override // io.dcloud.p058h.p059a.p060c.AbstractC2459a.c
    /* JADX INFO: renamed from: o */
    public void mo6431o() {
        loadSuccess();
    }

    @Override // io.dcloud.p058h.p059a.p060c.AbstractC2459a.c
    public void onError(int i, String str) {
        loadFail(i, str);
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    /* JADX INFO: renamed from: p */
    public String mo6634p() {
        Platform platform = this.f6402H;
        return platform == null ? "" : platform.getAppid();
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public boolean runOnMain() {
        return false;
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void setPlatform(Platform platform, String str) {
        this.f6402H = platform;
        this.f6403I = str;
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void showIn(final ViewGroup viewGroup) {
        if ((this.f6401G == null && this.f6404J == null) || TextUtils.isEmpty(this.f6403I)) {
            if (getVideoAdCallback() != null) {
                getVideoAdCallback().onShowError(-5008, AOLErrorUtil.getErrorMsg(-5008));
                return;
            }
            return;
        }
        if (viewGroup == null) {
            if (getVideoAdCallback() != null) {
                getVideoAdCallback().onShowError(-5014, AOLErrorUtil.getErrorMsg(-5014));
            }
        } else {
            if (this.f6403I.equals("dcloud")) {
                if (Looper.myLooper() == Looper.getMainLooper()) {
                    m6630a(viewGroup);
                    return;
                } else {
                    MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.b.a.b$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m6630a(viewGroup);
                        }
                    });
                    return;
                }
            }
            if (Looper.myLooper() == Looper.getMainLooper()) {
                this.f6401G.m6424a(viewGroup);
            } else {
                MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.b.a.b$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m6631b(viewGroup);
                    }
                });
            }
        }
    }

    @Override // io.dcloud.p058h.p059a.p060c.AbstractC2459a.c
    /* JADX INFO: renamed from: b */
    public void mo6428b() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShow();
        }
    }

    @Override // io.dcloud.p058h.p059a.p060c.AbstractC2459a.c
    /* JADX INFO: renamed from: a */
    public void mo6426a() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onClick();
        }
    }

    @Override // io.dcloud.p058h.p059a.p060c.AbstractC2459a.c
    /* JADX INFO: renamed from: a */
    public void mo6427a(int i, String str) {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShowError(-5100, "code" + i + ";message:" + str);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6633a(JSONArray jSONArray, boolean z) {
        C2668e.m7493a("uniAd-finish", String.valueOf(jSONArray) + "::::::" + z);
        if (this.f6405K.hasMessages(this.f6406L)) {
            this.f6405K.removeMessages(this.f6406L);
            if (z) {
                if (jSONArray != null && jSONArray.length() != 0) {
                    c cVar = new c();
                    boolean z2 = true;
                    for (int i = 0; i < jSONArray.length(); i++) {
                        JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                        if (jSONObjectOptJSONObject != null) {
                            ADHandler.m7259a(getActivity(), jSONObjectOptJSONObject, System.currentTimeMillis(), cVar);
                            z2 = false;
                        }
                    }
                    if (z2) {
                        loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
                        return;
                    }
                    return;
                }
                ADHandler.C2619e c2619eM7264b = ADHandler.m7264b(getActivity(), C2482a.m6616d().m6621b().getAppId());
                if (c2619eM7264b.m7274a()) {
                    this.f6404J = c2619eM7264b;
                    c2619eM7264b.m7273a(getDCloudId());
                    loadSuccess();
                    return;
                }
                loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
                return;
            }
            loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
        }
    }
}
