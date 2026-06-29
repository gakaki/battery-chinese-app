package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RideStep implements Parcelable {
    public static final Parcelable.Creator<RideStep> CREATOR = new Parcelable.Creator<RideStep>() { // from class: com.amap.api.services.route.RideStep.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RideStep createFromParcel(Parcel parcel) {
            return m4118a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RideStep[] newArray(int i) {
            return m4119a(i);
        }

        /* JADX INFO: renamed from: a */
        private static RideStep m4118a(Parcel parcel) {
            return new RideStep(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RideStep[] m4119a(int i) {
            return new RideStep[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3678a;

    /* JADX INFO: renamed from: b */
    private String f3679b;

    /* JADX INFO: renamed from: c */
    private String f3680c;

    /* JADX INFO: renamed from: d */
    private float f3681d;

    /* JADX INFO: renamed from: e */
    private float f3682e;

    /* JADX INFO: renamed from: f */
    private List<LatLonPoint> f3683f;

    /* JADX INFO: renamed from: g */
    private String f3684g;

    /* JADX INFO: renamed from: h */
    private String f3685h;

    /* JADX INFO: renamed from: i */
    private int f3686i;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAction() {
        return this.f3684g;
    }

    public String getAssistantAction() {
        return this.f3685h;
    }

    public float getDistance() {
        return this.f3681d;
    }

    public float getDuration() {
        return this.f3682e;
    }

    public String getInstruction() {
        return this.f3678a;
    }

    public String getOrientation() {
        return this.f3679b;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3683f;
    }

    public String getRoad() {
        return this.f3680c;
    }

    public int getRoadType() {
        return this.f3686i;
    }

    public void setAction(String str) {
        this.f3684g = str;
    }

    public void setAssistantAction(String str) {
        this.f3685h = str;
    }

    public void setDistance(float f) {
        this.f3681d = f;
    }

    public void setDuration(float f) {
        this.f3682e = f;
    }

    public void setInstruction(String str) {
        this.f3678a = str;
    }

    public void setOrientation(String str) {
        this.f3679b = str;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3683f = list;
    }

    public void setRoad(String str) {
        this.f3680c = str;
    }

    public void setRoadType(int i) {
        this.f3686i = i;
    }

    public RideStep() {
        this.f3683f = new ArrayList();
    }

    protected RideStep(Parcel parcel) {
        this.f3683f = new ArrayList();
        this.f3678a = parcel.readString();
        this.f3679b = parcel.readString();
        this.f3680c = parcel.readString();
        this.f3681d = parcel.readFloat();
        this.f3682e = parcel.readFloat();
        this.f3683f = parcel.createTypedArrayList(LatLonPoint.CREATOR);
        this.f3684g = parcel.readString();
        this.f3685h = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3678a);
        parcel.writeString(this.f3679b);
        parcel.writeString(this.f3680c);
        parcel.writeFloat(this.f3681d);
        parcel.writeFloat(this.f3682e);
        parcel.writeTypedList(this.f3683f);
        parcel.writeString(this.f3684g);
        parcel.writeString(this.f3685h);
    }
}
