package com.autonavi.aps.amapapi.model;

import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.performance.WXInstanceApm;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.model.a */
/* JADX INFO: compiled from: AMapLocationServer.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1056a extends AMapLocation {

    /* JADX INFO: renamed from: d */
    protected String f4071d;

    /* JADX INFO: renamed from: e */
    boolean f4072e;

    /* JADX INFO: renamed from: f */
    String f4073f;

    /* JADX INFO: renamed from: g */
    private String f4074g;

    /* JADX INFO: renamed from: h */
    private String f4075h;

    /* JADX INFO: renamed from: i */
    private int f4076i;

    /* JADX INFO: renamed from: j */
    private String f4077j;

    /* JADX INFO: renamed from: k */
    private int f4078k;

    /* JADX INFO: renamed from: l */
    private String f4079l;

    /* JADX INFO: renamed from: m */
    private JSONObject f4080m;

    /* JADX INFO: renamed from: n */
    private String f4081n;

    /* JADX INFO: renamed from: o */
    private String f4082o;

    /* JADX INFO: renamed from: p */
    private String f4083p;

    /* JADX INFO: renamed from: i */
    private void m4287i(String str) {
        this.f4081n = str;
    }

    /* JADX INFO: renamed from: a */
    public final String m4289a() {
        return this.f4074g;
    }

    /* JADX INFO: renamed from: a */
    public final void m4290a(int i) {
        this.f4078k = i;
    }

    /* JADX INFO: renamed from: a */
    public final void m4291a(String str) {
        this.f4074g = str;
    }

    /* JADX INFO: renamed from: a */
    public final void m4292a(JSONObject jSONObject) {
        this.f4080m = jSONObject;
    }

    /* JADX INFO: renamed from: a */
    public final void m4293a(boolean z) {
        this.f4072e = z;
    }

    /* JADX INFO: renamed from: b */
    public final String m4294b() {
        return this.f4075h;
    }

    /* JADX INFO: renamed from: b */
    public final void m4295b(String str) {
        this.f4075h = str;
    }

    /* JADX INFO: renamed from: c */
    public final int m4297c() {
        return this.f4076i;
    }

    /* JADX INFO: renamed from: d */
    public final String m4299d() {
        return this.f4077j;
    }

    /* JADX INFO: renamed from: d */
    public final void m4300d(String str) {
        this.f4077j = str;
    }

    /* JADX INFO: renamed from: e */
    public final String m4301e() {
        return this.f4079l;
    }

    /* JADX INFO: renamed from: e */
    public final void m4302e(String str) {
        this.f4079l = str;
    }

    /* JADX INFO: renamed from: f */
    public final JSONObject m4303f() {
        return this.f4080m;
    }

    /* JADX INFO: renamed from: f */
    public final void m4304f(String str) {
        this.f4073f = str;
    }

    /* JADX INFO: renamed from: g */
    public final String m4305g() {
        return this.f4081n;
    }

    /* JADX INFO: renamed from: g */
    public final void m4306g(String str) {
        this.f4071d = str;
    }

    /* JADX INFO: renamed from: h */
    public final void m4308h(String str) {
        this.f4083p = str;
    }

    /* JADX INFO: renamed from: i */
    public final boolean m4309i() {
        return this.f4072e;
    }

    /* JADX INFO: renamed from: j */
    public final String m4310j() {
        return this.f4073f;
    }

    /* JADX INFO: renamed from: k */
    public final String m4311k() {
        return this.f4083p;
    }

    /* JADX INFO: renamed from: l */
    public final int m4312l() {
        return this.f4078k;
    }

    public C1056a(String str) {
        super(str);
        this.f4071d = "";
        this.f4074g = null;
        this.f4075h = "";
        this.f4077j = "";
        this.f4078k = 0;
        this.f4079l = "new";
        this.f4080m = null;
        this.f4081n = "";
        this.f4072e = true;
        this.f4073f = String.valueOf(AMapLocationClientOption.GeoLanguage.DEFAULT);
        this.f4082o = "";
        this.f4083p = null;
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x001e  */
    /* JADX INFO: renamed from: c */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void m4298c(String str) {
        if (TextUtils.isEmpty(str)) {
            this.f4076i = -1;
        } else if (str.equals(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT)) {
            this.f4076i = 0;
        } else if (str.equals("1")) {
            this.f4076i = 1;
        }
        if (this.f4076i == 0) {
            super.setCoordType(AMapLocation.COORD_TYPE_WGS84);
        } else {
            super.setCoordType(AMapLocation.COORD_TYPE_GCJ02);
        }
    }

    /* JADX INFO: renamed from: h */
    public final C1056a m4307h() {
        String strM4305g = m4305g();
        if (TextUtils.isEmpty(strM4305g)) {
            return null;
        }
        String[] strArrSplit = strM4305g.split(",");
        if (strArrSplit.length != 3) {
            return null;
        }
        C1056a c1056a = new C1056a("");
        c1056a.setProvider(getProvider());
        c1056a.setLongitude(C1087j.m4735c(strArrSplit[0]));
        c1056a.setLatitude(C1087j.m4735c(strArrSplit[1]));
        c1056a.setAccuracy(C1087j.m4740d(strArrSplit[2]));
        c1056a.setCityCode(getCityCode());
        c1056a.setAdCode(getAdCode());
        c1056a.setCountry(getCountry());
        c1056a.setProvince(getProvince());
        c1056a.setCity(getCity());
        c1056a.setTime(getTime());
        c1056a.m4302e(m4301e());
        c1056a.m4298c(String.valueOf(m4297c()));
        if (C1087j.m4717a(c1056a)) {
            return c1056a;
        }
        return null;
    }

    /* JADX INFO: renamed from: j */
    private void m4288j(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        String[] strArrSplit = str.split("\\*");
        int length = strArrSplit.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            String str2 = strArrSplit[i];
            if (!TextUtils.isEmpty(str2)) {
                String[] strArrSplit2 = str2.split(",");
                setLongitude(C1087j.m4735c(strArrSplit2[0]));
                setLatitude(C1087j.m4735c(strArrSplit2[1]));
                setAccuracy(C1087j.m4744e(strArrSplit2[2]));
                break;
            }
            i++;
        }
        this.f4082o = str;
    }

    @Override // com.amap.api.location.AMapLocation
    public final JSONObject toJson(int i) {
        try {
            JSONObject json = super.toJson(i);
            if (i == 1) {
                json.put("retype", this.f4077j);
                json.put("cens", this.f4082o);
                json.put("coord", this.f4076i);
                json.put("mcell", this.f4081n);
                json.put("desc", this.f4071d);
                json.put("address", getAddress());
                if (this.f4080m != null && C1087j.m4720a(json, "offpct")) {
                    json.put("offpct", this.f4080m.getString("offpct"));
                }
            } else if (i != 2 && i != 3) {
                return json;
            }
            json.put("type", this.f4079l);
            json.put("isReversegeo", this.f4072e);
            json.put("geoLanguage", this.f4073f);
            return json;
        } catch (Throwable th) {
            C1079b.m4607a(th, "AmapLoc", "toStr");
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m4296b(JSONObject jSONObject) {
        try {
            C1079b.m4605a(this, jSONObject);
            m4302e(jSONObject.optString("type", this.f4079l));
            m4300d(jSONObject.optString("retype", this.f4077j));
            m4288j(jSONObject.optString("cens", this.f4082o));
            m4306g(jSONObject.optString("desc", this.f4071d));
            m4298c(jSONObject.optString("coord", String.valueOf(this.f4076i)));
            m4287i(jSONObject.optString("mcell", this.f4081n));
            m4293a(jSONObject.optBoolean("isReversegeo", this.f4072e));
            m4304f(jSONObject.optString("geoLanguage", this.f4073f));
            if (C1087j.m4720a(jSONObject, "poiid")) {
                setBuildingId(jSONObject.optString("poiid"));
            }
            if (C1087j.m4720a(jSONObject, "pid")) {
                setBuildingId(jSONObject.optString("pid"));
            }
            if (C1087j.m4720a(jSONObject, "floor")) {
                setFloor(jSONObject.optString("floor"));
            }
            if (C1087j.m4720a(jSONObject, "flr")) {
                setFloor(jSONObject.optString("flr"));
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AmapLoc", "AmapLoc");
        }
    }

    @Override // com.amap.api.location.AMapLocation
    public final String toStr() {
        return toStr(1);
    }

    @Override // com.amap.api.location.AMapLocation
    public final String toStr(int i) {
        JSONObject json;
        try {
            json = toJson(i);
            json.put("nb", this.f4083p);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMapLocation", "toStr part2");
            json = null;
        }
        if (json == null) {
            return null;
        }
        return json.toString();
    }
}
