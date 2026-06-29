package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0717ii;
import com.amap.api.maps.AMapException;
import com.amap.api.maps.offlinemap.OfflineMapProvince;
import java.util.Hashtable;
import java.util.List;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bg */
/* JADX INFO: compiled from: OfflineUpdateCityHandlerAbstract.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0526bg extends AbstractC0543bx<String, List<OfflineMapProvince>> {

    /* JADX INFO: renamed from: d */
    private Context f420d;

    @Override // com.amap.api.col.p1093sl.AbstractC0543bx
    /* JADX INFO: renamed from: a */
    protected final String mo1066a() {
        return "015";
    }

    /* JADX INFO: renamed from: a */
    public final void m1110a(Context context) {
        this.f420d = context;
    }

    public C0526bg(Context context, String str) {
        super(context, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // com.amap.api.col.p1093sl.AbstractC0543bx
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public List<OfflineMapProvince> mo1065a(JSONObject jSONObject) throws AMapException {
        try {
            if (this.f420d != null) {
                C0542bw.m1209c(jSONObject.toString(), this.f420d);
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "OfflineUpdateCityHandlerAbstract", "loadData jsonInit");
            th.printStackTrace();
        }
        try {
            Context context = this.f420d;
            if (context != null) {
                return C0542bw.m1200a(jSONObject, context);
            }
            return null;
        } catch (JSONException e) {
            C0759jx.m2895c(e, "OfflineUpdateCityHandlerAbstract", "loadData parseJson");
            e.printStackTrace();
            return null;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0543bx
    /* JADX INFO: renamed from: a */
    protected final JSONObject mo1067a(C0717ii.b bVar) {
        if (bVar == null || bVar.f1511f == null) {
            return null;
        }
        JSONObject jSONObjectOptJSONObject = bVar.f1511f.optJSONObject("015");
        if (!jSONObjectOptJSONObject.has("result")) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("result", new JSONObject().put("offlinemap_with_province_vfour", jSONObjectOptJSONObject));
                return jSONObject;
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        return jSONObjectOptJSONObject;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0543bx
    /* JADX INFO: renamed from: b */
    protected final Map<String, String> mo1068b() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put("mapver", this.f480a);
        return hashtable;
    }
}
