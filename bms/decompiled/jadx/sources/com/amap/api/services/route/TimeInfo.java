package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TimeInfo implements Parcelable {
    public static final Parcelable.Creator<TimeInfo> CREATOR = new Parcelable.Creator<TimeInfo>() { // from class: com.amap.api.services.route.TimeInfo.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ TimeInfo[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TimeInfo createFromParcel(Parcel parcel) {
            return m4159a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static TimeInfo m4159a(Parcel parcel) {
            return new TimeInfo(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private long f3848a;

    /* JADX INFO: renamed from: b */
    private List<TimeInfosElement> f3849b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<TimeInfosElement> getElements() {
        return this.f3849b;
    }

    public long getStartTime() {
        return this.f3848a;
    }

    public void setElements(List<TimeInfosElement> list) {
        this.f3849b = list;
    }

    public void setStartTime(long j) {
        this.f3848a = j;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeLong(this.f3848a);
        parcel.writeTypedList(this.f3849b);
    }

    public TimeInfo(Parcel parcel) {
        this.f3849b = new ArrayList();
        this.f3848a = parcel.readInt();
        this.f3849b = parcel.createTypedArrayList(TimeInfosElement.CREATOR);
    }

    public TimeInfo() {
        this.f3849b = new ArrayList();
    }
}
