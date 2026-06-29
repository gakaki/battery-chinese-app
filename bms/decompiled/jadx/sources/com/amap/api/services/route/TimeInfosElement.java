package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TimeInfosElement implements Parcelable {
    public static final Parcelable.Creator<TimeInfosElement> CREATOR = new Parcelable.Creator<TimeInfosElement>() { // from class: com.amap.api.services.route.TimeInfosElement.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ TimeInfosElement[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TimeInfosElement createFromParcel(Parcel parcel) {
            return m4160a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static TimeInfosElement m4160a(Parcel parcel) {
            return new TimeInfosElement(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    int f3850a;

    /* JADX INFO: renamed from: b */
    float f3851b;

    /* JADX INFO: renamed from: c */
    float f3852c;

    /* JADX INFO: renamed from: d */
    int f3853d;

    /* JADX INFO: renamed from: e */
    private List<TMC> f3854e;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public float getDuration() {
        return this.f3851b;
    }

    public int getPathindex() {
        return this.f3850a;
    }

    public int getRestriction() {
        return this.f3853d;
    }

    public List<TMC> getTMCs() {
        return this.f3854e;
    }

    public float getTolls() {
        return this.f3852c;
    }

    public void setDuration(float f) {
        this.f3851b = f;
    }

    public void setPathindex(int i) {
        this.f3850a = i;
    }

    public void setRestriction(int i) {
        this.f3853d = i;
    }

    public void setTMCs(List<TMC> list) {
        this.f3854e = list;
    }

    public void setTolls(float f) {
        this.f3852c = f;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.f3850a);
        parcel.writeFloat(this.f3851b);
        parcel.writeFloat(this.f3852c);
        parcel.writeInt(this.f3853d);
        parcel.writeTypedList(this.f3854e);
    }

    public TimeInfosElement(Parcel parcel) {
        this.f3854e = new ArrayList();
        this.f3850a = parcel.readInt();
        this.f3851b = parcel.readFloat();
        this.f3852c = parcel.readFloat();
        this.f3853d = parcel.readInt();
        this.f3854e = parcel.createTypedArrayList(TMC.CREATOR);
    }

    public TimeInfosElement() {
        this.f3854e = new ArrayList();
    }
}
