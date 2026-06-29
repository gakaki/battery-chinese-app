package com.amap.api.services.district;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.col.p1093sl.C0644fq;

/* JADX INFO: loaded from: classes.dex */
public class DistrictSearchQuery implements Parcelable, Cloneable {
    public static final Parcelable.Creator<DistrictSearchQuery> CREATOR = new Parcelable.Creator<DistrictSearchQuery>() { // from class: com.amap.api.services.district.DistrictSearchQuery.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistrictSearchQuery createFromParcel(Parcel parcel) {
            return m4041a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistrictSearchQuery[] newArray(int i) {
            return m4042a(i);
        }

        /* JADX INFO: renamed from: a */
        private static DistrictSearchQuery m4041a(Parcel parcel) {
            DistrictSearchQuery districtSearchQuery = new DistrictSearchQuery();
            districtSearchQuery.setKeywords(parcel.readString());
            districtSearchQuery.setKeywordsLevel(parcel.readString());
            districtSearchQuery.setPageNum(parcel.readInt());
            districtSearchQuery.setPageSize(parcel.readInt());
            districtSearchQuery.setShowChild(parcel.readByte() == 1);
            districtSearchQuery.setShowBoundary(parcel.readByte() == 1);
            districtSearchQuery.setShowBusinessArea(parcel.readByte() == 1);
            districtSearchQuery.setSubDistrict(parcel.readInt());
            return districtSearchQuery;
        }

        /* JADX INFO: renamed from: a */
        private static DistrictSearchQuery[] m4042a(int i) {
            return new DistrictSearchQuery[i];
        }
    };
    public static final String KEYWORDS_BUSINESS = "biz_area";
    public static final String KEYWORDS_CITY = "city";
    public static final String KEYWORDS_COUNTRY = "country";
    public static final String KEYWORDS_DISTRICT = "district";
    public static final String KEYWORDS_PROVINCE = "province";

    /* JADX INFO: renamed from: a */
    private int f3328a;

    /* JADX INFO: renamed from: b */
    private int f3329b;

    /* JADX INFO: renamed from: c */
    private String f3330c;

    /* JADX INFO: renamed from: d */
    private String f3331d;

    /* JADX INFO: renamed from: e */
    private boolean f3332e;

    /* JADX INFO: renamed from: f */
    private boolean f3333f;

    /* JADX INFO: renamed from: g */
    private boolean f3334g;

    /* JADX INFO: renamed from: h */
    private int f3335h;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getKeywords() {
        return this.f3330c;
    }

    public String getKeywordsLevel() {
        return this.f3331d;
    }

    public int getPageNum() {
        int i = this.f3328a;
        if (i <= 0) {
            return 1;
        }
        return i;
    }

    public int getPageSize() {
        return this.f3329b;
    }

    public int getSubDistrict() {
        return this.f3335h;
    }

    public boolean isShowBoundary() {
        return this.f3334g;
    }

    public boolean isShowBusinessArea() {
        return this.f3333f;
    }

    public boolean isShowChild() {
        return this.f3332e;
    }

    public void setKeywords(String str) {
        this.f3330c = str;
    }

    public void setKeywordsLevel(String str) {
        this.f3331d = str;
    }

    public void setPageNum(int i) {
        this.f3328a = i;
    }

    public void setPageSize(int i) {
        this.f3329b = i;
    }

    public void setShowBoundary(boolean z) {
        this.f3334g = z;
    }

    public void setShowBusinessArea(boolean z) {
        this.f3333f = z;
    }

    public void setShowChild(boolean z) {
        this.f3332e = z;
    }

    public void setSubDistrict(int i) {
        this.f3335h = i;
    }

    public DistrictSearchQuery() {
        this.f3328a = 1;
        this.f3329b = 20;
        this.f3332e = true;
        this.f3333f = false;
        this.f3334g = false;
        this.f3335h = 1;
    }

    public DistrictSearchQuery(String str, String str2, int i) {
        this.f3329b = 20;
        this.f3332e = true;
        this.f3333f = false;
        this.f3334g = false;
        this.f3335h = 1;
        this.f3330c = str;
        this.f3331d = str2;
        this.f3328a = i;
    }

    public DistrictSearchQuery(String str, String str2, int i, boolean z, int i2) {
        this(str, str2, i);
        this.f3332e = z;
        this.f3329b = i2;
    }

    public boolean checkLevels() {
        String str = this.f3331d;
        if (str == null) {
            return false;
        }
        return str.trim().equals(KEYWORDS_COUNTRY) || this.f3331d.trim().equals(KEYWORDS_PROVINCE) || this.f3331d.trim().equals(KEYWORDS_CITY) || this.f3331d.trim().equals(KEYWORDS_DISTRICT) || this.f3331d.trim().equals(KEYWORDS_BUSINESS);
    }

    public boolean checkKeyWords() {
        String str = this.f3330c;
        return (str == null || str.trim().equalsIgnoreCase("")) ? false : true;
    }

    public int hashCode() {
        int i = ((this.f3334g ? 1231 : 1237) + 31) * 31;
        String str = this.f3330c;
        int iHashCode = (i + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.f3331d;
        return ((((((((iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31) + this.f3328a) * 31) + this.f3329b) * 31) + (this.f3332e ? 1231 : 1237)) * 31) + this.f3335h;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        DistrictSearchQuery districtSearchQuery = (DistrictSearchQuery) obj;
        if (this.f3334g != districtSearchQuery.f3334g) {
            return false;
        }
        String str = this.f3330c;
        if (str == null) {
            if (districtSearchQuery.f3330c != null) {
                return false;
            }
        } else if (!str.equals(districtSearchQuery.f3330c)) {
            return false;
        }
        return this.f3328a == districtSearchQuery.f3328a && this.f3329b == districtSearchQuery.f3329b && this.f3332e == districtSearchQuery.f3332e && this.f3335h == districtSearchQuery.f3335h;
    }

    public boolean weakEquals(DistrictSearchQuery districtSearchQuery) {
        if (this == districtSearchQuery) {
            return true;
        }
        if (districtSearchQuery == null) {
            return false;
        }
        String str = this.f3330c;
        if (str == null) {
            if (districtSearchQuery.f3330c != null) {
                return false;
            }
        } else if (!str.equals(districtSearchQuery.f3330c)) {
            return false;
        }
        return this.f3329b == districtSearchQuery.f3329b && this.f3332e == districtSearchQuery.f3332e && this.f3334g == districtSearchQuery.f3334g && this.f3335h == districtSearchQuery.f3335h;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public DistrictSearchQuery m7796clone() {
        try {
            super.clone();
        } catch (CloneNotSupportedException e) {
            C0644fq.m1911a(e, "DistrictSearchQuery", "clone");
        }
        DistrictSearchQuery districtSearchQuery = new DistrictSearchQuery();
        districtSearchQuery.setKeywords(this.f3330c);
        districtSearchQuery.setKeywordsLevel(this.f3331d);
        districtSearchQuery.setPageNum(this.f3328a);
        districtSearchQuery.setPageSize(this.f3329b);
        districtSearchQuery.setShowChild(this.f3332e);
        districtSearchQuery.setSubDistrict(this.f3335h);
        districtSearchQuery.setShowBoundary(this.f3334g);
        districtSearchQuery.setShowBusinessArea(this.f3333f);
        return districtSearchQuery;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3330c);
        parcel.writeString(this.f3331d);
        parcel.writeInt(this.f3328a);
        parcel.writeInt(this.f3329b);
        parcel.writeByte(this.f3332e ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f3334g ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f3333f ? (byte) 1 : (byte) 0);
        parcel.writeInt(this.f3335h);
    }
}
