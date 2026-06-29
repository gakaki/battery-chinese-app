package io.dcloud.p058h.p066c.p070c.p072b.p073b;

import android.content.Context;
import android.text.TextUtils;
import android.util.Base64;
import io.dcloud.common.util.net.NetWork;
import io.dcloud.p058h.p059a.p061d.p062b.C2461a;
import io.dcloud.p058h.p059a.p061d.p062b.C2470j;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.p058h.p066c.p070c.p072b.p074c.C2497a;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2502e;
import io.dcloud.p058h.p066c.p070c.p076c.C2506a;
import io.dcloud.p058h.p066c.p070c.p076c.C2507b;
import io.dcloud.p058h.p066c.p070c.p076c.InterfaceC2508c;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import io.dcloud.sdk.poly.base.utils.C2664a;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.c */
/* JADX INFO: loaded from: classes.dex */
public class C2494c implements InterfaceC2508c {

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.c$a */
    class a extends ArrayList<C2506a.a> {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ int f6511a;

        a(int i) {
            this.f6511a = i;
            addAll(i != 1 ? C2507b.f6550e : C2507b.f6549d);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.c$b */
    class b implements C2506a.b {

        /* JADX INFO: renamed from: a */
        String[] f6513a = new String[1];

        /* JADX INFO: renamed from: b */
        final /* synthetic */ InterfaceC2508c.a[] f6514b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6515c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ HashMap f6516d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ Context f6517e;

        b(InterfaceC2508c.a[] aVarArr, String str, HashMap map, Context context) {
            this.f6514b = aVarArr;
            this.f6515c = str;
            this.f6516d = map;
            this.f6517e = context;
        }

        @Override // io.dcloud.p058h.p066c.p070c.p076c.C2506a.b
        /* JADX INFO: renamed from: a */
        public void mo6768a(C2506a.a aVar) {
        }

        @Override // io.dcloud.p058h.p066c.p070c.p076c.C2506a.b
        /* JADX INFO: renamed from: b */
        public boolean mo6769b(C2506a.a aVar) {
            byte[] bArrM6552a = C2476d.m6552a(aVar.m6833b(), this.f6515c, (HashMap<String, String>) this.f6516d, this.f6513a);
            if (bArrM6552a == null) {
                return false;
            }
            try {
                C2497a c2497a = new C2497a(new String(bArrM6552a));
                if (c2497a.has("7C61656D")) {
                    C2494c.this.m6772a(c2497a, this.f6517e);
                }
                if (!c2497a.has("6C697C69")) {
                    for (InterfaceC2508c.a aVar2 : this.f6514b) {
                        aVar2.mo6752a(-1, AOLErrorUtil.getErrorMsg(-5007));
                    }
                    return true;
                }
                c2497a.put("6C697C69", new C2497a(new String(C2461a.m6451a(Base64.decode(c2497a.getString("6C697C69"), 2), C2502e.m6811b(), C2502e.m6809a()))));
                for (InterfaceC2508c.a aVar3 : this.f6514b) {
                    aVar3.mo6754a(c2497a);
                }
                return true;
            } catch (Exception e) {
                e.printStackTrace();
                for (InterfaceC2508c.a aVar4 : this.f6514b) {
                    aVar4.mo6752a(-1, AOLErrorUtil.getErrorMsg(-5007));
                }
                return true;
            }
        }

        @Override // io.dcloud.p058h.p066c.p070c.p076c.C2506a.b
        public void onNoOnePicked() {
            for (InterfaceC2508c.a aVar : this.f6514b) {
                aVar.mo6752a(-1, this.f6513a[0]);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public /* synthetic */ void m6770b(Context context, int i, InterfaceC2508c.a[] aVarArr) {
        String strEncode;
        String strEncodeToString = Base64.encodeToString(C2461a.m6452b(C2470j.m6528a(new C2497a(C2496e.m6777a(context)).toString()), C2502e.m6811b(), C2502e.m6809a()), 2);
        C2668e.m7497c("uniAd-msg", strEncodeToString);
        try {
            strEncode = URLEncoder.encode(strEncodeToString, "utf-8");
        } catch (UnsupportedEncodingException unused) {
            strEncode = null;
        }
        String str = "edata=" + strEncode;
        HashMap map = new HashMap();
        map.put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded;charset=utf-8");
        C2506a.m6828a().m6830a(context, new a(i), i != 1 ? "ThirdConfig" : "Splash", new b(aVarArr, str, map, context));
    }

    @Override // io.dcloud.p058h.p066c.p070c.p076c.InterfaceC2508c
    /* JADX INFO: renamed from: a */
    public void mo6771a(final Context context, final int i, final InterfaceC2508c.a... aVarArr) {
        if (C2482a.m6616d().m6621b() != null && !TextUtils.isEmpty(C2482a.m6616d().m6621b().getAdId()) && !TextUtils.isEmpty(C2482a.m6616d().m6621b().getAppId())) {
            C2478f.m6557a().m6558a(new Runnable() { // from class: io.dcloud.h.c.c.b.b.c$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m6770b(context, i, aVarArr);
                }
            });
            return;
        }
        for (InterfaceC2508c.a aVar : aVarArr) {
            aVar.mo6752a(-5016, AOLErrorUtil.getErrorMsg(-5016));
        }
    }

    /* JADX INFO: renamed from: a */
    protected void m6772a(C2497a c2497a, Context context) {
        long j;
        try {
            j = Long.parseLong(C2664a.m7482c(context));
        } catch (Exception unused) {
            j = 0;
        }
        long jOptLong = c2497a.optLong("7C61656D");
        if (j > 0 && jOptLong > 0 && !C2664a.m7478a(j * 1000, 1000 * jOptLong)) {
            C2664a.m7473a(context);
        }
        C2664a.m7475a(context, String.valueOf(jOptLong));
    }
}
