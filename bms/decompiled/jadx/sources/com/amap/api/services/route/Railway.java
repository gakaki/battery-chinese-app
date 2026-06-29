package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class Railway implements Parcelable {
    public static final Parcelable.Creator<Railway> CREATOR = new Parcelable.Creator<Railway>() { // from class: com.amap.api.services.route.Railway.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Railway createFromParcel(Parcel parcel) {
            return m4107a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Railway[] newArray(int i) {
            return m4108a(i);
        }

        /* JADX INFO: renamed from: a */
        private static Railway m4107a(Parcel parcel) {
            return new Railway(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static Railway[] m4108a(int i) {
            return new Railway[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3661a;

    /* JADX INFO: renamed from: b */
    private String f3662b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getID() {
        return this.f3661a;
    }

    public String getName() {
        return this.f3662b;
    }

    public void setID(String str) {
        this.f3661a = str;
    }

    public void setName(String str) {
        this.f3662b = str;
    }

    public Railway() {
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3661a);
        parcel.writeString(this.f3662b);
    }

    protected Railway(Parcel parcel) {
        this.f3661a = parcel.readString();
        this.f3662b = parcel.readString();
    }
}
