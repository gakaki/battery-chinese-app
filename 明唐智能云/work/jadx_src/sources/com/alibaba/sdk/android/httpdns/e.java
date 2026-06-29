package com.alibaba.sdk.android.httpdns;

import android.text.Html;
import com.huawei.hms.push.constant.RemoteMessageConst;
import com.taobao.accs.common.Constants;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
class e {
    private String a;
    private long b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private String f210b;
    private long c;
    private String hostName;
    private String[] ips;

    e(com.alibaba.sdk.android.httpdns.b.e eVar) {
        this.hostName = eVar.host;
        this.c = com.alibaba.sdk.android.httpdns.b.c.a(eVar.n);
        this.b = -1000L;
        if (eVar.f200a != null && eVar.f200a.size() > 0) {
            int size = eVar.f200a.size();
            this.ips = new String[size];
            for (int i = 0; i < size; i++) {
                this.ips[i] = eVar.f200a.get(i).o;
            }
        }
        if (com.alibaba.sdk.android.httpdns.net64.a.a().m119a()) {
            ArrayList arrayList = new ArrayList();
            if (eVar.f201b != null && eVar.f201b.size() > 0) {
                for (int i2 = 0; i2 < eVar.f201b.size(); i2++) {
                    arrayList.add(eVar.f201b.get(i2).o);
                }
            }
            com.alibaba.sdk.android.httpdns.net64.a.a().a(this.hostName, arrayList);
        }
        this.a = eVar.a;
        this.f210b = eVar.b;
    }

    e(String str) {
        JSONArray jSONArray;
        JSONObject jSONObject = new JSONObject(str);
        this.hostName = jSONObject.getString(Constants.KEY_HOST);
        try {
            if (jSONObject.has("ips")) {
                JSONArray jSONArray2 = jSONObject.getJSONArray("ips");
                int length = jSONArray2.length();
                this.ips = new String[length];
                for (int i = 0; i < length; i++) {
                    this.ips[i] = jSONArray2.getString(i);
                }
            }
            if (com.alibaba.sdk.android.httpdns.net64.a.a().m119a() && jSONObject.has("ipsv6") && (jSONArray = jSONObject.getJSONArray("ipsv6")) != null) {
                ArrayList arrayList = new ArrayList();
                for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                    arrayList.add(jSONArray.getString(i2));
                }
                com.alibaba.sdk.android.httpdns.net64.a.a().a(this.hostName, arrayList);
            }
            if (jSONObject.has("extra")) {
                this.a = jSONObject.getString("extra");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        this.b = jSONObject.getLong(RemoteMessageConst.TTL);
        this.c = System.currentTimeMillis() / 1000;
    }

    e(String str, String[] strArr, long j, long j2, String str2, String str3) {
        this.hostName = str;
        this.ips = strArr;
        this.b = j;
        this.c = j2;
        this.a = str2;
        this.f210b = str3;
    }

    long a() {
        return this.b;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    com.alibaba.sdk.android.httpdns.b.e m112a() {
        List<String> listA;
        com.alibaba.sdk.android.httpdns.b.e eVar = new com.alibaba.sdk.android.httpdns.b.e();
        eVar.host = this.hostName;
        eVar.n = String.valueOf(this.c);
        eVar.m = com.alibaba.sdk.android.httpdns.b.b.i();
        String[] strArr = this.ips;
        if (strArr != null && strArr.length > 0) {
            eVar.f200a = new ArrayList<>();
            for (String str : this.ips) {
                com.alibaba.sdk.android.httpdns.b.g gVar = new com.alibaba.sdk.android.httpdns.b.g();
                gVar.o = str;
                gVar.p = String.valueOf(this.b);
                eVar.f200a.add(gVar);
            }
        }
        if (com.alibaba.sdk.android.httpdns.net64.a.a().m119a() && (listA = com.alibaba.sdk.android.httpdns.net64.a.a().a(this.hostName)) != null && listA.size() > 0) {
            eVar.f201b = new ArrayList<>();
            for (String str2 : listA) {
                com.alibaba.sdk.android.httpdns.b.g gVar2 = new com.alibaba.sdk.android.httpdns.b.g();
                gVar2.o = str2;
                gVar2.p = String.valueOf(this.b);
                eVar.f201b.add(gVar2);
            }
        }
        eVar.a = this.a;
        eVar.b = this.f210b;
        return eVar;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    String m113a() {
        return this.a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    Map<String, String> m114a() {
        HashMap map = new HashMap();
        if (this.a != null) {
            try {
                JSONObject jSONObject = new JSONObject(Html.fromHtml(Html.fromHtml(this.a).toString()).toString());
                Iterator<String> itKeys = jSONObject.keys();
                while (itKeys.hasNext()) {
                    String next = itKeys.next();
                    map.put(next, jSONObject.get(next) == null ? null : jSONObject.get(next).toString());
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return map;
    }

    long b() {
        return this.c;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    boolean m115b() {
        return b() + a() < System.currentTimeMillis() / 1000 || c();
    }

    boolean c() {
        return a() == -1000;
    }

    String getCacheKey() {
        return this.f210b;
    }

    String[] getIps() {
        return this.ips;
    }

    void setCacheKey(String str) {
        this.f210b = str;
    }

    public String toString() {
        String str = "host: " + this.hostName + " ip cnt: " + this.ips.length + " ttl: " + this.b;
        for (int i = 0; i < this.ips.length; i++) {
            str = str + "\n ip: " + this.ips[i];
        }
        return str;
    }
}
