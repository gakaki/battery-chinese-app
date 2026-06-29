package io.dcloud.p058h.p066c.p070c.p079f.p083c;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p071a.C2489c;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2513a;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.poly.base.utils.C2664a;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.c.a */
/* JADX INFO: loaded from: classes.dex */
public class C2520a extends C2522c implements InterfaceC2513a {

    /* JADX INFO: renamed from: v */
    private int f6581v;

    /* JADX INFO: renamed from: w */
    private int f6582w;

    public C2520a(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        super(dCloudAOLSlot, activity);
        this.f6581v = 0;
        this.f6582w = 0;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c, io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6904a(int i) {
        int i2 = this.f6618t;
        if (i < i2 || i2 < 0) {
            this.f6618t = i;
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c, io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: b */
    public boolean mo6905b(int i) {
        return true;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c, io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: c */
    public int mo6906c() {
        return super.mo6906c();
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2513a
    /* JADX INFO: renamed from: d */
    public void mo6876d(int i) {
        DCBaseAOL dCBaseAOL = this.f6608j;
        if (dCBaseAOL != null) {
            dCBaseAOL.biddingFail(i, this.f6581v, 2);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c, io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: d */
    public boolean mo6907d() {
        return true;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c, io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: e */
    public void mo6908e(int i) {
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c, io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: h */
    public void mo6909h() {
        this.f6614p = true;
        if (this.f6600b) {
            return;
        }
        m6936l();
        if (this.f6604f.isEmpty()) {
            m6938p();
        } else {
            mo6910r();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2513a
    /* JADX INFO: renamed from: j */
    public void mo6877j() {
        List<DCBaseAOL> list = this.f6609k;
        if (list != null) {
            Iterator<DCBaseAOL> it = list.iterator();
            while (it.hasNext()) {
                it.next().biddingSuccess(this.f6581v, this.f6582w);
            }
        }
        DCBaseAOL dCBaseAOL = this.f6608j;
        if (dCBaseAOL != null) {
            dCBaseAOL.biddingSuccess(this.f6581v, this.f6582w);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c
    /* JADX INFO: renamed from: r */
    protected void mo6910r() {
        if (mo6923k() || this.f6614p) {
            if (!m6937m()) {
                if (this.f6604f.size() <= 0) {
                    m6938p();
                    return;
                }
                C2664a.m7477a(this.f6604f);
                DCBaseAOL dCBaseAOLRemove = this.f6604f.remove(0);
                this.f6608j = dCBaseAOLRemove;
                this.f6606h.remove(dCBaseAOLRemove);
                this.f6581v = this.f6608j.mo6894r();
                if (this.f6604f.size() >= 1) {
                    DCBaseAOL dCBaseAOLRemove2 = this.f6604f.remove(0);
                    this.f6606h.remove(dCBaseAOLRemove2);
                    int iMo6894r = dCBaseAOLRemove2.mo6894r();
                    this.f6582w = iMo6894r;
                    dCBaseAOLRemove2.biddingFail(this.f6581v, iMo6894r, 2);
                    Iterator<DCBaseAOL> it = this.f6604f.iterator();
                    while (it.hasNext()) {
                        it.next().biddingFail(this.f6581v, this.f6582w, 2);
                    }
                }
                Iterator<DCBaseAOLLoader> it2 = this.f6605g.iterator();
                while (it2.hasNext()) {
                    it2.next().biddingFail(this.f6581v, this.f6582w, 3);
                }
                m6939q();
                return;
            }
            if (this.f6607i.size() <= 0) {
                m6938p();
                return;
            }
            Iterator<List<? extends DCBaseAOL>> it3 = this.f6607i.values().iterator();
            ArrayList arrayList = new ArrayList();
            while (it3.hasNext()) {
                arrayList.addAll(it3.next());
            }
            C2664a.m7477a(arrayList);
            C2668e.m7492a("level load success,total ads:" + arrayList.size());
            if (arrayList.size() > this.f6616r.getCount()) {
                List<DCBaseAOL> listSubList = arrayList.subList(0, this.f6616r.getCount());
                this.f6609k = listSubList;
                this.f6581v = listSubList.get(0).mo6894r();
                List listSubList2 = arrayList.subList(this.f6616r.getCount(), arrayList.size());
                this.f6582w = ((DCBaseAOL) listSubList2.get(0)).mo6894r();
                Iterator it4 = listSubList2.iterator();
                while (it4.hasNext()) {
                    ((DCBaseAOL) it4.next()).biddingFail(this.f6581v, this.f6582w, 2);
                }
            } else {
                this.f6581v = ((DCBaseAOL) arrayList.get(0)).mo6894r();
                this.f6609k = arrayList;
            }
            m6939q();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c, io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a.a
    /* JADX INFO: renamed from: a */
    public void mo6863a(DCBaseAOLLoader dCBaseAOLLoader, List<? extends DCBaseAOL> list, C2489c c2489c) {
        if (this.f6614p || this.f6600b) {
            dCBaseAOLLoader.biddingFail(this.f6581v, this.f6582w, 1);
        }
        super.mo6863a(dCBaseAOLLoader, list, c2489c);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c, io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a.a
    /* JADX INFO: renamed from: a */
    public void mo6862a(DCBaseAOLLoader dCBaseAOLLoader, C2489c c2489c) {
        if (this.f6614p || this.f6600b) {
            if (c2489c.m6673a() == -5000) {
                dCBaseAOLLoader.biddingFail(this.f6581v, this.f6582w, 1);
            } else {
                dCBaseAOLLoader.biddingFail(this.f6581v, this.f6582w, 3);
            }
        }
        super.mo6862a(dCBaseAOLLoader, c2489c);
    }
}
