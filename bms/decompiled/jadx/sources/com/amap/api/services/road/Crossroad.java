package com.amap.api.services.road;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class Crossroad extends Road implements Parcelable {
    public static final Parcelable.Creator<Crossroad> CREATOR = new Parcelable.Creator<Crossroad>() { // from class: com.amap.api.services.road.Crossroad.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ Crossroad[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Crossroad createFromParcel(Parcel parcel) {
            return m4076a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static Crossroad m4076a(Parcel parcel) {
            return new Crossroad(parcel, (byte) 0);
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3524a;

    /* JADX INFO: renamed from: b */
    private String f3525b;

    /* JADX INFO: renamed from: c */
    private String f3526c;

    /* JADX INFO: renamed from: d */
    private String f3527d;

    /* JADX INFO: renamed from: e */
    private String f3528e;

    /* JADX INFO: renamed from: f */
    private String f3529f;

    @Override // com.amap.api.services.road.Road, android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String getDirection() {
        return this.f3525b;
    }

    public final float getDistance() {
        return this.f3524a;
    }

    public final String getFirstRoadId() {
        return this.f3526c;
    }

    public final String getFirstRoadName() {
        return this.f3527d;
    }

    public final String getSecondRoadId() {
        return this.f3528e;
    }

    public final String getSecondRoadName() {
        return this.f3529f;
    }

    public final void setDirection(String str) {
        this.f3525b = str;
    }

    public final void setDistance(float f) {
        this.f3524a = f;
    }

    public final void setFirstRoadId(String str) {
        this.f3526c = str;
    }

    public final void setFirstRoadName(String str) {
        this.f3527d = str;
    }

    public final void setSecondRoadId(String str) {
        this.f3528e = str;
    }

    public final void setSecondRoadName(String str) {
        this.f3529f = str;
    }

    /* synthetic */ Crossroad(Parcel parcel, byte b) {
        this(parcel);
    }

    public Crossroad() {
    }

    @Override // com.amap.api.services.road.Road, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeFloat(this.f3524a);
        parcel.writeString(this.f3525b);
        parcel.writeString(this.f3526c);
        parcel.writeString(this.f3527d);
        parcel.writeString(this.f3528e);
        parcel.writeString(this.f3529f);
    }

    private Crossroad(Parcel parcel) {
        super(parcel);
        this.f3524a = parcel.readFloat();
        this.f3525b = parcel.readString();
        this.f3526c = parcel.readString();
        this.f3527d = parcel.readString();
        this.f3528e = parcel.readString();
        this.f3529f = parcel.readString();
    }
}
