package c.t.m.g;

import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class s7 {
    public double a;
    public double b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public double f179c;
    public float d;
    public int e;
    public String f;
    public String g;

    public s7() {
    }

    public static s7 a(s7 s7Var) {
        s7 s7Var2 = new s7();
        if (s7Var != null) {
            s7Var2.a = s7Var.a;
            s7Var2.b = s7Var.b;
            s7Var2.f179c = s7Var.f179c;
            s7Var2.d = s7Var.d;
            s7Var2.f = s7Var.f;
            s7Var2.g = s7Var.g;
        }
        return s7Var2;
    }

    public s7(JSONObject jSONObject) {
        this.a = jSONObject.optDouble("latitude", 0.0d);
        this.b = jSONObject.optDouble("longitude", 0.0d);
        this.f179c = jSONObject.optDouble("altitude", 0.0d);
        this.d = (float) jSONObject.optDouble("accuracy", 0.0d);
        int iOptInt = jSONObject.optInt("type", -3);
        this.e = iOptInt;
        if (iOptInt == 2) {
            m8.b = System.currentTimeMillis();
        }
        this.f = jSONObject.optString("name", null);
        this.g = jSONObject.optString("addr", null);
    }
}
