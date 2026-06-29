package io.dcloud.p058h.p066c;

import android.content.Context;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.p058h.p066c.p070c.p072b.p073b.C2494c;
import io.dcloud.p058h.p066c.p070c.p076c.InterfaceC2508c;
import io.dcloud.p058h.p066c.p070c.p077d.C2509a;
import io.dcloud.sdk.core.DCloudAOLManager;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.core.util.AdUtil;
import io.dcloud.sdk.poly.base.utils.PrivacyManager;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.a */
/* JADX INFO: loaded from: classes.dex */
public class C2482a implements AOLLoader {

    /* JADX INFO: renamed from: a */
    private static volatile C2482a f6394a;

    /* JADX INFO: renamed from: b */
    private DCloudAOLManager.InitConfig f6395b;

    /* JADX INFO: renamed from: c */
    private InterfaceC2508c f6396c;

    /* JADX INFO: renamed from: d */
    private Context f6397d;

    /* JADX INFO: renamed from: f */
    private boolean f6399f = false;

    /* JADX INFO: renamed from: e */
    private C2509a f6398e = new C2509a();

    /* JADX INFO: renamed from: io.dcloud.h.c.a$a */
    class a extends C2491a.a {
        a(String str) {
            super(str);
        }

        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6625a(int i, String str) {
        }

        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6626a(JSONObject jSONObject) {
        }
    }

    private C2482a() {
    }

    /* JADX INFO: renamed from: a */
    public InterfaceC2508c m6617a() {
        return this.f6396c;
    }

    /* JADX INFO: renamed from: a */
    public void m6619a(InterfaceC2508c interfaceC2508c) {
        this.f6396c = interfaceC2508c;
    }

    /* JADX INFO: renamed from: a */
    public void m6620a(DCloudAOLManager.InitConfig initConfig) {
        this.f6395b = initConfig;
    }

    /* JADX INFO: renamed from: b */
    public DCloudAOLManager.InitConfig m6621b() {
        return this.f6395b;
    }

    /* JADX INFO: renamed from: b */
    public void m6622b(Context context) {
        this.f6397d = context;
    }

    /* JADX INFO: renamed from: c */
    public Context m6623c() {
        return this.f6397d;
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader
    public boolean getPersonalAOL(Context context) {
        return AdUtil.getPersonalAd(context);
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader
    public void setPersonalAOL(Context context, boolean z) {
        AdUtil.setPersonalAd(context, z);
        Map<String, IAdAdapter> mapM7408a = C2649a.m7407b().m7408a();
        Iterator<String> it = mapM7408a.keySet().iterator();
        while (it.hasNext()) {
            mapM7408a.get(it.next()).setPersonalAd(z);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader
    public void setPrivacyConfig(DCloudAOLManager.PrivacyConfig privacyConfig) {
        PrivacyManager.getInstance().updateConfig(privacyConfig);
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader
    public void updatePrivacyConfig(Context context, JSONObject jSONObject) {
        if (jSONObject == null || jSONObject.length() <= 0) {
            return;
        }
        AdUtil.setCustomPrivacyConfig(context, jSONObject.toString());
        DCloudAOLManager.PrivacyConfig privacyConfig = AdUtil.getPrivacyConfig(jSONObject);
        Iterator<String> it = C2649a.m7407b().m7413c().iterator();
        while (it.hasNext()) {
            C2649a.m7407b().m7411b(it.next()).updatePrivacyConfig(privacyConfig);
        }
    }

    /* JADX INFO: renamed from: d */
    public static C2482a m6616d() {
        if (f6394a == null) {
            synchronized (C2482a.class) {
                if (f6394a == null) {
                    f6394a = new C2482a();
                    f6394a.f6396c = new C2494c();
                }
            }
        }
        return f6394a;
    }

    /* JADX INFO: renamed from: e */
    public void m6624e() {
        Context context = this.f6397d;
        if (context != null) {
            try {
                boolean z = true;
                if (1 != context.getPackageManager().getApplicationInfo(this.f6397d.getPackageName(), 128).metaData.getInt("UNIAD_ENV_TYPE")) {
                    z = false;
                }
                this.f6399f = z;
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6618a(Context context) {
        C2491a.m6744a().m6753a(context, 1, new a(""));
    }
}
