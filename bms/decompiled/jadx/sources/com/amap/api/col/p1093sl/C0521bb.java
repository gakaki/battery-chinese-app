package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0717ii;
import com.amap.api.maps.AMapException;
import com.taobao.weex.performance.WXInstanceApm;
import java.util.Hashtable;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bb */
/* JADX INFO: compiled from: OfflineInitHandlerAbstract.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0521bb extends AbstractC0543bx<String, C0520ba> {
    @Override // com.amap.api.col.p1093sl.AbstractC0543bx
    /* JADX INFO: renamed from: a */
    protected final String mo1066a() {
        return "016";
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0543bx
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ C0520ba mo1065a(JSONObject jSONObject) throws AMapException {
        return m1064b(jSONObject);
    }

    public C0521bb(Context context, String str) {
        super(context, str);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0543bx
    /* JADX INFO: renamed from: a */
    protected final JSONObject mo1067a(C0717ii.b bVar) {
        if (bVar == null || bVar.f1511f == null) {
            return null;
        }
        return bVar.f1511f.optJSONObject("016");
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0543bx
    /* JADX INFO: renamed from: b */
    protected final Map<String, String> mo1068b() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put("mapver", this.f480a);
        return hashtable;
    }

    /* JADX INFO: renamed from: b */
    private static C0520ba m1064b(JSONObject jSONObject) throws AMapException {
        C0520ba c0520ba = new C0520ba();
        try {
            String strOptString = jSONObject.optString("update", "");
            if (strOptString.equals(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT)) {
                c0520ba.m1062a(false);
            } else if (strOptString.equals("1")) {
                c0520ba.m1062a(true);
            }
            c0520ba.m1061a(jSONObject.optString("version", ""));
        } catch (Throwable th) {
            C0759jx.m2895c(th, "OfflineInitHandlerAbstract", "loadData parseJson");
        }
        return c0520ba;
    }
}
