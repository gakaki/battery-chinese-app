package com.xiaomi.push;

import android.text.TextUtils;
import com.taobao.accs.common.Constants;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
class cs {
    private String a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final ArrayList<cr> f645a = new ArrayList<>();

    public cs() {
    }

    public cs(String str) {
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("the host is empty");
        }
        this.a = str;
    }

    public synchronized cr a() {
        for (int size = this.f645a.size() - 1; size >= 0; size--) {
            cr crVar = this.f645a.get(size);
            if (crVar.m393a()) {
                cv.a().m403a(crVar.a());
                return crVar;
            }
        }
        return null;
    }

    public synchronized cs a(JSONObject jSONObject) {
        this.a = jSONObject.getString(Constants.KEY_HOST);
        JSONArray jSONArray = jSONObject.getJSONArray("fbs");
        for (int i = 0; i < jSONArray.length(); i++) {
            this.f645a.add(new cr(this.a).a(jSONArray.getJSONObject(i)));
        }
        return this;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m394a() {
        return this.a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public ArrayList<cr> m395a() {
        return this.f645a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized JSONObject m396a() {
        JSONObject jSONObject;
        jSONObject = new JSONObject();
        jSONObject.put(Constants.KEY_HOST, this.a);
        JSONArray jSONArray = new JSONArray();
        Iterator<cr> it = this.f645a.iterator();
        while (it.hasNext()) {
            jSONArray.put(it.next().m391a());
        }
        jSONObject.put("fbs", jSONArray);
        return jSONObject;
    }

    public synchronized void a(cr crVar) {
        int i = 0;
        while (true) {
            if (i >= this.f645a.size()) {
                break;
            }
            if (this.f645a.get(i).a(crVar)) {
                this.f645a.set(i, crVar);
                break;
            }
            i++;
        }
        if (i >= this.f645a.size()) {
            this.f645a.add(crVar);
        }
    }

    public synchronized void a(boolean z) {
        ArrayList<cr> arrayList;
        for (int size = this.f645a.size() - 1; size >= 0; size--) {
            cr crVar = this.f645a.get(size);
            if (z) {
                if (crVar.c()) {
                    arrayList = this.f645a;
                    arrayList.remove(size);
                }
            } else if (!crVar.b()) {
                arrayList = this.f645a;
                arrayList.remove(size);
            }
        }
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.a);
        sb.append("\n");
        Iterator<cr> it = this.f645a.iterator();
        while (it.hasNext()) {
            sb.append(it.next());
        }
        return sb.toString();
    }
}
