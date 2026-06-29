package io.dcloud.p058h.p066c.p070c.p072b.p074c;

import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2504g;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.c.a */
/* JADX INFO: loaded from: classes.dex */
public class C2497a extends JSONObject {
    public C2497a() {
    }

    @Override // org.json.JSONObject
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public C2497a optJSONObject(String str) {
        Object objOpt = opt(str);
        if (objOpt == null) {
            return null;
        }
        try {
            return new C2497a(objOpt.toString());
        } catch (JSONException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public JSONObject m6784b(String str) {
        Object objOpt = super.opt(str);
        if (objOpt instanceof JSONObject) {
            return (JSONObject) objOpt;
        }
        return null;
    }

    /* JADX INFO: renamed from: c */
    public JSONObject m6785c(String str) {
        return m6784b(C2504g.m6816b(str));
    }

    @Override // org.json.JSONObject
    public Object get(String str) throws JSONException {
        return super.get(C2504g.m6816b(str));
    }

    @Override // org.json.JSONObject
    public boolean getBoolean(String str) throws JSONException {
        return super.getBoolean(str);
    }

    @Override // org.json.JSONObject
    public double getDouble(String str) throws JSONException {
        return super.getDouble(str);
    }

    @Override // org.json.JSONObject
    public int getInt(String str) throws JSONException {
        return super.getInt(str);
    }

    @Override // org.json.JSONObject
    public JSONArray getJSONArray(String str) throws JSONException {
        return super.getJSONArray(str);
    }

    @Override // org.json.JSONObject
    public JSONObject getJSONObject(String str) throws JSONException {
        Object obj = get(str);
        if (obj instanceof JSONObject) {
            return (JSONObject) obj;
        }
        throw m6782a(str, obj, "JSONObject");
    }

    @Override // org.json.JSONObject
    public long getLong(String str) throws JSONException {
        return super.getLong(str);
    }

    @Override // org.json.JSONObject
    public String getString(String str) throws JSONException {
        return super.getString(str);
    }

    @Override // org.json.JSONObject
    public boolean has(String str) {
        return super.has(C2504g.m6816b(str));
    }

    @Override // org.json.JSONObject
    public boolean isNull(String str) {
        return super.isNull(C2504g.m6816b(str));
    }

    @Override // org.json.JSONObject
    public Object opt(String str) {
        return super.opt(C2504g.m6816b(str));
    }

    @Override // org.json.JSONObject
    public boolean optBoolean(String str) {
        return super.optBoolean(str);
    }

    @Override // org.json.JSONObject
    public double optDouble(String str) {
        return super.optDouble(str);
    }

    @Override // org.json.JSONObject
    public int optInt(String str) {
        return super.optInt(str);
    }

    @Override // org.json.JSONObject
    public JSONArray optJSONArray(String str) {
        return super.optJSONArray(str);
    }

    @Override // org.json.JSONObject
    public long optLong(String str) {
        return super.optLong(str);
    }

    @Override // org.json.JSONObject
    public String optString(String str) {
        return super.optString(str);
    }

    @Override // org.json.JSONObject
    public JSONObject put(String str, boolean z) throws JSONException {
        return super.put(C2504g.m6816b(str), z);
    }

    @Override // org.json.JSONObject
    public Object remove(String str) {
        return super.remove(C2504g.m6816b(str));
    }

    @Override // org.json.JSONObject
    public JSONArray toJSONArray(JSONArray jSONArray) throws JSONException {
        return super.toJSONArray(jSONArray);
    }

    public C2497a(Map map) {
        super(map);
    }

    @Override // org.json.JSONObject
    public boolean optBoolean(String str, boolean z) {
        return super.optBoolean(str, z);
    }

    @Override // org.json.JSONObject
    public double optDouble(String str, double d) {
        return super.optDouble(str, d);
    }

    @Override // org.json.JSONObject
    public int optInt(String str, int i) {
        return super.optInt(str, i);
    }

    @Override // org.json.JSONObject
    public long optLong(String str, long j) {
        return super.optLong(str, j);
    }

    @Override // org.json.JSONObject
    public String optString(String str, String str2) {
        return super.optString(str, str2);
    }

    @Override // org.json.JSONObject
    public JSONObject put(String str, double d) throws JSONException {
        return super.put(C2504g.m6816b(str), d);
    }

    public C2497a(String str) throws JSONException {
        super(str);
    }

    @Override // org.json.JSONObject
    public JSONObject put(String str, int i) throws JSONException {
        return super.put(C2504g.m6816b(str), i);
    }

    public C2497a(JSONObject jSONObject, String[] strArr) throws JSONException {
        super(jSONObject, strArr);
    }

    @Override // org.json.JSONObject
    public JSONObject put(String str, long j) throws JSONException {
        return super.put(C2504g.m6816b(str), j);
    }

    /* JADX INFO: renamed from: a */
    public static JSONException m6782a(Object obj, Object obj2, String str) throws JSONException {
        if (obj2 == null) {
            throw new JSONException("Value at " + obj + " is null.");
        }
        throw new JSONException("Value " + obj2 + " at " + obj + " of type " + obj2.getClass().getName() + " cannot be converted to " + str);
    }

    @Override // org.json.JSONObject
    public JSONObject put(String str, Object obj) throws JSONException {
        return super.put(C2504g.m6816b(str), obj);
    }
}
