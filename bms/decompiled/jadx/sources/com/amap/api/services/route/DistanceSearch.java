package com.amap.api.services.route;

import android.content.Context;
import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.col.p1093sl.C0694hm;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.interfaces.IDistanceSearch;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DistanceSearch {
    public static final String EXTENSIONS_ALL = "all";
    public static final String EXTENSIONS_BASE = "base";
    public static final int TYPE_DISTANCE = 0;
    public static final int TYPE_DRIVING_DISTANCE = 1;
    public static final int TYPE_WALK_DISTANCE = 3;

    /* JADX INFO: renamed from: a */
    private IDistanceSearch f3590a;

    public interface OnDistanceSearchListener {
        void onDistanceSearched(DistanceResult distanceResult, int i);
    }

    public DistanceSearch(Context context) throws AMapException {
        if (this.f3590a == null) {
            try {
                this.f3590a = new C0694hm(context);
            } catch (Exception e) {
                e.printStackTrace();
                if (e instanceof AMapException) {
                    throw ((AMapException) e);
                }
            }
        }
    }

    public void setDistanceSearchListener(OnDistanceSearchListener onDistanceSearchListener) {
        IDistanceSearch iDistanceSearch = this.f3590a;
        if (iDistanceSearch != null) {
            iDistanceSearch.setDistanceSearchListener(onDistanceSearchListener);
        }
    }

    public DistanceResult calculateRouteDistance(DistanceQuery distanceQuery) throws AMapException {
        IDistanceSearch iDistanceSearch = this.f3590a;
        if (iDistanceSearch != null) {
            return iDistanceSearch.calculateRouteDistance(distanceQuery);
        }
        return null;
    }

    public void calculateRouteDistanceAsyn(DistanceQuery distanceQuery) {
        IDistanceSearch iDistanceSearch = this.f3590a;
        if (iDistanceSearch != null) {
            iDistanceSearch.calculateRouteDistanceAsyn(distanceQuery);
        }
    }

    public static class DistanceQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<DistanceQuery> CREATOR = new Parcelable.Creator<DistanceQuery>() { // from class: com.amap.api.services.route.DistanceSearch.DistanceQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DistanceQuery createFromParcel(Parcel parcel) {
                return m4090a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DistanceQuery[] newArray(int i) {
                return m4091a(i);
            }

            /* JADX INFO: renamed from: a */
            private static DistanceQuery m4090a(Parcel parcel) {
                return new DistanceQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static DistanceQuery[] m4091a(int i) {
                return new DistanceQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private int f3591a;

        /* JADX INFO: renamed from: b */
        private List<LatLonPoint> f3592b;

        /* JADX INFO: renamed from: c */
        private LatLonPoint f3593c;

        /* JADX INFO: renamed from: d */
        private String f3594d;

        /* JADX INFO: renamed from: e */
        private int f3595e;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public LatLonPoint getDestination() {
            return this.f3593c;
        }

        public String getExtensions() {
            return this.f3594d;
        }

        public int getMode() {
            return this.f3595e;
        }

        public List<LatLonPoint> getOrigins() {
            return this.f3592b;
        }

        public int getType() {
            return this.f3591a;
        }

        public void setDestination(LatLonPoint latLonPoint) {
            this.f3593c = latLonPoint;
        }

        public void setExtensions(String str) {
            this.f3594d = str;
        }

        public void setMode(int i) {
            this.f3595e = i;
        }

        public void setOrigins(List<LatLonPoint> list) {
            if (list != null) {
                this.f3592b = list;
            }
        }

        public void setType(int i) {
            this.f3591a = i;
        }

        public DistanceQuery() {
            this.f3591a = 1;
            this.f3592b = new ArrayList();
            this.f3594d = "base";
            this.f3595e = 4;
        }

        protected DistanceQuery(Parcel parcel) {
            this.f3591a = 1;
            this.f3592b = new ArrayList();
            this.f3594d = "base";
            this.f3595e = 4;
            this.f3591a = parcel.readInt();
            this.f3592b = parcel.createTypedArrayList(LatLonPoint.CREATOR);
            this.f3593c = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
            this.f3594d = parcel.readString();
            this.f3595e = parcel.readInt();
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public DistanceQuery m7801clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "DistanceSearch", "DistanceQueryclone");
            }
            DistanceQuery distanceQuery = new DistanceQuery();
            distanceQuery.setType(this.f3591a);
            distanceQuery.setOrigins(this.f3592b);
            distanceQuery.setDestination(this.f3593c);
            distanceQuery.setExtensions(this.f3594d);
            distanceQuery.setMode(this.f3595e);
            return distanceQuery;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeInt(this.f3591a);
            parcel.writeTypedList(this.f3592b);
            parcel.writeParcelable(this.f3593c, i);
            parcel.writeString(this.f3594d);
            parcel.writeInt(this.f3595e);
        }

        public void addOrigins(LatLonPoint... latLonPointArr) {
            for (LatLonPoint latLonPoint : latLonPointArr) {
                if (latLonPoint != null) {
                    this.f3592b.add(latLonPoint);
                }
            }
        }
    }
}
