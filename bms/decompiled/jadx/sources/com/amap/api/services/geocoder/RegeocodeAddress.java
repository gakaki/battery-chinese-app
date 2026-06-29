package com.amap.api.services.geocoder;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.road.Crossroad;
import com.amap.api.services.road.Road;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class RegeocodeAddress implements Parcelable {
    public static final Parcelable.Creator<RegeocodeAddress> CREATOR = new Parcelable.Creator<RegeocodeAddress>() { // from class: com.amap.api.services.geocoder.RegeocodeAddress.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ RegeocodeAddress[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RegeocodeAddress createFromParcel(Parcel parcel) {
            return m4048a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RegeocodeAddress m4048a(Parcel parcel) {
            return new RegeocodeAddress(parcel, (byte) 0);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3361a;

    /* JADX INFO: renamed from: b */
    private String f3362b;

    /* JADX INFO: renamed from: c */
    private String f3363c;

    /* JADX INFO: renamed from: d */
    private String f3364d;

    /* JADX INFO: renamed from: e */
    private String f3365e;

    /* JADX INFO: renamed from: f */
    private String f3366f;

    /* JADX INFO: renamed from: g */
    private String f3367g;

    /* JADX INFO: renamed from: h */
    private StreetNumber f3368h;

    /* JADX INFO: renamed from: i */
    private String f3369i;

    /* JADX INFO: renamed from: j */
    private String f3370j;

    /* JADX INFO: renamed from: k */
    private String f3371k;

    /* JADX INFO: renamed from: l */
    private List<RegeocodeRoad> f3372l;

    /* JADX INFO: renamed from: m */
    private List<Crossroad> f3373m;

    /* JADX INFO: renamed from: n */
    private List<PoiItem> f3374n;

    /* JADX INFO: renamed from: o */
    private List<BusinessArea> f3375o;

    /* JADX INFO: renamed from: p */
    private List<AoiItem> f3376p;

    /* JADX INFO: renamed from: q */
    private String f3377q;

    /* JADX INFO: renamed from: r */
    private String f3378r;

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String getAdCode() {
        return this.f3370j;
    }

    public final List<AoiItem> getAois() {
        return this.f3376p;
    }

    public final String getBuilding() {
        return this.f3367g;
    }

    public final List<BusinessArea> getBusinessAreas() {
        return this.f3375o;
    }

    public final String getCity() {
        return this.f3363c;
    }

    public final String getCityCode() {
        return this.f3369i;
    }

    public final String getCountry() {
        return this.f3377q;
    }

    public final String getCountryCode() {
        return this.f3378r;
    }

    public final List<Crossroad> getCrossroads() {
        return this.f3373m;
    }

    public final String getDistrict() {
        return this.f3364d;
    }

    public final String getFormatAddress() {
        return this.f3361a;
    }

    public final String getNeighborhood() {
        return this.f3366f;
    }

    public final List<PoiItem> getPois() {
        return this.f3374n;
    }

    public final String getProvince() {
        return this.f3362b;
    }

    public final List<RegeocodeRoad> getRoads() {
        return this.f3372l;
    }

    public final StreetNumber getStreetNumber() {
        return this.f3368h;
    }

    public final String getTowncode() {
        return this.f3371k;
    }

    public final String getTownship() {
        return this.f3365e;
    }

    public final void setAdCode(String str) {
        this.f3370j = str;
    }

    public final void setAois(List<AoiItem> list) {
        this.f3376p = list;
    }

    public final void setBuilding(String str) {
        this.f3367g = str;
    }

    public final void setBusinessAreas(List<BusinessArea> list) {
        this.f3375o = list;
    }

    public final void setCity(String str) {
        this.f3363c = str;
    }

    public final void setCityCode(String str) {
        this.f3369i = str;
    }

    public final void setCountry(String str) {
        this.f3377q = str;
    }

    public final void setCountryCode(String str) {
        this.f3378r = str;
    }

    public final void setCrossroads(List<Crossroad> list) {
        this.f3373m = list;
    }

    public final void setDistrict(String str) {
        this.f3364d = str;
    }

    public final void setFormatAddress(String str) {
        this.f3361a = str;
    }

    public final void setNeighborhood(String str) {
        this.f3366f = str;
    }

    public final void setPois(List<PoiItem> list) {
        this.f3374n = list;
    }

    public final void setProvince(String str) {
        this.f3362b = str;
    }

    public final void setRoads(List<RegeocodeRoad> list) {
        this.f3372l = list;
    }

    public final void setStreetNumber(StreetNumber streetNumber) {
        this.f3368h = streetNumber;
    }

    public final void setTowncode(String str) {
        this.f3371k = str;
    }

    public final void setTownship(String str) {
        this.f3365e = str;
    }

    /* synthetic */ RegeocodeAddress(Parcel parcel, byte b) {
        this(parcel);
    }

    public RegeocodeAddress() {
        this.f3372l = new ArrayList();
        this.f3373m = new ArrayList();
        this.f3374n = new ArrayList();
        this.f3375o = new ArrayList();
        this.f3376p = new ArrayList();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3361a);
        parcel.writeString(this.f3362b);
        parcel.writeString(this.f3363c);
        parcel.writeString(this.f3364d);
        parcel.writeString(this.f3365e);
        parcel.writeString(this.f3366f);
        parcel.writeString(this.f3367g);
        parcel.writeValue(this.f3368h);
        parcel.writeList(this.f3372l);
        parcel.writeList(this.f3373m);
        parcel.writeList(this.f3374n);
        parcel.writeString(this.f3369i);
        parcel.writeString(this.f3370j);
        parcel.writeList(this.f3375o);
        parcel.writeList(this.f3376p);
        parcel.writeString(this.f3371k);
        parcel.writeString(this.f3377q);
        parcel.writeString(this.f3378r);
    }

    private RegeocodeAddress(Parcel parcel) {
        this.f3372l = new ArrayList();
        this.f3373m = new ArrayList();
        this.f3374n = new ArrayList();
        this.f3375o = new ArrayList();
        this.f3376p = new ArrayList();
        this.f3361a = parcel.readString();
        this.f3362b = parcel.readString();
        this.f3363c = parcel.readString();
        this.f3364d = parcel.readString();
        this.f3365e = parcel.readString();
        this.f3366f = parcel.readString();
        this.f3367g = parcel.readString();
        this.f3368h = (StreetNumber) parcel.readValue(StreetNumber.class.getClassLoader());
        this.f3372l = parcel.readArrayList(Road.class.getClassLoader());
        this.f3373m = parcel.readArrayList(Crossroad.class.getClassLoader());
        this.f3374n = parcel.readArrayList(PoiItem.class.getClassLoader());
        this.f3369i = parcel.readString();
        this.f3370j = parcel.readString();
        this.f3375o = parcel.readArrayList(BusinessArea.class.getClassLoader());
        this.f3376p = parcel.readArrayList(AoiItem.class.getClassLoader());
        this.f3371k = parcel.readString();
        this.f3377q = parcel.readString();
        this.f3378r = parcel.readString();
    }
}
