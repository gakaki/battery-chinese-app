package com.autonavi.aps.amapapi.filters;

import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.autonavi.aps.amapapi.model.C1056a;
import com.autonavi.aps.amapapi.utils.C1078a;
import com.autonavi.aps.amapapi.utils.C1087j;
import io.dcloud.WebAppActivity;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.filters.a */
/* JADX INFO: compiled from: LocFilter.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1055a {

    /* JADX INFO: renamed from: a */
    C1056a f4063a = null;

    /* JADX INFO: renamed from: b */
    long f4064b = 0;

    /* JADX INFO: renamed from: c */
    long f4065c = 0;

    /* JADX INFO: renamed from: h */
    private boolean f4070h = true;

    /* JADX INFO: renamed from: d */
    int f4066d = 0;

    /* JADX INFO: renamed from: e */
    long f4067e = 0;

    /* JADX INFO: renamed from: f */
    AMapLocation f4068f = null;

    /* JADX INFO: renamed from: g */
    long f4069g = 0;

    /* JADX INFO: renamed from: a */
    public final void m4285a() {
        this.f4063a = null;
        this.f4064b = 0L;
        this.f4065c = 0L;
        this.f4068f = null;
        this.f4069g = 0L;
    }

    /* JADX INFO: renamed from: a */
    public final void m4286a(boolean z) {
        this.f4070h = z;
    }

    /* JADX INFO: renamed from: a */
    public final C1056a m4284a(C1056a c1056a) {
        if (C1087j.m4727b() - this.f4067e > 30000) {
            this.f4063a = c1056a;
            this.f4067e = C1087j.m4727b();
            return this.f4063a;
        }
        this.f4067e = C1087j.m4727b();
        if (!C1087j.m4717a(this.f4063a) || !C1087j.m4717a(c1056a)) {
            this.f4064b = C1087j.m4727b();
            this.f4063a = c1056a;
            return c1056a;
        }
        if (c1056a.getTime() == this.f4063a.getTime() && c1056a.getAccuracy() < 300.0f) {
            return c1056a;
        }
        if (GeocodeSearch.GPS.equals(c1056a.getProvider())) {
            this.f4064b = C1087j.m4727b();
            this.f4063a = c1056a;
            return c1056a;
        }
        if (c1056a.m4297c() != this.f4063a.m4297c()) {
            this.f4064b = C1087j.m4727b();
            this.f4063a = c1056a;
            return c1056a;
        }
        if (c1056a.getBuildingId() != null && !c1056a.getBuildingId().equals(this.f4063a.getBuildingId()) && !TextUtils.isEmpty(c1056a.getBuildingId())) {
            this.f4064b = C1087j.m4727b();
            this.f4063a = c1056a;
            return c1056a;
        }
        this.f4066d = c1056a.getLocationType();
        float fM4702a = C1087j.m4702a(c1056a, this.f4063a);
        float accuracy = this.f4063a.getAccuracy();
        float accuracy2 = c1056a.getAccuracy();
        float f = accuracy2 - accuracy;
        long jM4727b = C1087j.m4727b();
        long j = jM4727b - this.f4064b;
        boolean z = accuracy <= 100.0f && accuracy2 > 299.0f;
        boolean z2 = accuracy > 299.0f && accuracy2 > 299.0f;
        if (z || z2) {
            long j2 = this.f4065c;
            if (j2 == 0) {
                this.f4065c = jM4727b;
            } else if (jM4727b - j2 > 30000) {
                this.f4064b = jM4727b;
                this.f4063a = c1056a;
                this.f4065c = 0L;
                return c1056a;
            }
            C1056a c1056aM4282b = m4282b(this.f4063a);
            this.f4063a = c1056aM4282b;
            return c1056aM4282b;
        }
        if (accuracy2 < 100.0f && accuracy > 299.0f) {
            this.f4064b = jM4727b;
            this.f4063a = c1056a;
            this.f4065c = 0L;
            return c1056a;
        }
        if (accuracy2 <= 299.0f) {
            this.f4065c = 0L;
        }
        if (fM4702a >= 10.0f || fM4702a <= 0.1d || accuracy2 <= 5.0f) {
            if (f < 300.0f) {
                this.f4064b = C1087j.m4727b();
                this.f4063a = c1056a;
                return c1056a;
            }
            if (j >= 30000) {
                this.f4064b = C1087j.m4727b();
                this.f4063a = c1056a;
                return c1056a;
            }
            C1056a c1056aM4282b2 = m4282b(this.f4063a);
            this.f4063a = c1056aM4282b2;
            return c1056aM4282b2;
        }
        if (f >= -300.0f) {
            C1056a c1056aM4282b3 = m4282b(this.f4063a);
            this.f4063a = c1056aM4282b3;
            return c1056aM4282b3;
        }
        if (accuracy / accuracy2 >= 2.0f) {
            this.f4064b = jM4727b;
            this.f4063a = c1056a;
            return c1056a;
        }
        C1056a c1056aM4282b4 = m4282b(this.f4063a);
        this.f4063a = c1056aM4282b4;
        return c1056aM4282b4;
    }

    /* JADX INFO: renamed from: b */
    private C1056a m4282b(C1056a c1056a) {
        if (C1087j.m4717a(c1056a)) {
            if (this.f4070h && C1078a.m4567a(c1056a.getTime())) {
                if (c1056a.getLocationType() == 5 || c1056a.getLocationType() == 6) {
                    c1056a.setLocationType(4);
                }
            } else {
                c1056a.setLocationType(this.f4066d);
            }
        }
        return c1056a;
    }

    /* JADX INFO: renamed from: a */
    public final AMapLocation m4283a(AMapLocation aMapLocation) {
        if (!C1087j.m4716a(aMapLocation)) {
            return aMapLocation;
        }
        long jM4727b = C1087j.m4727b() - this.f4069g;
        this.f4069g = C1087j.m4727b();
        if (jM4727b > WebAppActivity.SPLASH_SECOND) {
            return aMapLocation;
        }
        AMapLocation aMapLocation2 = this.f4068f;
        if (aMapLocation2 == null) {
            this.f4068f = aMapLocation;
            return aMapLocation;
        }
        if (1 != aMapLocation2.getLocationType() && !GeocodeSearch.GPS.equalsIgnoreCase(this.f4068f.getProvider())) {
            this.f4068f = aMapLocation;
            return aMapLocation;
        }
        if (this.f4068f.getAltitude() == aMapLocation.getAltitude() && this.f4068f.getLongitude() == aMapLocation.getLongitude()) {
            this.f4068f = aMapLocation;
            return aMapLocation;
        }
        long jAbs = Math.abs(aMapLocation.getTime() - this.f4068f.getTime());
        if (30000 < jAbs) {
            this.f4068f = aMapLocation;
            return aMapLocation;
        }
        if (C1087j.m4702a(aMapLocation, this.f4068f) > (((this.f4068f.getSpeed() + aMapLocation.getSpeed()) * jAbs) / 2000.0f) + ((this.f4068f.getAccuracy() + aMapLocation.getAccuracy()) * 2.0f) + 3000.0f) {
            return this.f4068f;
        }
        this.f4068f = aMapLocation;
        return aMapLocation;
    }
}
