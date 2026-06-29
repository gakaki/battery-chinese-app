package com.xiaomi.push;

import com.taobao.accs.common.Constants;
import java.util.Iterator;
import java.util.LinkedList;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
class da implements Comparable<da> {
    protected int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private long f659a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    String f660a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final LinkedList<cq> f661a;

    public da() {
        this(null, 0);
    }

    public da(String str) {
        this(str, 0);
    }

    public da(String str, int i) {
        this.f661a = new LinkedList<>();
        this.f659a = 0L;
        this.f660a = str;
        this.a = i;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(da daVar) {
        if (daVar == null) {
            return 1;
        }
        return daVar.a - this.a;
    }

    public synchronized da a(JSONObject jSONObject) {
        this.f659a = jSONObject.getLong("tt");
        this.a = jSONObject.getInt("wt");
        this.f660a = jSONObject.getString(Constants.KEY_HOST);
        JSONArray jSONArray = jSONObject.getJSONArray("ah");
        for (int i = 0; i < jSONArray.length(); i++) {
            this.f661a.add(new cq().a(jSONArray.getJSONObject(i)));
        }
        return this;
    }

    public synchronized JSONObject a() {
        JSONObject jSONObject;
        jSONObject = new JSONObject();
        jSONObject.put("tt", this.f659a);
        jSONObject.put("wt", this.a);
        jSONObject.put(Constants.KEY_HOST, this.f660a);
        JSONArray jSONArray = new JSONArray();
        Iterator<cq> it = this.f661a.iterator();
        while (it.hasNext()) {
            jSONArray.put(it.next().m389a());
        }
        jSONObject.put("ah", jSONArray);
        return jSONObject;
    }

    protected synchronized void a(cq cqVar) {
        if (cqVar != null) {
            this.f661a.add(cqVar);
            int iA = cqVar.a();
            if (iA > 0) {
                this.a += cqVar.a();
            } else {
                int i = 0;
                for (int size = this.f661a.size() - 1; size >= 0 && this.f661a.get(size).a() < 0; size--) {
                    i++;
                }
                this.a += iA * i;
            }
            if (this.f661a.size() > 30) {
                this.a -= this.f661a.remove().a();
            }
        }
    }

    public String toString() {
        return this.f660a + ":" + this.a;
    }
}
