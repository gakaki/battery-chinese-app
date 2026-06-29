package com.amap.api.col.p1093sl;

import android.content.Context;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import java.util.Hashtable;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.t */
/* JADX INFO: compiled from: AuthRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0879t extends AbstractC0707hz<String, a> {

    /* JADX INFO: renamed from: f */
    private boolean f2707f;

    /* JADX INFO: renamed from: g */
    private int[] f2708g;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.t$a */
    /* JADX INFO: compiled from: AuthRequest.java */
    public static class a {

        /* JADX INFO: renamed from: b */
        public String f2710b;

        /* JADX INFO: renamed from: c */
        public String f2711c;

        /* JADX INFO: renamed from: a */
        public int f2709a = -1;

        /* JADX INFO: renamed from: d */
        public boolean f2712d = false;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: c */
    protected final String mo1273c() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final boolean isSupportIPV6() {
        return true;
    }

    public C0879t(Context context, String str) {
        super(context, str);
        this.f2707f = true;
        this.f2708g = new int[]{ADSim.INTISPLSH, 0, 10018, 10019, 10020, 10021, 10022, 10023};
        this.f1390d = "/feedback";
        this.isPostFlag = false;
        this.f2707f = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0039, code lost:
    
        r2.f2712d = true;
     */
    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public a mo1270a(String str) throws C0706hy {
        String strOptString;
        int iOptInt;
        String strOptString2;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.has("errcode")) {
                iOptInt = jSONObject.optInt("errcode");
                strOptString = jSONObject.optString("errmsg");
                strOptString2 = jSONObject.optString("errdetail");
            } else {
                strOptString = "";
                iOptInt = -1;
                strOptString2 = "";
            }
            a aVar = new a();
            aVar.f2709a = iOptInt;
            aVar.f2710b = strOptString;
            aVar.f2711c = strOptString2;
            int i = 0;
            aVar.f2712d = false;
            int[] iArr = this.f2708g;
            int length = iArr.length;
            while (true) {
                if (i >= length) {
                    break;
                }
                if (iArr[i] == iOptInt) {
                    break;
                }
                i++;
            }
            return aVar;
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0576dc, com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(this.f1389c));
        if (this.f2707f) {
            hashtable.put("pname", "3dmap");
        }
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
