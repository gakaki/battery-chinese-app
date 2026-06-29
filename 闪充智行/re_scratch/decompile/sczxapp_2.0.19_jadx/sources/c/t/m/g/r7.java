package c.t.m.g;

import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class r7 {
    public String a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f175c;

    public r7(JSONObject jSONObject) {
        this.a = jSONObject.optString("bid", null);
        this.b = jSONObject.optString("floor", "1000");
        this.f175c = jSONObject.optInt("type", -1);
    }
}
