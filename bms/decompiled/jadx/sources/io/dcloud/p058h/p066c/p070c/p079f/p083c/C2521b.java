package io.dcloud.p058h.p066c.p070c.p079f.p083c;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p071a.C2489c;
import io.dcloud.p058h.p066c.p070c.p071a.C2490d;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2513a;
import io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a;
import io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.poly.base.utils.C2664a;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.c.b */
/* JADX INFO: loaded from: classes.dex */
public class C2521b implements InterfaceC2524b, InterfaceC2523a, InterfaceC2513a {

    /* JADX INFO: renamed from: a */
    private C2522c f6583a;

    /* JADX INFO: renamed from: d */
    private C2520a f6586d;

    /* JADX INFO: renamed from: g */
    private int f6589g;

    /* JADX INFO: renamed from: h */
    private InterfaceC2523a f6590h;

    /* JADX INFO: renamed from: i */
    private int f6591i;

    /* JADX INFO: renamed from: n */
    protected final DCloudAOLSlot f6596n;

    /* JADX INFO: renamed from: o */
    protected final Activity f6597o;

    /* JADX INFO: renamed from: b */
    private boolean f6584b = false;

    /* JADX INFO: renamed from: c */
    private boolean f6585c = false;

    /* JADX INFO: renamed from: e */
    private boolean f6587e = false;

    /* JADX INFO: renamed from: f */
    private boolean f6588f = false;

    /* JADX INFO: renamed from: j */
    private boolean f6592j = false;

    /* JADX INFO: renamed from: k */
    private boolean f6593k = false;

    /* JADX INFO: renamed from: l */
    private boolean f6594l = false;

    /* JADX INFO: renamed from: m */
    private boolean f6595m = false;

    /* JADX INFO: renamed from: p */
    private final List<DCBaseAOL> f6598p = new ArrayList();

    public C2521b(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        this.f6596n = dCloudAOLSlot;
        this.f6597o = activity;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6904a(int i) {
        this.f6589g = i;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6913a(C2490d c2490d) {
    }

    /* JADX INFO: renamed from: a */
    public void m6914a(C2520a c2520a) {
        this.f6586d = c2520a;
    }

    /* JADX INFO: renamed from: a */
    public void m6915a(C2522c c2522c) {
        this.f6583a = c2522c;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6916a(InterfaceC2523a interfaceC2523a) {
        this.f6590h = interfaceC2523a;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a
    /* JADX INFO: renamed from: b */
    public DCBaseAOLLoader mo6857b() {
        return null;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: b */
    public boolean mo6905b(int i) {
        return true;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: c */
    public int mo6906c() {
        if (m6924l()) {
            if (this.f6598p.isEmpty()) {
                return -1;
            }
            C2664a.m7477a(this.f6598p);
            return this.f6598p.get(r0.size() - 1).mo6894r();
        }
        if (this.f6592j) {
            return this.f6586d.mo6906c();
        }
        if (this.f6593k) {
            return this.f6583a.mo6906c();
        }
        return -1;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: d */
    public boolean mo6907d() {
        return this.f6592j;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: e */
    public void mo6908e(int i) {
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: f */
    public int mo6920f() {
        return this.f6589g;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: g */
    public List<C2489c> mo6921g() {
        ArrayList arrayList = new ArrayList();
        C2520a c2520a = this.f6586d;
        if (c2520a != null) {
            arrayList.addAll(c2520a.mo6921g());
        }
        C2522c c2522c = this.f6583a;
        if (c2522c != null) {
            arrayList.addAll(c2522c.mo6921g());
        }
        return arrayList;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: i */
    public List<DCBaseAOL> mo6922i() {
        if (m6924l()) {
            return this.f6598p;
        }
        if (this.f6592j) {
            return this.f6586d.mo6922i();
        }
        if (this.f6593k) {
            return this.f6583a.mo6922i();
        }
        return null;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2513a
    /* JADX INFO: renamed from: j */
    public void mo6877j() {
        if (mo6907d()) {
            this.f6586d.mo6877j();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: k */
    public boolean mo6923k() {
        C2522c c2522c = this.f6583a;
        return c2522c != null && this.f6586d != null && c2522c.mo6923k() && this.f6586d.mo6923k();
    }

    /* JADX INFO: renamed from: l */
    boolean m6924l() {
        int i = this.f6591i;
        return i == 10 || i == 4;
    }

    public String toString() {
        return "Bidding:" + this.f6586d.toString() + ",Usual:" + this.f6583a.toString();
    }

    /* JADX INFO: renamed from: m */
    private void m6911m() {
        boolean z = this.f6587e;
        if (z && this.f6584b) {
            if (m6924l()) {
                C2664a.a aVarM7468a = C2664a.m7468a(this.f6596n.getCount(), (List<DCBaseAOL>[]) new List[]{this.f6586d.mo6922i(), this.f6583a.mo6922i()});
                if (aVarM7468a == null) {
                    m6925n();
                    return;
                }
                this.f6593k = true;
                for (DCBaseAOL dCBaseAOL : aVarM7468a.f7210d) {
                    if (dCBaseAOL.isSlotSupportBidding()) {
                        dCBaseAOL.biddingSuccess(aVarM7468a.f7208b, aVarM7468a.f7209c);
                    }
                }
                this.f6598p.addAll(aVarM7468a.f7210d);
            } else if (this.f6586d.mo6906c() >= this.f6583a.mo6906c()) {
                this.f6592j = true;
            } else {
                this.f6593k = true;
                this.f6586d.mo6876d(this.f6583a.mo6906c());
            }
            m6926o();
            return;
        }
        if (z && this.f6585c) {
            this.f6592j = true;
            this.f6598p.addAll(this.f6586d.mo6922i());
            m6926o();
            return;
        }
        boolean z2 = this.f6588f;
        if (z2 && this.f6584b) {
            this.f6593k = true;
            this.f6598p.addAll(this.f6583a.mo6922i());
            m6926o();
        } else if (z2 && this.f6585c) {
            m6925n();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2513a
    /* JADX INFO: renamed from: d */
    public void mo6876d(int i) {
        if (mo6907d()) {
            this.f6586d.mo6876d(i);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: e */
    public void mo6919e() {
        if (this.f6592j) {
            this.f6586d.mo6919e();
        }
        if (this.f6593k) {
            this.f6583a.mo6919e();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: h */
    public void mo6909h() {
        this.f6594l = true;
        C2520a c2520a = this.f6586d;
        if (c2520a != null) {
            c2520a.mo6909h();
        }
        C2522c c2522c = this.f6583a;
        if (c2522c != null) {
            c2522c.mo6909h();
        }
    }

    /* JADX INFO: renamed from: n */
    protected void m6925n() {
        if (this.f6595m) {
            return;
        }
        this.f6595m = true;
        InterfaceC2523a interfaceC2523a = this.f6590h;
        if (interfaceC2523a != null) {
            interfaceC2523a.mo6856a(this);
        }
    }

    /* JADX INFO: renamed from: o */
    protected void m6926o() {
        if (this.f6595m) {
            return;
        }
        this.f6595m = true;
        InterfaceC2523a interfaceC2523a = this.f6590h;
        if (interfaceC2523a != null) {
            interfaceC2523a.mo6858b(this);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6912a() {
        if (this.f6594l) {
            m6925n();
            return;
        }
        C2520a c2520a = this.f6586d;
        if (c2520a != null) {
            c2520a.mo6916a(this);
            this.f6586d.mo6912a();
        }
        C2522c c2522c = this.f6583a;
        if (c2522c != null) {
            c2522c.mo6916a(this);
            this.f6583a.mo6912a();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a
    /* JADX INFO: renamed from: b */
    public void mo6858b(InterfaceC2524b interfaceC2524b) {
        if (interfaceC2524b == this.f6583a) {
            this.f6584b = true;
        } else if (interfaceC2524b == this.f6586d) {
            this.f6587e = true;
        }
        m6911m();
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: c */
    public void mo6918c(int i) {
        this.f6591i = i;
        C2520a c2520a = this.f6586d;
        if (c2520a != null) {
            c2520a.mo6918c(i);
        }
        C2522c c2522c = this.f6583a;
        if (c2522c != null) {
            c2522c.mo6918c(i);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6917a(String str) {
        C2520a c2520a = this.f6586d;
        if (c2520a != null) {
            c2520a.mo6917a(str);
        }
        C2522c c2522c = this.f6583a;
        if (c2522c != null) {
            c2522c.mo6917a(str);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a
    /* JADX INFO: renamed from: a */
    public void mo6856a(InterfaceC2524b interfaceC2524b) {
        if (interfaceC2524b == this.f6583a) {
            this.f6585c = true;
        } else if (interfaceC2524b == this.f6586d) {
            this.f6588f = true;
        }
        m6911m();
    }
}
