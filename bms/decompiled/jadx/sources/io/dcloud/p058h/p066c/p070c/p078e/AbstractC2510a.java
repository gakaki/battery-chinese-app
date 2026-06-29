package io.dcloud.p058h.p066c.p070c.p078e;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.p058h.p066c.p070c.p071a.C2488b;
import io.dcloud.p058h.p066c.p070c.p071a.C2489c;
import io.dcloud.p058h.p066c.p070c.p071a.C2490d;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2513a;
import io.dcloud.p058h.p066c.p070c.p079f.p083c.C2520a;
import io.dcloud.p058h.p066c.p070c.p079f.p083c.C2521b;
import io.dcloud.p058h.p066c.p070c.p079f.p083c.C2522c;
import io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a;
import io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import io.dcloud.sdk.poly.base.utils.C2664a;
import io.dcloud.sdk.poly.base.utils.C2665b;
import io.dcloud.sdk.poly.base.utils.C2667d;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import org.json.JSONArray;

/* JADX INFO: renamed from: io.dcloud.h.c.c.e.a */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2510a extends AbstractRunnableC2512c implements InterfaceC2523a {

    /* JADX INFO: renamed from: f */
    private final List<InterfaceC2524b> f6554f;

    /* JADX INFO: renamed from: g */
    private final List<InterfaceC2524b> f6555g;

    /* JADX INFO: renamed from: h */
    private InterfaceC2524b f6556h;

    /* JADX INFO: renamed from: i */
    private boolean f6557i;

    /* JADX INFO: renamed from: j */
    private final Handler f6558j;

    /* JADX INFO: renamed from: k */
    private final int f6559k;

    /* JADX INFO: renamed from: l */
    private final int f6560l;

    /* JADX INFO: renamed from: m */
    private long f6561m;

    /* JADX INFO: renamed from: n */
    private String f6562n;

    /* JADX INFO: renamed from: o */
    private boolean f6563o;

    /* JADX INFO: renamed from: p */
    private C2488b f6564p;

    /* JADX INFO: renamed from: q */
    private Set<String> f6565q;

    /* JADX INFO: renamed from: io.dcloud.h.c.c.e.a$a */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo6862a(DCBaseAOLLoader dCBaseAOLLoader, C2489c c2489c);

        /* JADX INFO: renamed from: a */
        void mo6863a(DCBaseAOLLoader dCBaseAOLLoader, List<? extends DCBaseAOL> list, C2489c c2489c);
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.e.a$b */
    private class b extends Handler {
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            AbstractC2510a.this.m6851j();
        }

        public b(Looper looper) {
            super(looper);
        }
    }

    public AbstractC2510a(Activity activity) {
        super(activity);
        this.f6554f = new ArrayList();
        this.f6555g = new ArrayList();
        this.f6557i = false;
        this.f6559k = 3;
        this.f6560l = 18000;
        this.f6561m = 0L;
        this.f6562n = "";
        this.f6563o = false;
        this.f6565q = new HashSet();
        this.f6558j = new b(C2667d.m7491a().getLooper());
    }

    /* JADX INFO: renamed from: f */
    private void m6848f() {
        long jElapsedRealtime = SystemClock.elapsedRealtime() - this.f6561m;
        ArrayList<C2489c> arrayList = new ArrayList();
        Iterator<InterfaceC2524b> it = this.f6555g.iterator();
        while (it.hasNext()) {
            arrayList.addAll(it.next().mo6921g());
        }
        JSONArray jSONArray = new JSONArray();
        if (arrayList.size() > 0) {
            JSONArray jSONArray2 = new JSONArray();
            for (C2489c c2489c : arrayList) {
                if (c2489c.m6686e()) {
                    if (this.f6565q.contains(c2489c.m6682c())) {
                        c2489c.m6688f();
                    }
                    if (c2489c.m6683d() == 0) {
                        jSONArray.put(c2489c.m6680b());
                    }
                    jSONArray2.put(c2489c.m6689g());
                }
            }
            C2668e.m7494b("collection data:load time:" + jElapsedRealtime);
            m6867a(this.f6570d, this.f6568b.getAdpid(), this.f6564p.m6672f() ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT, this.f6568b.getEI(), jSONArray2, jElapsedRealtime);
        }
        m6843a(jSONArray);
    }

    /* JADX INFO: renamed from: h */
    private void m6849h() {
        this.f6568b.setRID(this.f6562n);
        long jM6670d = ((long) this.f6564p.m6670d()) - (SystemClock.elapsedRealtime() - this.f6561m);
        if (jM6670d <= 0) {
            m6847c(-5005, AOLErrorUtil.getErrorMsg(-5018));
            return;
        }
        this.f6558j.removeMessages(3);
        this.f6558j.sendEmptyMessageDelayed(3, jM6670d);
        if (this.f6570d != this.f6564p.m6671e()) {
            m6847c(-5011, AOLErrorUtil.getErrorMsg(-5011));
            return;
        }
        List<C2490d> listM6669c = this.f6564p.m6669c();
        if (listM6669c == null || listM6669c.isEmpty()) {
            m6847c(-5019, AOLErrorUtil.getErrorMsg(-5019));
            return;
        }
        if (m6844a(this.f6564p, listM6669c)) {
            return;
        }
        C2668e.m7492a("level load finish.total:" + this.f6554f.size());
        Iterator<InterfaceC2524b> it = this.f6554f.iterator();
        while (it.hasNext()) {
            C2668e.m7492a(it.next().toString());
        }
        m6850i();
    }

    /* JADX INFO: renamed from: i */
    private void m6850i() {
        if (this.f6554f.size() <= 0 || this.f6557i) {
            InterfaceC2524b interfaceC2524b = this.f6556h;
            if (interfaceC2524b != null) {
                ((InterfaceC2513a) interfaceC2524b).mo6877j();
                m6846b(this.f6556h.mo6922i());
            }
            m6848f();
            return;
        }
        InterfaceC2524b interfaceC2524bRemove = this.f6554f.remove(0);
        InterfaceC2524b interfaceC2524b2 = this.f6556h;
        if (interfaceC2524b2 == null || interfaceC2524b2.mo6906c() <= 0) {
            this.f6555g.add(interfaceC2524bRemove);
            interfaceC2524bRemove.mo6917a(this.f6562n);
            interfaceC2524bRemove.mo6912a();
            return;
        }
        C2668e.m7492a("is necessary to load next:" + interfaceC2524bRemove.mo6905b(this.f6556h.mo6906c()) + ",next level:" + interfaceC2524bRemove.mo6920f());
        if (!interfaceC2524bRemove.mo6905b(this.f6556h.mo6906c())) {
            m6850i();
            return;
        }
        interfaceC2524bRemove.mo6908e(this.f6556h.mo6906c());
        this.f6555g.add(interfaceC2524bRemove);
        interfaceC2524bRemove.mo6917a(this.f6562n);
        interfaceC2524bRemove.mo6912a();
    }

    /* JADX INFO: renamed from: a */
    protected abstract void mo6854a(int i, String str, JSONArray jSONArray);

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a
    /* JADX INFO: renamed from: b */
    public DCBaseAOLLoader mo6857b() {
        return null;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a
    /* JADX INFO: renamed from: b */
    public void mo6858b(InterfaceC2524b interfaceC2524b) {
        C2668e.m7492a("level load success.current:" + interfaceC2524b.mo6920f() + ",is bid:" + interfaceC2524b.mo6907d());
        if (interfaceC2524b.mo6907d()) {
            this.f6556h = interfaceC2524b;
            m6850i();
            return;
        }
        InterfaceC2524b interfaceC2524b2 = this.f6556h;
        if (interfaceC2524b2 == null || !(interfaceC2524b2 instanceof InterfaceC2513a)) {
            m6846b(interfaceC2524b.mo6922i());
        } else if (m6861g()) {
            C2664a.a aVarM7468a = C2664a.m7468a(this.f6568b.getCount(), (List<DCBaseAOL>[]) new List[]{this.f6556h.mo6922i(), interfaceC2524b.mo6922i()});
            if (aVarM7468a == null) {
                this.f6556h = null;
                m6850i();
                return;
            }
            for (DCBaseAOL dCBaseAOL : aVarM7468a.f7210d) {
                if (dCBaseAOL.isSlotSupportBidding()) {
                    dCBaseAOL.biddingSuccess(aVarM7468a.f7208b, aVarM7468a.f7209c);
                }
            }
            m6846b(aVarM7468a.f7210d);
        } else if (interfaceC2524b.mo6906c() > this.f6556h.mo6906c()) {
            ((InterfaceC2513a) this.f6556h).mo6876d(interfaceC2524b.mo6906c());
            m6846b(interfaceC2524b.mo6922i());
        } else {
            ((InterfaceC2513a) this.f6556h).mo6877j();
            m6846b(this.f6556h.mo6922i());
        }
        m6848f();
    }

    /* JADX INFO: renamed from: c */
    protected abstract void mo6859c(List<DCBaseAOL> list);

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2511b
    /* JADX INFO: renamed from: c */
    protected boolean mo6860c() {
        return 1 == this.f6564p.m6668b();
    }

    /* JADX INFO: renamed from: g */
    boolean m6861g() {
        int i = this.f6570d;
        return i == 10 || i == 4;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractRunnableC2512c, java.lang.Runnable
    public void run() {
        this.f6562n = UUID.randomUUID().toString();
        this.f6555g.clear();
        this.f6554f.clear();
        this.f6565q.clear();
        this.f6556h = null;
        this.f6557i = false;
        this.f6563o = false;
        if (this.f6570d != 1) {
            Set<String> setKeySet = C2649a.m7407b().m7408a().keySet();
            if (setKeySet.isEmpty() || (setKeySet.size() == 1 && setKeySet.contains("dcloud"))) {
                m6847c(-5004, AOLErrorUtil.getErrorMsg(-5004));
                return;
            }
        }
        this.f6558j.sendEmptyMessageDelayed(3, 18000L);
        this.f6561m = SystemClock.elapsedRealtime();
        super.run();
    }

    /* JADX INFO: renamed from: c */
    private void m6847c(int i, String str) {
        m6845b(i, str, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: j */
    public void m6851j() {
        this.f6557i = true;
        C2668e.m7494b("this slot:time out");
        if (this.f6555g.isEmpty()) {
            m6843a(new JSONArray());
            return;
        }
        for (InterfaceC2524b interfaceC2524b : this.f6555g) {
            if (!interfaceC2524b.mo6923k()) {
                interfaceC2524b.mo6909h();
            }
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractRunnableC2512c
    /* JADX INFO: renamed from: a */
    protected void mo6855a(C2488b c2488b) {
        this.f6564p = c2488b;
        this.f6568b.setAdpid(c2488b.m6667a());
        m6849h();
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractRunnableC2512c
    /* JADX INFO: renamed from: a */
    protected void mo6853a(int i, String str) {
        m6845b(i, str, null);
    }

    /* JADX INFO: renamed from: a */
    private boolean m6844a(C2488b c2488b, List<C2490d> list) {
        HashMap map = new HashMap();
        C2520a c2520a = null;
        for (C2490d c2490d : list) {
            int iM6695e = c2490d.m6695e();
            if (c2490d.m6708r()) {
                if (c2520a == null) {
                    c2520a = new C2520a(this.f6568b, this.f6569c);
                    c2520a.mo6918c(c2488b.m6671e());
                    if (c2488b.m6672f()) {
                        c2520a.mo6919e();
                    }
                }
                c2520a.mo6904a(iM6695e);
                c2520a.mo6913a(c2490d);
            } else {
                InterfaceC2524b interfaceC2524b = (InterfaceC2524b) map.get(Integer.valueOf(iM6695e));
                if (interfaceC2524b != null) {
                    interfaceC2524b.mo6913a(c2490d);
                } else {
                    C2522c c2522c = new C2522c(this.f6568b, this.f6569c);
                    if (c2488b.m6672f()) {
                        c2522c.mo6919e();
                    }
                    c2522c.mo6918c(c2488b.m6671e());
                    c2522c.mo6916a(this);
                    c2522c.mo6904a(c2490d.m6695e());
                    c2522c.mo6913a(c2490d);
                    map.put(Integer.valueOf(c2490d.m6695e()), c2522c);
                }
            }
        }
        if (c2520a != null) {
            if (map.containsKey(Integer.valueOf(c2520a.mo6920f()))) {
                C2521b c2521b = new C2521b(this.f6568b, this.f6569c);
                c2521b.m6914a(c2520a);
                c2521b.m6915a((C2522c) map.get(Integer.valueOf(c2520a.mo6920f())));
                c2521b.mo6904a(c2520a.mo6920f());
                c2521b.mo6916a(this);
                c2521b.mo6918c(c2488b.m6671e());
                if (c2488b.m6672f()) {
                    c2521b.mo6919e();
                }
                map.put(Integer.valueOf(c2520a.mo6920f()), c2521b);
            } else {
                c2520a.mo6916a(this);
                map.put(Integer.valueOf(c2520a.mo6920f()), c2520a);
            }
        }
        this.f6554f.addAll(map.values());
        if (this.f6554f.size() > 1) {
            Collections.sort(this.f6554f, new Comparator() { // from class: io.dcloud.h.c.c.e.a$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return AbstractC2510a.m6840a((InterfaceC2524b) obj, (InterfaceC2524b) obj2);
                }
            });
            return false;
        }
        if (map.size() == 1) {
            return false;
        }
        m6847c(-5020, AOLErrorUtil.getErrorMsg(-5020));
        return true;
    }

    /* JADX INFO: renamed from: b */
    private void m6845b(int i, String str, JSONArray jSONArray) {
        if (this.f6563o) {
            return;
        }
        this.f6563o = true;
        C2668e.m7494b("this slot:all fail");
        this.f6558j.removeMessages(3);
        mo6854a(i, str, jSONArray);
    }

    /* JADX INFO: renamed from: b */
    private void m6846b(List<DCBaseAOL> list) {
        if (this.f6563o) {
            return;
        }
        this.f6563o = true;
        if (C2665b.f7214a) {
            int i = 0;
            for (DCBaseAOL dCBaseAOL : list) {
                C2668e.m7492a("success!index:" + i + ";ad:" + dCBaseAOL.toString() + ";type:" + dCBaseAOL.getType() + ",id:" + dCBaseAOL.getSlotId() + ",isbid:" + dCBaseAOL.isSlotSupportBidding() + ",bidPrice:" + dCBaseAOL.mo6894r());
                i++;
            }
        }
        this.f6558j.removeMessages(3);
        m6842a(list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public static /* synthetic */ int m6840a(InterfaceC2524b interfaceC2524b, InterfaceC2524b interfaceC2524b2) {
        return Integer.compare(interfaceC2524b.mo6920f(), interfaceC2524b2.mo6920f());
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2511b
    /* JADX INFO: renamed from: a */
    public Activity mo6852a() {
        return this.f6569c;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a
    /* JADX INFO: renamed from: a */
    public void mo6856a(InterfaceC2524b interfaceC2524b) {
        m6850i();
    }

    /* JADX INFO: renamed from: a */
    private void m6843a(JSONArray jSONArray) {
        if (this.f6557i) {
            m6845b(-5005, AOLErrorUtil.getErrorMsg(-5018), jSONArray);
        } else {
            m6845b(-5005, AOLErrorUtil.getErrorMsg(-5005), jSONArray);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6842a(List<DCBaseAOL> list) {
        if (list.size() > 0) {
            Iterator<DCBaseAOL> it = list.iterator();
            while (it.hasNext()) {
                this.f6565q.add(it.next().getSlotId());
            }
        }
        mo6859c(list);
    }
}
