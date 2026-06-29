package com.amap.api.services.busline;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BusStationItem implements Parcelable {
    public static final Parcelable.Creator<BusStationItem> CREATOR = new Parcelable.Creator<BusStationItem>() { // from class: com.amap.api.services.busline.BusStationItem.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ BusStationItem[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusStationItem createFromParcel(Parcel parcel) {
            return m4009a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static BusStationItem m4009a(Parcel parcel) {
            return new BusStationItem(parcel, (byte) 0);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3204a;

    /* JADX INFO: renamed from: b */
    private String f3205b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3206c;

    /* JADX INFO: renamed from: d */
    private String f3207d;

    /* JADX INFO: renamed from: e */
    private String f3208e;

    /* JADX INFO: renamed from: f */
    private List<BusLineItem> f3209f;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdCode() {
        return this.f3208e;
    }

    public List<BusLineItem> getBusLineItems() {
        return this.f3209f;
    }

    public String getBusStationId() {
        return this.f3204a;
    }

    public String getBusStationName() {
        return this.f3205b;
    }

    public String getCityCode() {
        return this.f3207d;
    }

    public LatLonPoint getLatLonPoint() {
        return this.f3206c;
    }

    public void setAdCode(String str) {
        this.f3208e = str;
    }

    public void setBusLineItems(List<BusLineItem> list) {
        this.f3209f = list;
    }

    public void setBusStationId(String str) {
        this.f3204a = str;
    }

    public void setBusStationName(String str) {
        this.f3205b = str;
    }

    public void setCityCode(String str) {
        this.f3207d = str;
    }

    public void setLatLonPoint(LatLonPoint latLonPoint) {
        this.f3206c = latLonPoint;
    }

    /* synthetic */ BusStationItem(Parcel parcel, byte b) {
        this(parcel);
    }

    public BusStationItem() {
        this.f3209f = new ArrayList();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        BusStationItem busStationItem = (BusStationItem) obj;
        String str = this.f3204a;
        if (str == null) {
            if (busStationItem.f3204a != null) {
                return false;
            }
        } else if (!str.equals(busStationItem.f3204a)) {
            return false;
        }
        return true;
    }

    public int hashCode() {
        String str = this.f3204a;
        return (str == null ? 0 : str.hashCode()) + 31;
    }

    public String toString() {
        return "BusStationName: " + this.f3205b + " LatLonPoint: " + this.f3206c.toString() + " BusLines: " + m4008a(this.f3209f) + " CityCode: " + this.f3207d + " AdCode: " + this.f3208e;
    }

    /* JADX INFO: renamed from: a */
    private static String m4008a(List<BusLineItem> list) {
        StringBuffer stringBuffer = new StringBuffer();
        if (list != null) {
            for (int i = 0; i < list.size(); i++) {
                stringBuffer.append(list.get(i).getBusLineName());
                if (i < list.size() - 1) {
                    stringBuffer.append("|");
                }
            }
        }
        return stringBuffer.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3205b);
        parcel.writeString(this.f3204a);
        parcel.writeValue(this.f3206c);
        parcel.writeString(this.f3207d);
        parcel.writeString(this.f3208e);
        parcel.writeList(this.f3209f);
    }

    private BusStationItem(Parcel parcel) {
        this.f3209f = new ArrayList();
        this.f3205b = parcel.readString();
        this.f3204a = parcel.readString();
        this.f3206c = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3207d = parcel.readString();
        this.f3208e = parcel.readString();
        this.f3209f = parcel.readArrayList(BusLineItem.class.getClassLoader());
    }
}
