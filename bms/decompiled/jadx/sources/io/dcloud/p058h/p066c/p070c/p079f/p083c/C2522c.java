package io.dcloud.p058h.p066c.p070c.p079f.p083c;

import android.app.Activity;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.api.custom.UniAdCustomAdapter;
import io.dcloud.p058h.p066c.p067b.p068a.C2483a;
import io.dcloud.p058h.p066c.p070c.p071a.C2487a;
import io.dcloud.p058h.p066c.p070c.p071a.C2489c;
import io.dcloud.p058h.p066c.p070c.p071a.C2490d;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a;
import io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a;
import io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.poly.base.utils.C2664a;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.c.c */
/* JADX INFO: loaded from: classes.dex */
public class C2522c implements InterfaceC2524b, AbstractC2510a.a {

    /* JADX INFO: renamed from: j */
    protected DCBaseAOL f6608j;

    /* JADX INFO: renamed from: o */
    protected int f6613o;

    /* JADX INFO: renamed from: q */
    private InterfaceC2523a f6615q;

    /* JADX INFO: renamed from: r */
    protected final DCloudAOLSlot f6616r;

    /* JADX INFO: renamed from: s */
    protected final Activity f6617s;

    /* JADX INFO: renamed from: a */
    private boolean f6599a = false;

    /* JADX INFO: renamed from: b */
    protected volatile boolean f6600b = false;

    /* JADX INFO: renamed from: c */
    private final List<C2490d> f6601c = new ArrayList();

    /* JADX INFO: renamed from: d */
    private final AtomicInteger f6602d = new AtomicInteger(0);

    /* JADX INFO: renamed from: e */
    private final b f6603e = new b();

    /* JADX INFO: renamed from: f */
    protected List<DCBaseAOL> f6604f = new ArrayList();

    /* JADX INFO: renamed from: g */
    protected List<DCBaseAOLLoader> f6605g = new ArrayList();

    /* JADX INFO: renamed from: h */
    protected List<DCBaseAOLLoader> f6606h = new ArrayList();

    /* JADX INFO: renamed from: i */
    protected Map<DCBaseAOL, List<? extends DCBaseAOL>> f6607i = new HashMap();

    /* JADX INFO: renamed from: k */
    protected List<DCBaseAOL> f6609k = new ArrayList();

    /* JADX INFO: renamed from: l */
    private final List<Integer> f6610l = new ArrayList();

    /* JADX INFO: renamed from: m */
    private final Map<Integer, AtomicInteger> f6611m = new HashMap();

    /* JADX INFO: renamed from: n */
    private final List<C2489c> f6612n = new ArrayList();

    /* JADX INFO: renamed from: p */
    protected boolean f6614p = false;

    /* JADX INFO: renamed from: t */
    protected int f6618t = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: u */
    private String f6619u = "";

    /* JADX INFO: renamed from: io.dcloud.h.c.c.f.c.c$b */
    private static class b {

        /* JADX INFO: renamed from: a */
        private Integer f6620a;

        /* JADX INFO: renamed from: b */
        private Integer f6621b;

        private b() {
            this.f6620a = 0;
            this.f6621b = 0;
        }

        /* JADX INFO: renamed from: a */
        public boolean m6940a(Integer num) {
            return (num.compareTo(this.f6620a) >= 0) && (num.compareTo(this.f6621b) <= 0);
        }

        /* JADX INFO: renamed from: b */
        public boolean m6941b(Integer num) {
            return num.compareTo(this.f6621b) <= 0;
        }

        /* JADX INFO: renamed from: c */
        public void m6942c(Integer num) {
            if (m6940a(num)) {
                return;
            }
            if (num.intValue() > this.f6621b.intValue()) {
                this.f6621b = num;
            } else if (num.intValue() < this.f6620a.intValue()) {
                this.f6620a = num;
            }
        }

        public String toString() {
            return String.format("[%s, %s]", this.f6620a, this.f6621b);
        }
    }

    public C2522c(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        this.f6616r = dCloudAOLSlot;
        this.f6617s = activity;
    }

    /* JADX INFO: renamed from: b */
    private void m6930b() {
        C2668e.m7498d("ordered request list");
        m6933n();
        if (mo6923k()) {
            m6938p();
        }
    }

    /* JADX INFO: renamed from: o */
    private void m6934o() {
        if (!mo6907d()) {
            ArrayList arrayList = new ArrayList();
            if (this.f6607i.size() > 0) {
                if (this.f6610l.size() <= 0) {
                    for (List<? extends DCBaseAOL> list : this.f6607i.values()) {
                        if (list != null) {
                            arrayList.addAll(list);
                        }
                        if (arrayList.size() >= this.f6616r.getCount()) {
                            break;
                        }
                    }
                } else {
                    for (Integer num : this.f6610l) {
                        for (DCBaseAOL dCBaseAOL : this.f6604f) {
                            if (dCBaseAOL.m7440u() == num.intValue()) {
                                List<? extends DCBaseAOL> list2 = this.f6607i.get(dCBaseAOL);
                                if (list2 != null) {
                                    arrayList.addAll(list2);
                                }
                                if (arrayList.size() >= this.f6616r.getCount()) {
                                    break;
                                }
                            }
                        }
                        if (m6928a(num) > 0) {
                            break;
                        }
                    }
                }
            }
            if (!arrayList.isEmpty()) {
                if (arrayList.size() >= this.f6616r.getCount()) {
                    this.f6609k.addAll(arrayList.subList(0, this.f6616r.getCount()));
                    m6939q();
                } else if (mo6923k()) {
                    this.f6609k.addAll(arrayList);
                    m6939q();
                }
            }
        }
        mo6910r();
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6904a(int i) {
        this.f6618t = i;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6913a(C2490d c2490d) {
        this.f6603e.m6942c(Integer.valueOf(c2490d.m6693c()));
        this.f6601c.add(c2490d);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6916a(InterfaceC2523a interfaceC2523a) {
        this.f6615q = interfaceC2523a;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6917a(String str) {
        this.f6619u = str;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: c */
    public int mo6906c() {
        if (!m6937m()) {
            DCBaseAOL dCBaseAOL = this.f6608j;
            if (dCBaseAOL != null) {
                return dCBaseAOL.mo6894r();
            }
            return -1;
        }
        List<DCBaseAOL> list = this.f6609k;
        if (list == null || list.isEmpty()) {
            return -1;
        }
        C2664a.m7477a(this.f6609k);
        return this.f6609k.get(r0.size() - 1).mo6894r();
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: c */
    public void mo6918c(int i) {
        this.f6613o = i;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: d */
    public boolean mo6907d() {
        return false;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: e */
    public void mo6919e() {
        if (this instanceof C2520a) {
            return;
        }
        this.f6599a = true;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: f */
    public int mo6920f() {
        return this.f6618t;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: g */
    public List<C2489c> mo6921g() {
        return this.f6612n;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: i */
    public List<DCBaseAOL> mo6922i() {
        if (m6937m()) {
            return this.f6609k;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.f6608j);
        return arrayList;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: k */
    public boolean mo6923k() {
        return this.f6614p || this.f6602d.get() <= 0;
    }

    /* JADX INFO: renamed from: l */
    protected void m6936l() {
        if (this.f6606h.isEmpty()) {
            return;
        }
        this.f6606h.removeAll(this.f6604f);
        this.f6606h.removeAll(this.f6605g);
        Iterator<DCBaseAOLLoader> it = this.f6606h.iterator();
        while (it.hasNext()) {
            this.f6612n.add(it.next().m7445C());
        }
        this.f6606h.clear();
    }

    /* JADX INFO: renamed from: m */
    boolean m6937m() {
        int i = this.f6613o;
        return i == 10 || i == 4;
    }

    /* JADX INFO: renamed from: r */
    protected void mo6910r() {
        if (mo6923k()) {
            if (this.f6604f.isEmpty()) {
                m6938p();
            }
        } else if (this.f6599a) {
            m6930b();
        }
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("print all slot cfg:level:");
        sb.append(this.f6618t);
        sb.append(";");
        for (C2490d c2490d : this.f6601c) {
            sb.append(c2490d.m6701k());
            sb.append(":");
            sb.append(c2490d.m6703m());
            sb.append(":show:");
            sb.append(c2490d.m6702l());
            sb.append(",");
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: f */
    private void m6932f(int i) {
        AtomicInteger atomicInteger = this.f6611m.get(Integer.valueOf(i));
        if (atomicInteger == null) {
            this.f6611m.put(Integer.valueOf(i), new AtomicInteger(0));
        } else {
            atomicInteger.decrementAndGet();
        }
    }

    /* JADX INFO: renamed from: p */
    protected void m6938p() {
        if (this.f6600b) {
            return;
        }
        C2668e.m7492a("current level load fail.level:" + this.f6618t);
        this.f6600b = true;
        m6936l();
        InterfaceC2523a interfaceC2523a = this.f6615q;
        if (interfaceC2523a != null) {
            interfaceC2523a.mo6856a(this);
        }
    }

    /* JADX INFO: renamed from: q */
    protected void m6939q() {
        if (this.f6600b) {
            return;
        }
        if (m6937m()) {
            C2668e.m7492a("current level load success.level:" + this.f6618t + ";count:" + this.f6609k.size());
        } else {
            C2668e.m7492a("current level load success.level:" + this.f6618t + ";slot:" + this.f6608j.getSlotId() + ";ss:" + this.f6608j.m7440u());
        }
        this.f6600b = true;
        m6936l();
        InterfaceC2523a interfaceC2523a = this.f6615q;
        if (interfaceC2523a != null) {
            interfaceC2523a.mo6858b(this);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: e */
    public void mo6908e(int i) {
        Iterator<C2490d> it = this.f6601c.iterator();
        while (it.hasNext()) {
            if (it.next().m6693c() <= i) {
                it.remove();
            }
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: a */
    public void mo6912a() {
        if (this.f6601c.isEmpty()) {
            m6938p();
            return;
        }
        if (this.f6614p) {
            m6938p();
            return;
        }
        m6931b(Operators.PLUS);
        if (mo6907d()) {
            m6929a(false);
            return;
        }
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        if (this.f6601c.size() > 1) {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (C2490d c2490d : this.f6601c) {
                this.f6602d.incrementAndGet();
                if (c2490d.m6707q()) {
                    try {
                        int iM6705o = c2490d.m6705o();
                        if (iM6705o > 0) {
                            jSONObject.put(c2490d.m6703m(), iM6705o);
                        }
                        int iM6696f = c2490d.m6696f();
                        if (iM6696f > 0) {
                            JSONArray jSONArray = new JSONArray();
                            jSONArray.put(c2490d.m6701k());
                            jSONArray.put(iM6696f);
                            jSONObject2.put(c2490d.m6703m(), jSONArray);
                        }
                    } catch (Exception unused) {
                    }
                }
                linkedHashMap.put(c2490d.m6703m(), c2490d);
            }
            if (jSONObject.length() <= 0 && jSONObject2.length() <= 0) {
                if (this.f6599a) {
                    m6930b();
                    return;
                } else {
                    m6929a(false);
                    return;
                }
            }
            List<String> listM7471a = C2664a.m7471a(this.f6617s, new ArrayList(linkedHashMap.keySet()), this.f6616r.getAdpid(), jSONObject, jSONObject2);
            this.f6601c.clear();
            Iterator<String> it = listM7471a.iterator();
            while (it.hasNext()) {
                C2490d c2490d2 = (C2490d) linkedHashMap.get(it.next());
                if (c2490d2 != null) {
                    this.f6601c.add(c2490d2);
                }
            }
            if (this.f6599a) {
                m6930b();
                return;
            } else {
                m6929a(true);
                return;
            }
        }
        this.f6602d.incrementAndGet();
        m6930b();
    }

    /* JADX INFO: renamed from: n */
    private void m6933n() {
        if (this.f6614p || this.f6600b) {
            return;
        }
        if (this.f6601c.size() > 0) {
            C2490d c2490dRemove = this.f6601c.remove(0);
            DCBaseAOLLoader dCBaseAOLLoaderM6935b = m6935b(c2490dRemove);
            if (dCBaseAOLLoaderM6935b == null) {
                C2668e.m7494b("load sub slot fail cfg:" + c2490dRemove.toString());
                this.f6602d.decrementAndGet();
                m6933n();
                return;
            }
            dCBaseAOLLoaderM6935b.m7447a(this);
            this.f6606h.add(dCBaseAOLLoaderM6935b);
            dCBaseAOLLoaderM6935b.m7446a(c2490dRemove);
            dCBaseAOLLoaderM6935b.m7433d(this.f6619u);
            dCBaseAOLLoaderM6935b.m7450a((Map<String, Object>) null);
            return;
        }
        m6938p();
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: h */
    public void mo6909h() {
        this.f6614p = true;
        if (this.f6600b) {
            return;
        }
        m6936l();
        if (this.f6604f.isEmpty()) {
            m6938p();
            return;
        }
        Collections.sort(this.f6604f, new Comparator() { // from class: io.dcloud.h.c.c.f.c.c$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return C2522c.m6927a((DCBaseAOL) obj, (DCBaseAOL) obj2);
            }
        });
        if (m6937m()) {
            ArrayList arrayList = new ArrayList();
            Iterator<DCBaseAOL> it = this.f6604f.iterator();
            while (it.hasNext()) {
                List<? extends DCBaseAOL> list = this.f6607i.get(it.next());
                if (list != null) {
                    arrayList.addAll(list);
                }
                if (arrayList.size() >= this.f6616r.getCount()) {
                    break;
                }
            }
            if (arrayList.size() > 0) {
                if (arrayList.size() > this.f6616r.getCount()) {
                    this.f6609k.addAll(arrayList.subList(0, this.f6616r.getCount()));
                } else {
                    this.f6609k.addAll(arrayList);
                }
                m6939q();
                return;
            }
            m6938p();
            return;
        }
        this.f6608j = this.f6604f.get(0);
        m6939q();
    }

    /* JADX INFO: renamed from: b */
    protected DCBaseAOLLoader m6935b(C2490d c2490d) {
        InterfaceC2523a interfaceC2523a;
        IAdAdapter iAdAdapterM7411b = C2649a.m7407b().m7411b(c2490d.m6701k());
        C2487a c2487aM6751a = C2491a.m6744a().m6751a(c2490d.m6701k());
        if (iAdAdapterM7411b == null && !C2649a.m7407b().m7410a(c2490d.m6701k())) {
            if (c2487aM6751a != null && c2487aM6751a.m6665g()) {
                try {
                    Object objNewInstance = Class.forName(c2487aM6751a.m6662d()).newInstance();
                    if (objNewInstance instanceof UniAdCustomAdapter) {
                        C2649a.m7407b().m7409a(c2490d.m6701k(), (UniAdCustomAdapter) objNewInstance);
                        iAdAdapterM7411b = (UniAdCustomAdapter) objNewInstance;
                    }
                } catch (Exception unused) {
                }
            } else if (this.f6613o == 1 && (iAdAdapterM7411b = C2649a.m7407b().m7411b("dcloud")) == null) {
                iAdAdapterM7411b = new C2483a();
                C2649a.m7407b().m7409a("dcloud", iAdAdapterM7411b);
            }
        }
        if (iAdAdapterM7411b == null || !iAdAdapterM7411b.isSupport()) {
            return null;
        }
        if (c2490d.m6701k().equalsIgnoreCase("dcloud") && (interfaceC2523a = this.f6615q) != null) {
            DCBaseAOLLoader dCBaseAOLLoaderMo6857b = interfaceC2523a.mo6857b();
            dCBaseAOLLoaderMo6857b.setPlatform(null, "dcloud");
            return dCBaseAOLLoaderMo6857b;
        }
        DCBaseAOLLoader ad = iAdAdapterM7411b.getAd(this.f6617s, this.f6616r);
        if (c2487aM6751a == null || ad == null) {
            return null;
        }
        if (c2487aM6751a.m6665g()) {
            ad.m7448a(c2487aM6751a.m6654a(), iAdAdapterM7411b, c2487aM6751a.m6663e());
        } else {
            ad.m7449a(c2487aM6751a.m6654a(), c2487aM6751a.m6658b());
            if (c2487aM6751a.m6664f() != null) {
                ad.setPlatform(c2487aM6751a.m6664f(), c2487aM6751a.m6660c());
            }
        }
        return ad;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2524b
    /* JADX INFO: renamed from: b */
    public boolean mo6905b(int i) {
        return this.f6603e.m6941b(Integer.valueOf(i));
    }

    /* JADX INFO: renamed from: b */
    private void m6931b(String str) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 70; i++) {
            sb.append(str);
        }
        C2668e.m7498d(sb.toString());
    }

    /* JADX INFO: renamed from: a */
    private void m6929a(boolean z) {
        AtomicInteger atomicInteger;
        this.f6602d.set(0);
        ArrayList<DCBaseAOLLoader> arrayList = new ArrayList();
        int i = 0;
        for (C2490d c2490d : this.f6601c) {
            DCBaseAOLLoader dCBaseAOLLoaderM6935b = m6935b(c2490d);
            if (dCBaseAOLLoaderM6935b != null) {
                this.f6602d.incrementAndGet();
                if (z) {
                    c2490d.m6691a(i);
                    i++;
                }
                dCBaseAOLLoaderM6935b.m7446a(c2490d);
                dCBaseAOLLoaderM6935b.m7447a(this);
                arrayList.add(dCBaseAOLLoaderM6935b);
                if (!this.f6610l.contains(Integer.valueOf(c2490d.m6702l()))) {
                    this.f6610l.add(Integer.valueOf(c2490d.m6702l()));
                }
                if (this.f6611m.containsKey(Integer.valueOf(c2490d.m6702l()))) {
                    atomicInteger = this.f6611m.get(Integer.valueOf(c2490d.m6702l()));
                } else {
                    atomicInteger = new AtomicInteger(0);
                }
                atomicInteger.incrementAndGet();
                this.f6611m.put(Integer.valueOf(c2490d.m6702l()), atomicInteger);
            } else {
                C2668e.m7494b("load sub slot fail cfg:" + c2490d.toString());
            }
        }
        C2668e.m7492a("level start load.current:" + this.f6618t + ",valid ads:" + arrayList.size());
        if (arrayList.size() > 0) {
            if (this.f6610l.size() > 1) {
                Collections.sort(this.f6610l);
            }
            this.f6606h.addAll(arrayList);
            for (DCBaseAOLLoader dCBaseAOLLoader : arrayList) {
                dCBaseAOLLoader.m7433d(this.f6619u);
                dCBaseAOLLoader.m7450a((Map<String, Object>) null);
            }
            return;
        }
        m6938p();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public static /* synthetic */ int m6927a(DCBaseAOL dCBaseAOL, DCBaseAOL dCBaseAOL2) {
        return Integer.compare(dCBaseAOL.m7440u(), dCBaseAOL2.m7440u());
    }

    /* JADX INFO: renamed from: a */
    public void mo6863a(DCBaseAOLLoader dCBaseAOLLoader, List<? extends DCBaseAOL> list, C2489c c2489c) {
        if (!this.f6619u.equalsIgnoreCase(dCBaseAOLLoader.m7439t()) || this.f6614p || this.f6600b) {
            return;
        }
        this.f6602d.decrementAndGet();
        this.f6604f.add(dCBaseAOLLoader);
        this.f6612n.add(c2489c);
        m6932f(dCBaseAOLLoader.m7440u());
        C2668e.m7498d("level ad load success!current sub slot:" + dCBaseAOLLoader.getSlotId() + ";ss;" + dCBaseAOLLoader.m7440u() + ";type;" + dCBaseAOLLoader.getType());
        if (m6937m()) {
            this.f6607i.put(dCBaseAOLLoader, list);
        }
        if (!m6937m()) {
            if (!mo6907d()) {
                if (this.f6610l.size() > 1 && !this.f6599a) {
                    for (Integer num : this.f6610l) {
                        if (dCBaseAOLLoader.m7440u() > num.intValue()) {
                            C2668e.m7492a("check ss smaller than this.ss:" + num + ";unfinished ss count:" + m6928a(num));
                            if (m6928a(num) > 0) {
                                break;
                            }
                        }
                    }
                    this.f6608j = dCBaseAOLLoader;
                    m6939q();
                } else {
                    this.f6608j = dCBaseAOLLoader;
                    m6939q();
                }
            }
            mo6910r();
        } else if (this.f6599a) {
            this.f6609k.addAll(list);
            m6939q();
            mo6910r();
        } else {
            m6934o();
        }
        m6931b(Operators.SUB);
    }

    /* JADX INFO: renamed from: a */
    private int m6928a(Integer num) {
        AtomicInteger atomicInteger = this.f6611m.get(num);
        if (atomicInteger == null) {
            return 0;
        }
        return atomicInteger.get();
    }

    /* JADX INFO: renamed from: a */
    public void mo6862a(DCBaseAOLLoader dCBaseAOLLoader, C2489c c2489c) {
        if (!this.f6619u.equalsIgnoreCase(dCBaseAOLLoader.m7439t()) || this.f6614p || this.f6600b) {
            return;
        }
        this.f6602d.decrementAndGet();
        this.f6605g.add(dCBaseAOLLoader);
        this.f6612n.add(c2489c);
        m6932f(dCBaseAOLLoader.m7440u());
        C2668e.m7494b("level ad load fail.current sub slot:" + dCBaseAOLLoader.getSlotId() + ";ss:" + dCBaseAOLLoader.m7440u() + ";type:" + dCBaseAOLLoader.getType());
        if (m6937m()) {
            m6934o();
        } else {
            if (this.f6610l.size() > 1 && !this.f6599a && !mo6907d() && this.f6604f.size() > 0) {
                for (Integer num : this.f6610l) {
                    if (dCBaseAOLLoader.m7440u() <= num.intValue()) {
                        Iterator<DCBaseAOL> it = this.f6604f.iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                break;
                            }
                            DCBaseAOL next = it.next();
                            if (next.m7440u() == num.intValue()) {
                                C2668e.m7494b("check ss large than this.slot:" + next.getSlotId() + ";ss:" + next.m7440u());
                                this.f6608j = next;
                                m6939q();
                                break;
                            }
                        }
                        if (m6928a(num) > 0) {
                            break;
                        }
                    } else if (dCBaseAOLLoader.m7440u() > num.intValue()) {
                        C2668e.m7494b("check ss smaller than this.ss:" + num + ";unfinished ss count:" + m6928a(num));
                        if (m6928a(num) > 0) {
                            break;
                        }
                    } else {
                        continue;
                    }
                }
            }
            mo6910r();
        }
        m6931b(Operators.SUB);
    }
}
