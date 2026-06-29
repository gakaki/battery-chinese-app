package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class DistanceItem implements Parcelable {
    public static final Parcelable.Creator<DistanceItem> CREATOR = new Parcelable.Creator<DistanceItem>() { // from class: com.amap.api.services.route.DistanceItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistanceItem createFromParcel(Parcel parcel) {
            return m4086a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistanceItem[] newArray(int i) {
            return m4087a(i);
        }

        /* JADX INFO: renamed from: a */
        private static DistanceItem m4086a(Parcel parcel) {
            return new DistanceItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DistanceItem[] m4087a(int i) {
            return new DistanceItem[i];
        }
    };
    public final int ERROR_CODE_NOT_IN_CHINA;
    public final int ERROR_CODE_NO_DRIVE;
    public final int ERROR_CODE_TOO_FAR;

    /* JADX INFO: renamed from: a */
    private int f3582a;

    /* JADX INFO: renamed from: b */
    private int f3583b;

    /* JADX INFO: renamed from: c */
    private float f3584c;

    /* JADX INFO: renamed from: d */
    private float f3585d;

    /* JADX INFO: renamed from: e */
    private String f3586e;

    /* JADX INFO: renamed from: f */
    private int f3587f;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getDestId() {
        return this.f3583b;
    }

    public float getDistance() {
        return this.f3584c;
    }

    public float getDuration() {
        return this.f3585d;
    }

    public int getErrorCode() {
        return this.f3587f;
    }

    public String getErrorInfo() {
        return this.f3586e;
    }

    public int getOriginId() {
        return this.f3582a;
    }

    public void setDestId(int i) {
        this.f3583b = i;
    }

    public void setDistance(float f) {
        this.f3584c = f;
    }

    public void setDuration(float f) {
        this.f3585d = f;
    }

    public void setErrorCode(int i) {
        this.f3587f = i;
    }

    public void setErrorInfo(String str) {
        this.f3586e = str;
    }

    public void setOriginId(int i) {
        this.f3582a = i;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.f3582a);
        parcel.writeInt(this.f3583b);
        parcel.writeFloat(this.f3584c);
        parcel.writeFloat(this.f3585d);
        parcel.writeString(this.f3586e);
        parcel.writeInt(this.f3587f);
    }

    public DistanceItem() {
        this.ERROR_CODE_NO_DRIVE = 1;
        this.ERROR_CODE_TOO_FAR = 2;
        this.ERROR_CODE_NOT_IN_CHINA = 3;
        this.f3582a = 1;
        this.f3583b = 1;
        this.f3584c = 0.0f;
        this.f3585d = 0.0f;
    }

    protected DistanceItem(Parcel parcel) {
        this.ERROR_CODE_NO_DRIVE = 1;
        this.ERROR_CODE_TOO_FAR = 2;
        this.ERROR_CODE_NOT_IN_CHINA = 3;
        this.f3582a = 1;
        this.f3583b = 1;
        this.f3584c = 0.0f;
        this.f3585d = 0.0f;
        this.f3582a = parcel.readInt();
        this.f3583b = parcel.readInt();
        this.f3584c = parcel.readFloat();
        this.f3585d = parcel.readFloat();
        this.f3586e = parcel.readString();
        this.f3587f = parcel.readInt();
    }
}
