package io.dcloud.sdk.core.p097b;

import android.util.Log;
import io.dcloud.p058h.p066c.p067b.p069b.C2486b;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.util.Const;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: renamed from: io.dcloud.sdk.core.b.a */
/* JADX INFO: loaded from: classes.dex */
public class C2649a {

    /* JADX INFO: renamed from: a */
    private static volatile C2649a f7089a;

    /* JADX INFO: renamed from: b */
    private final Map<String, IAdAdapter> f7090b = new HashMap();

    /* JADX INFO: renamed from: c */
    private final Map<String, String> f7091c = new a();

    /* JADX INFO: renamed from: d */
    private final Map<String, String> f7092d;

    /* JADX INFO: renamed from: io.dcloud.sdk.core.b.a$a */
    class a extends HashMap<String, String> {
        a() {
            put(Const.TYPE_GG, "io.dcloud.sdk.poly.adapter.google.AdMobAdAdapter");
            put(Const.TYPE_PG, "io.dcloud.sdk.poly.adapter.pg.PGADAdapter");
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.core.b.a$b */
    class b extends HashMap<String, String> {
        b() {
            put(Const.TYPE_BD, "io.dcloud.sdk.poly.adapter.bd.BDAdAdapter");
            put(Const.TYPE_CSJ, "io.dcloud.sdk.poly.adapter.csj.CSJAdAdapter");
            put(Const.TYPE_GDT, "io.dcloud.sdk.poly.adapter.gdt.GDTADAdapter");
            put(Const.TYPE_SGM, "io.dcloud.sdk.poly.adapter.sgm.SGMADAdapter");
            put(Const.TYPE_KS, "io.dcloud.sdk.poly.adapter.ks.KSADAdapter");
            put(Const.TYPE_HW, "io.dcloud.sdk.poly.adapter.hw.HWAdAdapter");
            put(Const.TYPE_GM, "io.dcloud.sdk.poly.adapter.gm.DGMAdAdapter");
            putAll(C2649a.this.f7091c);
            put(Const.TYPE_WM, C2486b.class.getName());
        }
    }

    private C2649a() {
        b bVar = new b();
        this.f7092d = bVar;
        for (String str : bVar.keySet()) {
            IAdAdapter iAdAdapterM7405a = m7405a(this.f7092d.get(str), str);
            if (iAdAdapterM7405a != null) {
                this.f7090b.put(str, iAdAdapterM7405a);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public Map<String, IAdAdapter> m7408a() {
        return this.f7090b;
    }

    /* JADX INFO: renamed from: c */
    public String m7412c(String str) {
        return this.f7091c.containsKey(str) ? Const.PROVIDER_TYPE_GLOBAL : Const.PROVIDER_TYPE_CHINA;
    }

    /* JADX INFO: renamed from: b */
    public static C2649a m7407b() {
        if (f7089a == null) {
            synchronized (C2649a.class) {
                if (f7089a == null) {
                    f7089a = new C2649a();
                }
            }
        }
        return f7089a;
    }

    /* JADX INFO: renamed from: c */
    public List<String> m7413c() {
        ArrayList arrayList = new ArrayList();
        try {
            arrayList.addAll(this.f7090b.keySet());
        } catch (Exception unused) {
        }
        if (!arrayList.contains("dcloud")) {
            arrayList.add("dcloud");
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    private IAdAdapter m7405a(String str, String str2) {
        try {
            IAdAdapter iAdAdapter = (IAdAdapter) Class.forName(str).newInstance();
            if (!iAdAdapter.getAdapterSDKVersion().equalsIgnoreCase("1.9.9.82272")) {
                Log.e("uni-AD", str2 + " adapter version not match");
            }
            if (iAdAdapter.getSDKVersion() != null) {
                C2668e.m7493a("uniAD", "SDKVersion:" + str2 + ":" + iAdAdapter.getSDKVersion());
            }
            return iAdAdapter;
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public IAdAdapter m7411b(String str) {
        return this.f7090b.get(str);
    }

    /* JADX INFO: renamed from: a */
    public boolean m7410a(String str) {
        return this.f7092d.containsKey(str);
    }

    /* JADX INFO: renamed from: a */
    public void m7409a(String str, IAdAdapter iAdAdapter) {
        this.f7090b.put(str, iAdAdapter);
    }
}
