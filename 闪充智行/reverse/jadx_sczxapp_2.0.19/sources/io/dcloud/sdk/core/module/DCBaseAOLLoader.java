package io.dcloud.sdk.core.module;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.view.ViewGroup;
import io.dcloud.p.b3;
import io.dcloud.p.e;
import io.dcloud.p.m;
import io.dcloud.p.m1;
import io.dcloud.p.t4;
import io.dcloud.p.w;
import io.dcloud.p.z2;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.util.Const;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import io.dcloud.sdk.poly.api.Platform;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public abstract class DCBaseAOLLoader extends io.dcloud.sdk.core.module.a {
    private boolean D;
    private final Handler E;
    private final int F;
    private int G;
    private w.a H;

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    private static class a implements Runnable {
        private final DCBaseAOLLoader a;
        private final int b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int f844c;
        private final String d;
        private final List e;

        public a(DCBaseAOLLoader dCBaseAOLLoader, List list, int i, int i2, String str) {
            this.a = dCBaseAOLLoader;
            this.b = i;
            this.f844c = i2;
            this.d = str;
            this.e = list;
            if (list != null) {
                b3.d("sub slot ads:" + list.size());
            }
        }

        @Override // java.lang.Runnable
        public void run() {
            m1 m1Var = new m1();
            m1Var.c(this.a.n()).e(this.a.getSlotId()).a(this.a.e).d(this.a.getType()).f(this.a.getTid()).a(this.a.u());
            if (this.a.t()) {
                m1Var.a(m.a(this.a)).b(m.b(this.a));
            }
            int i = this.b;
            if (i == 1) {
                m1Var.b(i);
                this.a.H.a(this.a, this.e, m1Var);
            } else if (i == 0) {
                m1Var.b(i);
                m1Var.a(this.f844c, this.d);
                this.a.H.a(this.a, m1Var);
            }
        }
    }

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    private class b extends Handler {
        public b(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void dispatchMessage(Message message) {
            DCBaseAOLLoader.this.loadFail(-5000, "timeout");
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
        }
    }

    public DCBaseAOLLoader(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        super(dCloudAOLSlot, activity);
        this.D = false;
        this.F = 1;
        this.G = 5000;
        d(-1);
        this.E = new b(z2.a().getLooper());
    }

    private boolean x() {
        if (TextUtils.isEmpty(n())) {
            return !e.b().a(getType()) || getType().equalsIgnoreCase("dcloud") || getType().equalsIgnoreCase(Const.TYPE_WM);
        }
        if (getType().equalsIgnoreCase(Const.TYPE_SGM)) {
            return !TextUtils.isEmpty(o());
        }
        return true;
    }

    private boolean y() {
        return getSlot().getType() == 10 || getSlot().getType() == 4 || getSlot().getType() == 5;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void z() {
        try {
            load();
        } catch (Throwable th) {
            loadFail(-4002, th.getMessage());
        }
    }

    public m1 A() {
        m1 m1Var = new m1();
        v();
        m1Var.c(n()).a(this.e).e(getSlotId()).d(getType()).f(getTid()).a(u());
        m1Var.b(getAdStatus());
        if (t()) {
            m1Var.a(m.a(this)).b(m.b(this));
        }
        return m1Var;
    }

    public void a(IAdAdapter iAdAdapter, JSONObject jSONObject) {
    }

    protected abstract void init(String str, String str2);

    public abstract void load();

    public final void loadFail(int i, String str) {
        if (this.D) {
            return;
        }
        c(i, str);
        this.D = true;
        this.E.removeMessages(1);
        z2.a().post(new a(this, null, 0, i, str));
    }

    public final void loadSuccess() {
        if (y()) {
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

    public final void a(Map map) {
        d(-1);
        if (!x()) {
            loadFail(-9999, "");
            return;
        }
        if (TextUtils.isEmpty(getSlotId())) {
            loadFail(-9999, "");
            return;
        }
        startLoadTime();
        if (runOnMain()) {
            MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.sdk.core.module.DCBaseAOLLoader$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.z();
                }
            });
        } else {
            try {
                load();
            } catch (Throwable th) {
                loadFail(-4002, th.getMessage());
            }
        }
        this.E.sendEmptyMessageDelayed(1, this.G);
    }

    public final void loadSuccess(List<? extends DCBaseAOL> list) {
        if (!y()) {
            list = null;
        }
        List<? extends DCBaseAOL> list2 = list;
        if (this.D) {
            return;
        }
        if (list2 != null) {
            for (DCBaseAOL dCBaseAOL : list2) {
                dCBaseAOL.e = this.e;
                dCBaseAOL.b(isSlotSupportBidding());
                dCBaseAOL.setBiddingECPM(p());
                dCBaseAOL.d = this.d;
                dCBaseAOL.g = this.g;
                dCBaseAOL.g(getSlotId());
                dCBaseAOL.b(n());
                dCBaseAOL.setFeedType(getFeedType());
                dCBaseAOL.d(r());
                dCBaseAOL.s = this.s;
            }
        }
        w();
        this.D = true;
        this.E.removeMessages(1);
        z2.a().post(new a(this, list2, 1, 0, null));
    }

    public void a(t4 t4Var) {
        g(t4Var.n());
        this.s = t4Var.l();
        b(t4Var.t());
        if (!isSlotSupportBidding()) {
            setBiddingECPM(t4Var.c());
        }
        this.d = t4Var.m();
        this.G = t4Var.o();
        this.e = t4Var.f();
        this.g = t4Var.b();
        setFeedType(t4Var.d());
        e(t4Var.h());
        a(t4Var.q());
        f(t4Var.k());
        c(t4Var.i());
        a(t4Var.j());
        a(t4Var.a());
        b(t4Var.e());
        setExpressAd(t4Var.r());
        b3.d("load sub slot cfg:" + t4Var.toString());
    }

    public void a(String str, String str2) {
        b(str);
        c(str2);
        init(str, str2);
    }

    public final void a(String str, IAdAdapter iAdAdapter, JSONObject jSONObject) {
        b(str);
        a(iAdAdapter, jSONObject);
    }

    public void a(w.a aVar) {
        this.H = aVar;
    }
}
