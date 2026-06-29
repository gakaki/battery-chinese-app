package io.dcloud.p058h.p066c.p070c.p079f.p085d.p091f;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import io.dcloud.sdk.poly.base.utils.C2667d;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.util.List;
import org.json.JSONArray;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.d.f.a */
/* JADX INFO: loaded from: classes.dex */
public class C2533a extends AbstractC2510a implements AOLLoader.VAOLInteractionListener {

    /* JADX INFO: renamed from: r */
    protected AOLLoader.VAOLInteractionListener f6631r;

    /* JADX INFO: renamed from: s */
    protected InterfaceC2515c f6632s;

    /* JADX INFO: renamed from: t */
    protected DCBaseAOL f6633t;

    /* JADX INFO: renamed from: u */
    private boolean f6634u;

    /* JADX INFO: renamed from: v */
    private boolean f6635v;

    /* JADX INFO: renamed from: w */
    private boolean f6636w;

    public C2533a(Activity activity, int i) {
        super(activity);
        this.f6634u = false;
        this.f6635v = false;
        this.f6636w = false;
        this.f6570d = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static /* synthetic */ void m6994b(InterfaceC2515c interfaceC2515c) {
        if (interfaceC2515c != null) {
            interfaceC2515c.onError(-5021, AOLErrorUtil.getErrorMsg(-5021), null);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m7005a(AOLLoader.VAOLInteractionListener vAOLInteractionListener) {
        this.f6631r = vAOLInteractionListener;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX INFO: renamed from: a */
    public void m7006a(boolean z) {
        this.f6636w = z;
    }

    public String getType() {
        return this.f6633t != null ? C2649a.m7407b().m7412c(this.f6633t.getType()) : "";
    }

    /* JADX INFO: renamed from: l */
    public boolean m7008l() {
        DCBaseAOL dCBaseAOL = this.f6633t;
        return dCBaseAOL != null && dCBaseAOL.isValid();
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClick() {
        m6868a(mo6852a(), this.f6633t);
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6998m();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public /* synthetic */ void m6996d(int i, String str) {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener != null) {
            vAOLInteractionListener.onShowError(i, str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: m */
    public /* synthetic */ void m6998m() {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener != null) {
            vAOLInteractionListener.onClick();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: n */
    public /* synthetic */ void m6999n() {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener != null) {
            vAOLInteractionListener.onClose();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: o */
    public /* synthetic */ void m7000o() {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener != null) {
            vAOLInteractionListener.onShow();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: p */
    public /* synthetic */ void m7001p() {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener != null) {
            vAOLInteractionListener.onSkip();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: q */
    public /* synthetic */ void m7002q() {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener != null) {
            vAOLInteractionListener.onVideoPlayEnd();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: r */
    public /* synthetic */ void m7003r() {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener != null) {
            vAOLInteractionListener.onShowError(-5006, AOLErrorUtil.getErrorMsg(-5006));
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a
    /* JADX INFO: renamed from: a */
    protected void mo6854a(final int i, final String str, final JSONArray jSONArray) {
        this.f6636w = false;
        C2668e.m7495b("uniAd-loadError", "code:" + i + ";message:" + str + ";detail:" + String.valueOf(jSONArray));
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6995c(i, str, jSONArray);
            }
        });
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a
    /* JADX INFO: renamed from: c */
    protected void mo6859c(final List<DCBaseAOL> list) {
        this.f6636w = false;
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6997d(list);
            }
        });
    }

    /* JADX INFO: renamed from: k */
    public void m7007k() {
        DCBaseAOL dCBaseAOL = this.f6633t;
        if (dCBaseAOL != null) {
            dCBaseAOL.destroy();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClose() {
        this.f6635v = false;
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6999n();
            }
        });
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShowError(final int i, final String str) {
        this.f6635v = false;
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6996d(i, str);
            }
        });
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onSkip() {
        this.f6635v = false;
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m7001p();
            }
        });
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onVideoPlayEnd() {
        this.f6635v = false;
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m7002q();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public /* synthetic */ void m6997d(List list) {
        if (list == null || list.size() <= 0) {
            InterfaceC2515c interfaceC2515c = this.f6632s;
            if (interfaceC2515c != null) {
                interfaceC2515c.onError(-5005, AOLErrorUtil.getErrorMsg(-5005), null);
                return;
            }
            return;
        }
        DCBaseAOL dCBaseAOL = (DCBaseAOL) list.get(0);
        this.f6633t = dCBaseAOL;
        dCBaseAOL.m7426a(this);
        InterfaceC2515c interfaceC2515c2 = this.f6632s;
        if (interfaceC2515c2 != null) {
            interfaceC2515c2.onLoaded();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShow() {
        this.f6634u = true;
        this.f6635v = true;
        m6869b(mo6852a(), this.f6633t);
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m7000o();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public /* synthetic */ void m6995c(int i, String str, JSONArray jSONArray) {
        InterfaceC2515c interfaceC2515c = this.f6632s;
        if (interfaceC2515c != null) {
            interfaceC2515c.onError(i, str, jSONArray);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m7004a(Activity activity) {
        if (this.f6634u) {
            MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m7003r();
                }
            });
            return;
        }
        DCBaseAOL dCBaseAOL = this.f6633t;
        if (dCBaseAOL instanceof DCBaseAOLLoader) {
            ((DCBaseAOLLoader) dCBaseAOL).show(activity);
        }
    }

    /* JADX INFO: renamed from: a */
    public void mo6943a(DCloudAOLSlot dCloudAOLSlot, final InterfaceC2515c interfaceC2515c) {
        if (this.f6635v) {
            MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    C2533a.m6994b(interfaceC2515c);
                }
            });
            return;
        }
        if (this.f6636w) {
            MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.f.a$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    C2533a.m6993a(interfaceC2515c);
                }
            });
            return;
        }
        this.f6634u = false;
        this.f6633t = null;
        m6872a(dCloudAOLSlot);
        this.f6632s = interfaceC2515c;
        this.f6636w = true;
        C2667d.m7491a().post(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public static /* synthetic */ void m6993a(InterfaceC2515c interfaceC2515c) {
        if (interfaceC2515c != null) {
            interfaceC2515c.onError(-5017, AOLErrorUtil.getErrorMsg(-5017), null);
        }
    }
}
