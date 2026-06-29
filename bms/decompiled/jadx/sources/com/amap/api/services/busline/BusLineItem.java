package com.amap.api.services.busline;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.services.core.LatLonPoint;
import com.taobao.weex.p023el.parse.Operators;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BusLineItem implements Parcelable {
    public static final Parcelable.Creator<BusLineItem> CREATOR = new Parcelable.Creator<BusLineItem>() { // from class: com.amap.api.services.busline.BusLineItem.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ BusLineItem[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusLineItem createFromParcel(Parcel parcel) {
            return m4006a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static BusLineItem m4006a(Parcel parcel) {
            return new BusLineItem(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3176a;

    /* JADX INFO: renamed from: b */
    private String f3177b;

    /* JADX INFO: renamed from: c */
    private String f3178c;

    /* JADX INFO: renamed from: d */
    private String f3179d;

    /* JADX INFO: renamed from: e */
    private List<LatLonPoint> f3180e;

    /* JADX INFO: renamed from: f */
    private List<LatLonPoint> f3181f;

    /* JADX INFO: renamed from: g */
    private String f3182g;

    /* JADX INFO: renamed from: h */
    private String f3183h;

    /* JADX INFO: renamed from: i */
    private String f3184i;

    /* JADX INFO: renamed from: j */
    private Date f3185j;

    /* JADX INFO: renamed from: k */
    private Date f3186k;

    /* JADX INFO: renamed from: l */
    private String f3187l;

    /* JADX INFO: renamed from: m */
    private float f3188m;

    /* JADX INFO: renamed from: n */
    private float f3189n;

    /* JADX INFO: renamed from: o */
    private List<BusStationItem> f3190o;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public float getBasicPrice() {
        return this.f3188m;
    }

    public List<LatLonPoint> getBounds() {
        return this.f3181f;
    }

    public String getBusCompany() {
        return this.f3187l;
    }

    public String getBusLineId() {
        return this.f3182g;
    }

    public String getBusLineName() {
        return this.f3177b;
    }

    public String getBusLineType() {
        return this.f3178c;
    }

    public List<BusStationItem> getBusStations() {
        return this.f3190o;
    }

    public String getCityCode() {
        return this.f3179d;
    }

    public List<LatLonPoint> getDirectionsCoordinates() {
        return this.f3180e;
    }

    public float getDistance() {
        return this.f3176a;
    }

    public String getOriginatingStation() {
        return this.f3183h;
    }

    public String getTerminalStation() {
        return this.f3184i;
    }

    public float getTotalPrice() {
        return this.f3189n;
    }

    public void setBasicPrice(float f) {
        this.f3188m = f;
    }

    public void setBounds(List<LatLonPoint> list) {
        this.f3181f = list;
    }

    public void setBusCompany(String str) {
        this.f3187l = str;
    }

    public void setBusLineId(String str) {
        this.f3182g = str;
    }

    public void setBusLineName(String str) {
        this.f3177b = str;
    }

    public void setBusLineType(String str) {
        this.f3178c = str;
    }

    public void setBusStations(List<BusStationItem> list) {
        this.f3190o = list;
    }

    public void setCityCode(String str) {
        this.f3179d = str;
    }

    public void setDirectionsCoordinates(List<LatLonPoint> list) {
        this.f3180e = list;
    }

    public void setDistance(float f) {
        this.f3176a = f;
    }

    public void setOriginatingStation(String str) {
        this.f3183h = str;
    }

    public void setTerminalStation(String str) {
        this.f3184i = str;
    }

    public void setTotalPrice(float f) {
        this.f3189n = f;
    }

    public BusLineItem() {
        this.f3180e = new ArrayList();
        this.f3181f = new ArrayList();
        this.f3190o = new ArrayList();
    }

    public Date getFirstBusTime() {
        Date date = this.f3185j;
        if (date == null) {
            return null;
        }
        return (Date) date.clone();
    }

    public void setFirstBusTime(Date date) {
        if (date == null) {
            this.f3185j = null;
        } else {
            this.f3185j = (Date) date.clone();
        }
    }

    public Date getLastBusTime() {
        Date date = this.f3186k;
        if (date == null) {
            return null;
        }
        return (Date) date.clone();
    }

    public void setLastBusTime(Date date) {
        if (date == null) {
            this.f3186k = null;
        } else {
            this.f3186k = (Date) date.clone();
        }
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        BusLineItem busLineItem = (BusLineItem) obj;
        String str = this.f3182g;
        if (str == null) {
            if (busLineItem.f3182g != null) {
                return false;
            }
        } else if (!str.equals(busLineItem.f3182g)) {
            return false;
        }
        return true;
    }

    public int hashCode() {
        String str = this.f3182g;
        return (str == null ? 0 : str.hashCode()) + 31;
    }

    public String toString() {
        return this.f3177b + Operators.SPACE_STR + C0644fq.m1907a(this.f3185j) + Operators.SUB + C0644fq.m1907a(this.f3186k);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeFloat(this.f3176a);
        parcel.writeString(this.f3177b);
        parcel.writeString(this.f3178c);
        parcel.writeString(this.f3179d);
        parcel.writeList(this.f3180e);
        parcel.writeList(this.f3181f);
        parcel.writeString(this.f3182g);
        parcel.writeString(this.f3183h);
        parcel.writeString(this.f3184i);
        parcel.writeString(C0644fq.m1907a(this.f3185j));
        parcel.writeString(C0644fq.m1907a(this.f3186k));
        parcel.writeString(this.f3187l);
        parcel.writeFloat(this.f3188m);
        parcel.writeFloat(this.f3189n);
        parcel.writeList(this.f3190o);
    }

    public BusLineItem(Parcel parcel) {
        this.f3180e = new ArrayList();
        this.f3181f = new ArrayList();
        this.f3190o = new ArrayList();
        this.f3176a = parcel.readFloat();
        this.f3177b = parcel.readString();
        this.f3178c = parcel.readString();
        this.f3179d = parcel.readString();
        this.f3180e = parcel.readArrayList(LatLonPoint.class.getClassLoader());
        this.f3181f = parcel.readArrayList(LatLonPoint.class.getClassLoader());
        this.f3182g = parcel.readString();
        this.f3183h = parcel.readString();
        this.f3184i = parcel.readString();
        this.f3185j = C0644fq.m1917e(parcel.readString());
        this.f3186k = C0644fq.m1917e(parcel.readString());
        this.f3187l = parcel.readString();
        this.f3188m = parcel.readFloat();
        this.f3189n = parcel.readFloat();
        this.f3190o = parcel.readArrayList(BusStationItem.class.getClassLoader());
    }
}
