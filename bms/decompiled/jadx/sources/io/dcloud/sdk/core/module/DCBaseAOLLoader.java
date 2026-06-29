package io.dcloud.sdk.core.module;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.view.ViewGroup;
import com.autonavi.base.p001ae.gmap.glanimation.AbstractAdglAnimation;
import io.dcloud.p058h.p066c.p070c.p071a.C2489c;
import io.dcloud.p058h.p066c.p070c.p071a.C2490d;
import io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.core.util.Const;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import io.dcloud.sdk.poly.api.Platform;
import io.dcloud.sdk.poly.base.utils.C2664a;
import io.dcloud.sdk.poly.base.utils.C2667d;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class DCBaseAOLLoader extends AbstractC2654a {

    /* JADX INFO: renamed from: B */
    private boolean f7141B;

    /* JADX INFO: renamed from: C */
    private final Handler f7142C;

    /* JADX INFO: renamed from: D */
    private final int f7143D;

    /* JADX INFO: renamed from: E */
    private int f7144E;

    /* JADX INFO: renamed from: F */
    private AbstractC2510a.a f7145F;

    /* JADX INFO: renamed from: io.dcloud.sdk.core.module.DCBaseAOLLoader$a */
    private static class RunnableC2652a implements Runnable {

        /* JADX INFO: renamed from: a */
        private final DCBaseAOLLoader f7146a;

        /* JADX INFO: renamed from: b */
        private final int f7147b;

        /* JADX INFO: renamed from: c */
        private final int f7148c;

        /* JADX INFO: renamed from: d */
        private final String f7149d;

        /* JADX INFO: renamed from: e */
        private final List<? extends DCBaseAOL> f7150e;

        public RunnableC2652a(DCBaseAOLLoader dCBaseAOLLoader, List<? extends DCBaseAOL> list, int i, int i2, String str) {
            this.f7146a = dCBaseAOLLoader;
            this.f7147b = i;
            this.f7148c = i2;
            this.f7149d = str;
            this.f7150e = list;
            if (list != null) {
                C2668e.m7498d("sub slot ads:" + list.size());
            }
        }

        @Override // java.lang.Runnable
        public void run() {
            C2489c c2489c = new C2489c();
            c2489c.m6681c(this.f7146a.mo6634p()).m6685e(this.f7146a.getSlotId()).m6674a(this.f7146a.f7124e).m6684d(this.f7146a.getType()).m6687f(this.f7146a.getTid()).m6676a(this.f7146a.m7453w());
            if (this.f7146a.mo6895v()) {
                c2489c.m6677a(C2664a.m7470a(this.f7146a)).m6679b(C2664a.m7480b(this.f7146a));
            }
            int i = this.f7147b;
            if (i == 1) {
                c2489c.m6678b(i);
                this.f7146a.f7145F.mo6863a(this.f7146a, this.f7150e, c2489c);
            } else if (i == 0) {
                c2489c.m6678b(i);
                c2489c.m6675a(this.f7148c, this.f7149d);
                this.f7146a.f7145F.mo6862a(this.f7146a, c2489c);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.core.module.DCBaseAOLLoader$b */
    private class HandlerC2653b extends Handler {
        @Override // android.os.Handler
        public void dispatchMessage(Message message) {
            DCBaseAOLLoader.this.loadFail(-5000, "timeout");
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
        }

        public HandlerC2653b(Looper looper) {
            super(looper);
        }
    }

    public DCBaseAOLLoader(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        super(dCloudAOLSlot, activity);
        this.f7141B = false;
        this.f7143D = 1;
        this.f7144E = 5000;
        m7451c(-1);
        this.f7142C = new HandlerC2653b(C2667d.m7491a().getLooper());
    }

    /* JADX INFO: renamed from: A */
    private boolean m7441A() {
        return getSlot().getType() == 10 || getSlot().getType() == 4;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: B */
    public /* synthetic */ void m7442B() {
        try {
            load();
        } catch (Throwable th) {
            loadFail(-4002, th.getMessage());
        }
    }

    /* JADX INFO: renamed from: z */
    private boolean m7444z() {
        if (TextUtils.isEmpty(mo6634p())) {
            return !C2649a.m7407b().m7410a(getType()) || getType().equalsIgnoreCase("dcloud") || getType().equalsIgnoreCase(Const.TYPE_WM);
        }
        if (getType().equalsIgnoreCase(Const.TYPE_SGM)) {
            return !TextUtils.isEmpty(m7437q());
        }
        return true;
    }

    /* JADX INFO: renamed from: C */
    public C2489c m7445C() {
        C2489c c2489c = new C2489c();
        m7454x();
        c2489c.m6681c(mo6634p()).m6674a(this.f7124e).m6685e(getSlotId()).m6684d(getType()).m6687f(getTid()).m6676a(m7453w());
        c2489c.m6678b(getAdStatus());
        if (mo6895v()) {
            c2489c.m6677a(C2664a.m7470a(this)).m6679b(C2664a.m7480b(this));
        }
        return c2489c;
    }

    /* JADX INFO: renamed from: a */
    public void m7447a(AbstractC2510a.a aVar) {
        this.f7145F = aVar;
    }

    /* JADX INFO: renamed from: a */
    public void mo6884a(IAdAdapter iAdAdapter, JSONObject jSONObject) {
    }

    protected abstract void init(String str, String str2);

    public abstract void load();

    public final void loadSuccess() {
        if (m7441A()) {
            loadFail(-5001, "回调接口调用失败，应该使用loadSuccess(List obj)");
        } else {
            loadSuccess(null);
        }
    }

    protected boolean runOnMain() {
        return false;
    }

    public void setPlatform(Platform platform, String str) {
    }

    public void show(Activity activity) {
    }

    public void showIn(ViewGroup viewGroup) {
    }

    /* JADX INFO: renamed from: a */
    public final void m7450a(Map<String, Object> map) {
        m7451c(-1);
        if (!m7444z()) {
            loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
            return;
        }
        if (TextUtils.isEmpty(getSlotId())) {
            loadFail(AbstractAdglAnimation.INVALIDE_VALUE, "");
            return;
        }
        startLoadTime();
        if (runOnMain()) {
            MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.sdk.core.module.DCBaseAOLLoader$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m7442B();
                }
            });
        } else {
            try {
                load();
            } catch (Throwable th) {
                loadFail(-4002, th.getMessage());
            }
        }
        this.f7142C.sendEmptyMessageDelayed(1, this.f7144E);
    }

    public final void loadFail(int i, String str) {
        if (this.f7141B) {
            return;
        }
        m7452c(i, str);
        this.f7141B = true;
        this.f7142C.removeMessages(1);
        C2667d.m7491a().post(new RunnableC2652a(this, null, 0, i, str));
    }

    public final void loadSuccess(List<? extends DCBaseAOL> list) {
        if (!m7441A()) {
            list = null;
        }
        List<? extends DCBaseAOL> list2 = list;
        if (this.f7141B) {
            return;
        }
        if (list2 != null) {
            for (DCBaseAOL dCBaseAOL : list2) {
                dCBaseAOL.f7124e = this.f7124e;
                dCBaseAOL.m7431b(isSlotSupportBidding());
                dCBaseAOL.setBiddingECPM(mo6894r());
                dCBaseAOL.f7123d = this.f7123d;
                dCBaseAOL.f7126g = this.f7126g;
                dCBaseAOL.m7436g(getSlotId());
                dCBaseAOL.m7430b(mo6634p());
                dCBaseAOL.setFeedType(getFeedType());
                dCBaseAOL.f7138s = this.f7138s;
            }
        }
        m7455y();
        this.f7141B = true;
        this.f7142C.removeMessages(1);
        C2667d.m7491a().post(new RunnableC2652a(this, list2, 1, 0, null));
    }

    /* JADX INFO: renamed from: a */
    public void m7446a(C2490d c2490d) {
        m7436g(c2490d.m6703m());
        this.f7138s = c2490d.m6701k();
        m7431b(c2490d.m6708r());
        if (!isSlotSupportBidding()) {
            setBiddingECPM(c2490d.m6693c());
        }
        this.f7123d = c2490d.m6702l();
        this.f7144E = c2490d.m6704n();
        this.f7124e = c2490d.m6695e();
        this.f7126g = c2490d.m6692b();
        setFeedType(c2490d.m6694d());
        m7434e(c2490d.m6697g());
        m7428a(c2490d.m6706p());
        m7435f(c2490d.m6700j());
        m7429b(c2490d.m6698h());
        m7427a(c2490d.m6699i());
        m7424a(c2490d.m6690a());
        C2668e.m7498d("load sub slot cfg:" + c2490d.toString());
    }

    /* JADX INFO: renamed from: a */
    public void m7449a(String str, String str2) {
        m7430b(str);
        m7432c(str2);
        init(str, str2);
    }

    /* JADX INFO: renamed from: a */
    public final void m7448a(String str, IAdAdapter iAdAdapter, JSONObject jSONObject) {
        m7430b(str);
        mo6884a(iAdAdapter, jSONObject);
    }
}
