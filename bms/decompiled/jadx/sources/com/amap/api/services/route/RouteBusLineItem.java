package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.busline.BusLineItem;
import com.amap.api.services.busline.BusStationItem;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RouteBusLineItem extends BusLineItem implements Parcelable {
    public static final Parcelable.Creator<RouteBusLineItem> CREATOR = new Parcelable.Creator<RouteBusLineItem>() { // from class: com.amap.api.services.route.RouteBusLineItem.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ RouteBusLineItem[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RouteBusLineItem createFromParcel(Parcel parcel) {
            return m4120a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RouteBusLineItem m4120a(Parcel parcel) {
            return new RouteBusLineItem(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private BusStationItem f3687a;

    /* JADX INFO: renamed from: b */
    private BusStationItem f3688b;

    /* JADX INFO: renamed from: c */
    private List<LatLonPoint> f3689c;

    /* JADX INFO: renamed from: d */
    private int f3690d;

    /* JADX INFO: renamed from: e */
    private List<BusStationItem> f3691e;

    /* JADX INFO: renamed from: f */
    private float f3692f;

    @Override // com.amap.api.services.busline.BusLineItem, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public BusStationItem getArrivalBusStation() {
        return this.f3688b;
    }

    public BusStationItem getDepartureBusStation() {
        return this.f3687a;
    }

    public float getDuration() {
        return this.f3692f;
    }

    public int getPassStationNum() {
        return this.f3690d;
    }

    public List<BusStationItem> getPassStations() {
        return this.f3691e;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3689c;
    }

    public void setArrivalBusStation(BusStationItem busStationItem) {
        this.f3688b = busStationItem;
    }

    public void setDepartureBusStation(BusStationItem busStationItem) {
        this.f3687a = busStationItem;
    }

    public void setDuration(float f) {
        this.f3692f = f;
    }

    public void setPassStationNum(int i) {
        this.f3690d = i;
    }

    public void setPassStations(List<BusStationItem> list) {
        this.f3691e = list;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3689c = list;
    }

    @Override // com.amap.api.services.busline.BusLineItem, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeParcelable(this.f3687a, i);
        parcel.writeParcelable(this.f3688b, i);
        parcel.writeTypedList(this.f3689c);
        parcel.writeInt(this.f3690d);
        parcel.writeTypedList(this.f3691e);
        parcel.writeFloat(this.f3692f);
    }

    public RouteBusLineItem(Parcel parcel) {
        super(parcel);
        this.f3689c = new ArrayList();
        this.f3691e = new ArrayList();
        this.f3687a = (BusStationItem) parcel.readParcelable(BusStationItem.class.getClassLoader());
        this.f3688b = (BusStationItem) parcel.readParcelable(BusStationItem.class.getClassLoader());
        this.f3689c = parcel.createTypedArrayList(LatLonPoint.CREATOR);
        this.f3690d = parcel.readInt();
        this.f3691e = parcel.createTypedArrayList(BusStationItem.CREATOR);
        this.f3692f = parcel.readFloat();
    }

    public RouteBusLineItem() {
        this.f3689c = new ArrayList();
        this.f3691e = new ArrayList();
    }

    @Override // com.amap.api.services.busline.BusLineItem
    public int hashCode() {
        int iHashCode = super.hashCode() * 31;
        BusStationItem busStationItem = this.f3688b;
        int iHashCode2 = (iHashCode + (busStationItem == null ? 0 : busStationItem.hashCode())) * 31;
        BusStationItem busStationItem2 = this.f3687a;
        return iHashCode2 + (busStationItem2 != null ? busStationItem2.hashCode() : 0);
    }

    @Override // com.amap.api.services.busline.BusLineItem
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!super.equals(obj) || getClass() != obj.getClass()) {
            return false;
        }
        RouteBusLineItem routeBusLineItem = (RouteBusLineItem) obj;
        BusStationItem busStationItem = this.f3688b;
        if (busStationItem == null) {
            if (routeBusLineItem.f3688b != null) {
                return false;
            }
        } else if (!busStationItem.equals(routeBusLineItem.f3688b)) {
            return false;
        }
        BusStationItem busStationItem2 = this.f3687a;
        if (busStationItem2 == null) {
            if (routeBusLineItem.f3687a != null) {
                return false;
            }
        } else if (!busStationItem2.equals(routeBusLineItem.f3687a)) {
            return false;
        }
        return true;
    }
}
