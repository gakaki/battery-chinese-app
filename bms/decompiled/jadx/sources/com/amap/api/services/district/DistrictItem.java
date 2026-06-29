package com.amap.api.services.district;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import com.taobao.weex.p023el.parse.Operators;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class DistrictItem implements Parcelable {
    public static final Parcelable.Creator<DistrictItem> CREATOR = new Parcelable.Creator<DistrictItem>() { // from class: com.amap.api.services.district.DistrictItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistrictItem createFromParcel(Parcel parcel) {
            return m4037a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistrictItem[] newArray(int i) {
            return m4038a(i);
        }

        /* JADX INFO: renamed from: a */
        private static DistrictItem m4037a(Parcel parcel) {
            return new DistrictItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DistrictItem[] m4038a(int i) {
            return new DistrictItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3315a;

    /* JADX INFO: renamed from: b */
    private String f3316b;

    /* JADX INFO: renamed from: c */
    private String f3317c;

    /* JADX INFO: renamed from: d */
    private LatLonPoint f3318d;

    /* JADX INFO: renamed from: e */
    private String f3319e;

    /* JADX INFO: renamed from: f */
    private List<DistrictItem> f3320f;

    /* JADX INFO: renamed from: g */
    private String[] f3321g;

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String[] districtBoundary() {
        return this.f3321g;
    }

    public final String getAdcode() {
        return this.f3316b;
    }

    public final LatLonPoint getCenter() {
        return this.f3318d;
    }

    public final String getCitycode() {
        return this.f3315a;
    }

    public final String getLevel() {
        return this.f3319e;
    }

    public final String getName() {
        return this.f3317c;
    }

    public final List<DistrictItem> getSubDistrict() {
        return this.f3320f;
    }

    public final void setAdcode(String str) {
        this.f3316b = str;
    }

    public final void setCenter(LatLonPoint latLonPoint) {
        this.f3318d = latLonPoint;
    }

    public final void setCitycode(String str) {
        this.f3315a = str;
    }

    public final void setDistrictBoundary(String[] strArr) {
        this.f3321g = strArr;
    }

    public final void setLevel(String str) {
        this.f3319e = str;
    }

    public final void setName(String str) {
        this.f3317c = str;
    }

    public final void setSubDistrict(ArrayList<DistrictItem> arrayList) {
        this.f3320f = arrayList;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3315a);
        parcel.writeString(this.f3316b);
        parcel.writeString(this.f3317c);
        parcel.writeParcelable(this.f3318d, i);
        parcel.writeString(this.f3319e);
        parcel.writeTypedList(this.f3320f);
        parcel.writeInt(this.f3321g.length);
        parcel.writeStringArray(this.f3321g);
    }

    public DistrictItem() {
        this.f3320f = new ArrayList();
        this.f3321g = new String[0];
    }

    public DistrictItem(String str, String str2, String str3, LatLonPoint latLonPoint, String str4) {
        this.f3320f = new ArrayList();
        this.f3321g = new String[0];
        this.f3317c = str;
        this.f3315a = str2;
        this.f3316b = str3;
        this.f3318d = latLonPoint;
        this.f3319e = str4;
    }

    public DistrictItem(Parcel parcel) {
        this.f3320f = new ArrayList();
        this.f3321g = new String[0];
        this.f3315a = parcel.readString();
        this.f3316b = parcel.readString();
        this.f3317c = parcel.readString();
        this.f3318d = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3319e = parcel.readString();
        this.f3320f = parcel.createTypedArrayList(CREATOR);
        String[] strArr = new String[parcel.readInt()];
        this.f3321g = strArr;
        parcel.readStringArray(strArr);
    }

    public final int hashCode() {
        String str = this.f3316b;
        int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
        LatLonPoint latLonPoint = this.f3318d;
        int iHashCode2 = (iHashCode + (latLonPoint == null ? 0 : latLonPoint.hashCode())) * 31;
        String str2 = this.f3315a;
        int iHashCode3 = (((iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31) + Arrays.hashCode(this.f3321g)) * 31;
        List<DistrictItem> list = this.f3320f;
        int iHashCode4 = (iHashCode3 + (list == null ? 0 : list.hashCode())) * 31;
        String str3 = this.f3319e;
        int iHashCode5 = (iHashCode4 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.f3317c;
        return iHashCode5 + (str4 != null ? str4.hashCode() : 0);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        DistrictItem districtItem = (DistrictItem) obj;
        String str = this.f3316b;
        if (str == null) {
            if (districtItem.f3316b != null) {
                return false;
            }
        } else if (!str.equals(districtItem.f3316b)) {
            return false;
        }
        LatLonPoint latLonPoint = this.f3318d;
        if (latLonPoint == null) {
            if (districtItem.f3318d != null) {
                return false;
            }
        } else if (!latLonPoint.equals(districtItem.f3318d)) {
            return false;
        }
        String str2 = this.f3315a;
        if (str2 == null) {
            if (districtItem.f3315a != null) {
                return false;
            }
        } else if (!str2.equals(districtItem.f3315a)) {
            return false;
        }
        if (!Arrays.equals(this.f3321g, districtItem.f3321g)) {
            return false;
        }
        List<DistrictItem> list = this.f3320f;
        if (list == null) {
            if (districtItem.f3320f != null) {
                return false;
            }
        } else if (!list.equals(districtItem.f3320f)) {
            return false;
        }
        String str3 = this.f3319e;
        if (str3 == null) {
            if (districtItem.f3319e != null) {
                return false;
            }
        } else if (!str3.equals(districtItem.f3319e)) {
            return false;
        }
        String str4 = this.f3317c;
        if (str4 == null) {
            if (districtItem.f3317c != null) {
                return false;
            }
        } else if (!str4.equals(districtItem.f3317c)) {
            return false;
        }
        return true;
    }

    public final String toString() {
        return "DistrictItem [mCitycode=" + this.f3315a + ", mAdcode=" + this.f3316b + ", mName=" + this.f3317c + ", mCenter=" + this.f3318d + ", mLevel=" + this.f3319e + ", mDistricts=" + this.f3320f + Operators.ARRAY_END_STR;
    }
}
