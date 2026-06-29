package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class WalkStep implements Parcelable {
    public static final Parcelable.Creator<WalkStep> CREATOR = new Parcelable.Creator<WalkStep>() { // from class: com.amap.api.services.route.WalkStep.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ WalkStep[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ WalkStep createFromParcel(Parcel parcel) {
            return m4172a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static WalkStep m4172a(Parcel parcel) {
            return new WalkStep(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3885a;

    /* JADX INFO: renamed from: b */
    private String f3886b;

    /* JADX INFO: renamed from: c */
    private String f3887c;

    /* JADX INFO: renamed from: d */
    private float f3888d;

    /* JADX INFO: renamed from: e */
    private float f3889e;

    /* JADX INFO: renamed from: f */
    private List<LatLonPoint> f3890f;

    /* JADX INFO: renamed from: g */
    private String f3891g;

    /* JADX INFO: renamed from: h */
    private String f3892h;

    /* JADX INFO: renamed from: i */
    private int f3893i;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAction() {
        return this.f3891g;
    }

    public String getAssistantAction() {
        return this.f3892h;
    }

    public float getDistance() {
        return this.f3888d;
    }

    public float getDuration() {
        return this.f3889e;
    }

    public String getInstruction() {
        return this.f3885a;
    }

    public String getOrientation() {
        return this.f3886b;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3890f;
    }

    public String getRoad() {
        return this.f3887c;
    }

    public int getRoadType() {
        return this.f3893i;
    }

    public void setAction(String str) {
        this.f3891g = str;
    }

    public void setAssistantAction(String str) {
        this.f3892h = str;
    }

    public void setDistance(float f) {
        this.f3888d = f;
    }

    public void setDuration(float f) {
        this.f3889e = f;
    }

    public void setInstruction(String str) {
        this.f3885a = str;
    }

    public void setOrientation(String str) {
        this.f3886b = str;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3890f = list;
    }

    public void setRoad(String str) {
        this.f3887c = str;
    }

    public void setRoadType(int i) {
        this.f3893i = i;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3885a);
        parcel.writeString(this.f3886b);
        parcel.writeString(this.f3887c);
        parcel.writeFloat(this.f3888d);
        parcel.writeFloat(this.f3889e);
        parcel.writeTypedList(this.f3890f);
        parcel.writeString(this.f3891g);
        parcel.writeString(this.f3892h);
        parcel.writeInt(this.f3893i);
    }

    public WalkStep(Parcel parcel) {
        this.f3890f = new ArrayList();
        this.f3885a = parcel.readString();
        this.f3886b = parcel.readString();
        this.f3887c = parcel.readString();
        this.f3888d = parcel.readFloat();
        this.f3889e = parcel.readFloat();
        this.f3890f = parcel.createTypedArrayList(LatLonPoint.CREATOR);
        this.f3891g = parcel.readString();
        this.f3892h = parcel.readString();
        this.f3893i = parcel.readInt();
    }

    public WalkStep() {
        this.f3890f = new ArrayList();
    }
}
