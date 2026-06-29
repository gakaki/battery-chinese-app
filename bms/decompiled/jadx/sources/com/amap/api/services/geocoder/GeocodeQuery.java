package com.amap.api.services.geocoder;

/* JADX INFO: loaded from: classes.dex */
public class GeocodeQuery {

    /* JADX INFO: renamed from: a */
    private String f3355a;

    /* JADX INFO: renamed from: b */
    private String f3356b;

    /* JADX INFO: renamed from: c */
    private String f3357c;

    public String getCity() {
        return this.f3356b;
    }

    public String getCountry() {
        return this.f3357c;
    }

    public String getLocationName() {
        return this.f3355a;
    }

    public void setCity(String str) {
        this.f3356b = str;
    }

    public void setCountry(String str) {
        this.f3357c = str;
    }

    public void setLocationName(String str) {
        this.f3355a = str;
    }

    public GeocodeQuery(String str, String str2) {
        this.f3355a = str;
        this.f3356b = str2;
    }

    public int hashCode() {
        String str = this.f3356b;
        int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
        String str2 = this.f3355a;
        return iHashCode + (str2 != null ? str2.hashCode() : 0);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        GeocodeQuery geocodeQuery = (GeocodeQuery) obj;
        String str = this.f3356b;
        if (str == null) {
            if (geocodeQuery.f3356b != null) {
                return false;
            }
        } else if (!str.equals(geocodeQuery.f3356b)) {
            return false;
        }
        String str2 = this.f3355a;
        if (str2 == null) {
            if (geocodeQuery.f3355a != null) {
                return false;
            }
        } else if (!str2.equals(geocodeQuery.f3355a)) {
            return false;
        }
        return true;
    }
}
