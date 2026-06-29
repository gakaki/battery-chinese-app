package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RouteSearchCity extends SearchCity implements Parcelable {
    public static final Parcelable.Creator<RouteSearchCity> CREATOR = new Parcelable.Creator<RouteSearchCity>() { // from class: com.amap.api.services.route.RouteSearchCity.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ RouteSearchCity[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RouteSearchCity createFromParcel(Parcel parcel) {
            return m4142a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RouteSearchCity m4142a(Parcel parcel) {
            return new RouteSearchCity(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    List<District> f3755a;

    @Override // com.amap.api.services.route.SearchCity, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<District> getDistricts() {
        return this.f3755a;
    }

    public void setDistricts(List<District> list) {
        this.f3755a = list;
    }

    @Override // com.amap.api.services.route.SearchCity, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeTypedList(this.f3755a);
    }

    public RouteSearchCity(Parcel parcel) {
        super(parcel);
        this.f3755a = new ArrayList();
        this.f3755a = parcel.createTypedArrayList(District.CREATOR);
    }

    public RouteSearchCity() {
        this.f3755a = new ArrayList();
    }
}
