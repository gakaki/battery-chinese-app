package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class SearchCity implements Parcelable {
    public static final Parcelable.Creator<SearchCity> CREATOR = new Parcelable.Creator<SearchCity>() { // from class: com.amap.api.services.route.SearchCity.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ SearchCity[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ SearchCity createFromParcel(Parcel parcel) {
            return m4153a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static SearchCity m4153a(Parcel parcel) {
            return new SearchCity(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3828a;

    /* JADX INFO: renamed from: b */
    private String f3829b;

    /* JADX INFO: renamed from: c */
    private String f3830c;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getSearchCityAdCode() {
        return this.f3830c;
    }

    public String getSearchCityName() {
        return this.f3828a;
    }

    public String getSearchCitycode() {
        return this.f3829b;
    }

    public void setSearchCityName(String str) {
        this.f3828a = str;
    }

    public void setSearchCitycode(String str) {
        this.f3829b = str;
    }

    public void setSearchCityhAdCode(String str) {
        this.f3830c = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3828a);
        parcel.writeString(this.f3829b);
        parcel.writeString(this.f3830c);
    }

    public SearchCity(Parcel parcel) {
        this.f3828a = parcel.readString();
        this.f3829b = parcel.readString();
        this.f3830c = parcel.readString();
    }

    public SearchCity() {
    }
}
