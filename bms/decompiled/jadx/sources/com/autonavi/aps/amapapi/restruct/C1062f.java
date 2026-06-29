package com.autonavi.aps.amapapi.restruct;

import com.amap.api.maps.model.MyLocationStyle;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.taobao.weex.common.Constants;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.Objects;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.f */
/* JADX INFO: compiled from: HistoryLocation.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1062f {

    /* JADX INFO: renamed from: a */
    public int f4164a = 0;

    /* JADX INFO: renamed from: b */
    public double f4165b = 0.0d;

    /* JADX INFO: renamed from: c */
    public double f4166c = 0.0d;

    /* JADX INFO: renamed from: d */
    public long f4167d = 0;

    /* JADX INFO: renamed from: e */
    public int f4168e = 0;

    /* JADX INFO: renamed from: f */
    public int f4169f = 0;

    /* JADX INFO: renamed from: g */
    public int f4170g = 63;

    /* JADX INFO: renamed from: h */
    public int f4171h = 0;

    /* JADX INFO: renamed from: a */
    public final String m4400a() {
        JSONObject jSONObject;
        try {
            jSONObject = new JSONObject();
            jSONObject.put(Constants.Value.TIME, this.f4167d);
            jSONObject.put("lon", this.f4166c);
            jSONObject.put("lat", this.f4165b);
            jSONObject.put(Constant.Name.RADIUS, this.f4168e);
            jSONObject.put(MyLocationStyle.LOCATION_TYPE, this.f4164a);
            jSONObject.put("reType", this.f4170g);
            jSONObject.put("reSubType", this.f4171h);
        } catch (Throwable unused) {
            jSONObject = null;
        }
        return jSONObject == null ? "" : jSONObject.toString();
    }

    /* JADX INFO: renamed from: a */
    public final void m4401a(JSONObject jSONObject) {
        try {
            this.f4165b = jSONObject.optDouble("lat", this.f4165b);
            this.f4166c = jSONObject.optDouble("lon", this.f4166c);
            this.f4164a = jSONObject.optInt(MyLocationStyle.LOCATION_TYPE, this.f4164a);
            this.f4170g = jSONObject.optInt("reType", this.f4170g);
            this.f4171h = jSONObject.optInt("reSubType", this.f4171h);
            this.f4168e = jSONObject.optInt(Constant.Name.RADIUS, this.f4168e);
            this.f4167d = jSONObject.optLong(Constants.Value.TIME, this.f4167d);
        } catch (Throwable th) {
            C1079b.m4607a(th, "CoreUtil", "transformLocation");
        }
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            C1062f c1062f = (C1062f) obj;
            if (this.f4164a == c1062f.f4164a && Double.compare(c1062f.f4165b, this.f4165b) == 0 && Double.compare(c1062f.f4166c, this.f4166c) == 0 && this.f4167d == c1062f.f4167d && this.f4168e == c1062f.f4168e && this.f4169f == c1062f.f4169f && this.f4170g == c1062f.f4170g && this.f4171h == c1062f.f4171h) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Objects.hash(Integer.valueOf(this.f4164a), Double.valueOf(this.f4165b), Double.valueOf(this.f4166c), Long.valueOf(this.f4167d), Integer.valueOf(this.f4168e), Integer.valueOf(this.f4169f), Integer.valueOf(this.f4170g), Integer.valueOf(this.f4171h));
    }
}
