package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class RailwaySpace implements Parcelable {
    public static final Parcelable.Creator<RailwaySpace> CREATOR = new Parcelable.Creator<RailwaySpace>() { // from class: com.amap.api.services.route.RailwaySpace.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RailwaySpace createFromParcel(Parcel parcel) {
            return m4109a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RailwaySpace[] newArray(int i) {
            return m4110a(i);
        }

        /* JADX INFO: renamed from: a */
        private static RailwaySpace m4109a(Parcel parcel) {
            return new RailwaySpace(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RailwaySpace[] m4110a(int i) {
            return new RailwaySpace[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3663a;

    /* JADX INFO: renamed from: b */
    private float f3664b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getCode() {
        return this.f3663a;
    }

    public float getCost() {
        return this.f3664b;
    }

    public RailwaySpace(String str, float f) {
        this.f3663a = str;
        this.f3664b = f;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3663a);
        parcel.writeFloat(this.f3664b);
    }

    protected RailwaySpace(Parcel parcel) {
        this.f3663a = parcel.readString();
        this.f3664b = parcel.readFloat();
    }
}
