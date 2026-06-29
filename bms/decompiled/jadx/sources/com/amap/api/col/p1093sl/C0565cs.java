package com.amap.api.col.p1093sl;

import android.content.Context;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import java.util.Hashtable;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.cs */
/* JADX INFO: compiled from: CustomStyleRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0565cs extends AbstractC0707hz<String, a> {

    /* JADX INFO: renamed from: f */
    private String f533f;

    /* JADX INFO: renamed from: g */
    private String f534g;

    /* JADX INFO: renamed from: h */
    private String f535h;

    /* JADX INFO: renamed from: i */
    private final String f536i;

    /* JADX INFO: renamed from: j */
    private boolean f537j;

    /* JADX INFO: renamed from: k */
    private String f538k;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.cs$a */
    /* JADX INFO: compiled from: CustomStyleRequest.java */
    public static class a {

        /* JADX INFO: renamed from: a */
        public byte[] f539a;

        /* JADX INFO: renamed from: b */
        public int f540b = -1;

        /* JADX INFO: renamed from: c */
        public String f541c = null;

        /* JADX INFO: renamed from: d */
        public boolean f542d = false;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: a */
    protected final /* bridge */ /* synthetic */ a mo1270a(String str) throws C0706hy {
        return null;
    }

    /* JADX INFO: renamed from: b */
    public final void m1272b(String str) {
        this.f538k = str;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: c */
    protected final String mo1273c() {
        return null;
    }

    /* JADX INFO: renamed from: c */
    public final void m1274c(String str) {
        this.f533f = str;
    }

    /* JADX INFO: renamed from: d */
    public final void m1275d(String str) {
        this.f535h = str;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final boolean isSupportIPV6() {
        return true;
    }

    public C0565cs(Context context, String str) {
        super(context, str);
        this.f534g = "1.0";
        this.f535h = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        this.f536i = "lastModified";
        this.f537j = false;
        this.f538k = null;
        this.f1390d = "/map/styles";
        this.f1391e = true;
    }

    public C0565cs(Context context, String str, boolean z) {
        super(context, str);
        this.f534g = "1.0";
        this.f535h = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        this.f536i = "lastModified";
        this.f538k = null;
        this.f537j = z;
        if (z) {
            this.f1390d = "/sdk/map/styles";
            this.isPostFlag = false;
        } else {
            this.f1390d = "/map/styles";
        }
        this.f1391e = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public a mo1269a(C0793ld c0793ld) throws C0706hy {
        List<String> list;
        if (c0793ld == null) {
            return null;
        }
        a aVarMo1271a = mo1271a(c0793ld.f2185a);
        aVarMo1271a.f542d = aVarMo1271a.f539a != null;
        if (c0793ld.f2186b == null || !c0793ld.f2186b.containsKey("lastModified") || (list = c0793ld.f2186b.get("lastModified")) == null || list.size() <= 0) {
            return aVarMo1271a;
        }
        aVarMo1271a.f541c = list.get(0);
        return aVarMo1271a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public a mo1271a(byte[] bArr) throws C0706hy {
        a aVar = new a();
        aVar.f539a = bArr;
        if (this.f537j && bArr != null) {
            if (bArr.length == 0) {
                aVar.f539a = null;
            } else if (aVar.f539a.length <= 1024) {
                try {
                    if (new String(bArr, "utf-8").contains("errcode")) {
                        aVar.f539a = null;
                    }
                } catch (Exception e) {
                    C0759jx.m2895c(e, "CustomStyleRequest", "loadData");
                }
            }
        }
        return aVar;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0707hz, com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getRequestHead() {
        C0728it c0728itM1529a = C0598dy.m1529a();
        String strM2635b = c0728itM1529a != null ? c0728itM1529a.m2635b() : null;
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(IWebview.USER_AGENT, C0883x.f2756c);
        hashtable.put("Accept-Encoding", "gzip");
        hashtable.put("platinfo", String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s", strM2635b, "3dmap"));
        hashtable.put("x-INFO", C0719ik.m2482a(this.f1389c));
        hashtable.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(this.f1389c));
        hashtable.put("logversion", "2.1");
        return hashtable;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0576dc, com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(this.f1389c));
        if (!this.f537j) {
            hashtable.put("output", "bin");
        } else {
            hashtable.put("sdkType", this.f538k);
        }
        hashtable.put("styleid", this.f533f);
        hashtable.put("protocol", this.f534g);
        hashtable.put("ispublic", "1");
        hashtable.put("lastModified", this.f535h);
        String strM2481a = C0719ik.m2481a();
        String strM2483a = C0719ik.m2483a(this.f1389c, strM2481a, C0729iu.m2667b(hashtable));
        hashtable.put("ts", strM2481a);
        hashtable.put("scode", strM2483a);
        return hashtable;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return "http://restsdk.amap.com/v4" + this.f1390d;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getIPV6URL() {
        return C0598dy.m1535a(getURL());
    }
}
