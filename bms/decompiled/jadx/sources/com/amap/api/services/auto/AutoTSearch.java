package com.amap.api.services.auto;

import android.content.Context;
import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.col.p1093sl.C0690hi;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.interfaces.IAutoTSearch;

/* JADX INFO: loaded from: classes.dex */
public class AutoTSearch {

    /* JADX INFO: renamed from: a */
    private IAutoTSearch f3152a;

    public interface OnChargeStationListener {
        void onChargeStationSearched(AutoTChargeStationResult autoTChargeStationResult, int i);
    }

    public AutoTSearch(Context context) throws AMapException {
        if (this.f3152a == null) {
            try {
                this.f3152a = new C0690hi(context);
            } catch (Exception e) {
                e.printStackTrace();
                if (e instanceof AMapException) {
                    throw ((AMapException) e);
                }
            }
        }
    }

    public void setQuery(Query query) {
        IAutoTSearch iAutoTSearch = this.f3152a;
        if (iAutoTSearch == null) {
            return;
        }
        iAutoTSearch.setQuery(query);
    }

    public AutoTChargeStationResult searchChargeStation() throws AMapException {
        IAutoTSearch iAutoTSearch = this.f3152a;
        if (iAutoTSearch == null) {
            return null;
        }
        return iAutoTSearch.searchChargeStation();
    }

    public void searchChargeStationAsync() throws AMapException {
        IAutoTSearch iAutoTSearch = this.f3152a;
        if (iAutoTSearch == null) {
            return;
        }
        iAutoTSearch.searchChargeStationAsync();
    }

    public void setChargeStationListener(OnChargeStationListener onChargeStationListener) {
        IAutoTSearch iAutoTSearch = this.f3152a;
        if (iAutoTSearch == null || onChargeStationListener == null) {
            return;
        }
        iAutoTSearch.setChargeStationListener(onChargeStationListener);
    }

    public static class FilterBox implements Parcelable, Cloneable {
        public static final Parcelable.Creator<FilterBox> CREATOR = new Parcelable.Creator<FilterBox>() { // from class: com.amap.api.services.auto.AutoTSearch.FilterBox.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ FilterBox createFromParcel(Parcel parcel) {
                return m3960a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ FilterBox[] newArray(int i) {
                return m3961a(i);
            }

            /* JADX INFO: renamed from: a */
            private static FilterBox m3960a(Parcel parcel) {
                return new FilterBox(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static FilterBox[] m3961a(int i) {
                return new FilterBox[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private String f3153a;

        /* JADX INFO: renamed from: b */
        private String f3154b;

        /* JADX INFO: renamed from: c */
        private String f3155c;

        /* JADX INFO: renamed from: d */
        private String f3156d;

        /* JADX INFO: renamed from: e */
        private String f3157e;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getCheckedLevel() {
            return this.f3154b;
        }

        public String getClassifyV2Data() {
            return this.f3155c;
        }

        public String getClassifyV2Level2Data() {
            return this.f3156d;
        }

        public String getClassifyV2Level3Data() {
            return this.f3157e;
        }

        public String getRetainState() {
            return this.f3153a;
        }

        public void setCheckedLevel(String str) {
            this.f3154b = str;
        }

        public void setClassifyV2Data(String str) {
            this.f3155c = str;
        }

        public void setClassifyV2Level2Data(String str) {
            this.f3156d = str;
        }

        public void setClassifyV2Level3Data(String str) {
            this.f3157e = str;
        }

        public void setRetainState(String str) {
            this.f3153a = str;
        }

        public FilterBox() {
        }

        protected FilterBox(Parcel parcel) {
            this.f3153a = parcel.readString();
            this.f3154b = parcel.readString();
            this.f3155c = parcel.readString();
            this.f3156d = parcel.readString();
            this.f3157e = parcel.readString();
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeString(this.f3153a);
            parcel.writeString(this.f3154b);
            parcel.writeString(this.f3155c);
            parcel.writeString(this.f3156d);
            parcel.writeString(this.f3157e);
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public FilterBox m7790clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                e.printStackTrace();
            }
            FilterBox filterBox = new FilterBox();
            filterBox.setRetainState(this.f3153a);
            filterBox.setCheckedLevel(this.f3154b);
            filterBox.setClassifyV2Data(this.f3155c);
            filterBox.setClassifyV2Level2Data(this.f3156d);
            filterBox.setClassifyV2Level3Data(this.f3157e);
            return filterBox;
        }
    }

    public static class Query implements Parcelable, Cloneable {
        public static final Parcelable.Creator<Query> CREATOR = new Parcelable.Creator<Query>() { // from class: com.amap.api.services.auto.AutoTSearch.Query.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ Query createFromParcel(Parcel parcel) {
                return m3962a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ Query[] newArray(int i) {
                return m3963a(i);
            }

            /* JADX INFO: renamed from: a */
            private static Query m3962a(Parcel parcel) {
                return new Query(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static Query[] m3963a(int i) {
                return new Query[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private String f3158a;

        /* JADX INFO: renamed from: b */
        private String f3159b;

        /* JADX INFO: renamed from: c */
        private String f3160c;

        /* JADX INFO: renamed from: d */
        private String f3161d;

        /* JADX INFO: renamed from: e */
        private String f3162e;

        /* JADX INFO: renamed from: f */
        private int f3163f;

        /* JADX INFO: renamed from: g */
        private int f3164g;

        /* JADX INFO: renamed from: h */
        private boolean f3165h;

        /* JADX INFO: renamed from: i */
        private String f3166i;

        /* JADX INFO: renamed from: j */
        private int f3167j;

        /* JADX INFO: renamed from: k */
        private LatLonPoint f3168k;

        /* JADX INFO: renamed from: l */
        private String f3169l;

        /* JADX INFO: renamed from: m */
        private String f3170m;

        /* JADX INFO: renamed from: n */
        private FilterBox f3171n;

        /* JADX INFO: renamed from: o */
        private String f3172o;

        /* JADX INFO: renamed from: p */
        private String f3173p;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getAccessKey() {
            return this.f3172o;
        }

        public String getAdCode() {
            return this.f3158a;
        }

        public String getCity() {
            return this.f3159b;
        }

        public String getDataType() {
            return this.f3160c;
        }

        public FilterBox getFilterBox() {
            return this.f3171n;
        }

        public String getGeoObj() {
            return this.f3161d;
        }

        public String getKeywords() {
            return this.f3162e;
        }

        public LatLonPoint getLatLonPoint() {
            return this.f3168k;
        }

        public int getPageNum() {
            return this.f3163f;
        }

        public int getPageSize() {
            return this.f3164g;
        }

        public String getQueryType() {
            return this.f3166i;
        }

        public int getRange() {
            return this.f3167j;
        }

        public String getSecretKey() {
            return this.f3173p;
        }

        public String getUserCity() {
            return this.f3170m;
        }

        public String getUserLoc() {
            return this.f3169l;
        }

        public boolean isQii() {
            return this.f3165h;
        }

        public void setAccessKey(String str) {
            this.f3172o = str;
        }

        public void setAdCode(String str) {
            this.f3158a = str;
        }

        public void setCity(String str) {
            this.f3159b = str;
        }

        public void setDataType(String str) {
            this.f3160c = str;
        }

        public void setFilterBox(FilterBox filterBox) {
            this.f3171n = filterBox;
        }

        public void setGeoObj(String str) {
            this.f3161d = str;
        }

        public void setKeywords(String str) {
            this.f3162e = str;
        }

        public void setLatLonPoint(LatLonPoint latLonPoint) {
            this.f3168k = latLonPoint;
        }

        public void setPageNum(int i) {
            this.f3163f = i;
        }

        public void setPageSize(int i) {
            this.f3164g = i;
        }

        public void setQii(boolean z) {
            this.f3165h = z;
        }

        public void setQueryType(String str) {
            this.f3166i = str;
        }

        public void setRange(int i) {
            this.f3167j = i;
        }

        public void setSecretKey(String str) {
            this.f3173p = str;
        }

        public void setUserCity(String str) {
            this.f3170m = str;
        }

        public void setUserLoc(String str) {
            this.f3169l = str;
        }

        public Query() {
            this.f3165h = false;
        }

        protected Query(Parcel parcel) {
            this.f3165h = false;
            this.f3158a = parcel.readString();
            this.f3159b = parcel.readString();
            this.f3160c = parcel.readString();
            this.f3161d = parcel.readString();
            this.f3162e = parcel.readString();
            this.f3163f = parcel.readInt();
            this.f3164g = parcel.readInt();
            this.f3165h = parcel.readByte() != 0;
            this.f3166i = parcel.readString();
            this.f3167j = parcel.readInt();
            this.f3168k = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
            this.f3169l = parcel.readString();
            this.f3170m = parcel.readString();
            this.f3171n = (FilterBox) parcel.readParcelable(FilterBox.class.getClassLoader());
            this.f3172o = parcel.readString();
            this.f3173p = parcel.readString();
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public Query m7791clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                e.printStackTrace();
            }
            Query query = new Query();
            query.setAdCode(this.f3158a);
            query.setCity(this.f3159b);
            query.setDataType(this.f3160c);
            query.setGeoObj(this.f3161d);
            query.setKeywords(this.f3162e);
            query.setPageNum(this.f3163f);
            query.setPageSize(this.f3164g);
            query.setQii(this.f3165h);
            query.setQueryType(this.f3166i);
            query.setRange(this.f3167j);
            query.setLatLonPoint(this.f3168k);
            query.setUserLoc(this.f3169l);
            query.setUserCity(this.f3170m);
            query.setAccessKey(this.f3172o);
            query.setSecretKey(this.f3173p);
            query.setFilterBox(this.f3171n);
            return query;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeString(this.f3158a);
            parcel.writeString(this.f3159b);
            parcel.writeString(this.f3160c);
            parcel.writeString(this.f3161d);
            parcel.writeString(this.f3162e);
            parcel.writeInt(this.f3163f);
            parcel.writeInt(this.f3164g);
            parcel.writeByte(this.f3165h ? (byte) 1 : (byte) 0);
            parcel.writeString(this.f3166i);
            parcel.writeInt(this.f3167j);
            parcel.writeParcelable(this.f3168k, i);
            parcel.writeString(this.f3169l);
            parcel.writeString(this.f3170m);
            parcel.writeParcelable(this.f3171n, i);
            parcel.writeString(this.f3172o);
            parcel.writeString(this.f3173p);
        }
    }
}
