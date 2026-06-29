package com.amap.api.services.core;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.poisearch.Business;
import com.amap.api.services.poisearch.IndoorDataV2;
import com.amap.api.services.poisearch.Photo;
import com.amap.api.services.poisearch.PoiNavi;
import com.amap.api.services.poisearch.SubPoiItemV2;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PoiItemV2 implements Parcelable {
    public static final Parcelable.Creator<PoiItem> CREATOR = new Parcelable.Creator<PoiItem>() { // from class: com.amap.api.services.core.PoiItemV2.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ PoiItem createFromParcel(Parcel parcel) {
            return m4035a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ PoiItem[] newArray(int i) {
            return m4036a(i);
        }

        /* JADX INFO: renamed from: a */
        private static PoiItem m4035a(Parcel parcel) {
            return new PoiItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static PoiItem[] m4036a(int i) {
            return new PoiItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3289a;

    /* JADX INFO: renamed from: b */
    private String f3290b;

    /* JADX INFO: renamed from: c */
    private String f3291c;

    /* JADX INFO: renamed from: d */
    private String f3292d;

    /* JADX INFO: renamed from: e */
    private final LatLonPoint f3293e;

    /* JADX INFO: renamed from: f */
    private final String f3294f;

    /* JADX INFO: renamed from: g */
    private final String f3295g;

    /* JADX INFO: renamed from: h */
    private String f3296h;

    /* JADX INFO: renamed from: i */
    private String f3297i;

    /* JADX INFO: renamed from: j */
    private String f3298j;

    /* JADX INFO: renamed from: k */
    private String f3299k;

    /* JADX INFO: renamed from: l */
    private String f3300l;

    /* JADX INFO: renamed from: m */
    private List<SubPoiItemV2> f3301m;

    /* JADX INFO: renamed from: n */
    private Business f3302n;

    /* JADX INFO: renamed from: o */
    private IndoorDataV2 f3303o;

    /* JADX INFO: renamed from: p */
    private PoiNavi f3304p;

    /* JADX INFO: renamed from: q */
    private List<Photo> f3305q;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdCode() {
        return this.f3290b;
    }

    public String getAdName() {
        return this.f3299k;
    }

    public Business getBusiness() {
        return this.f3302n;
    }

    public String getCityCode() {
        return this.f3291c;
    }

    public String getCityName() {
        return this.f3298j;
    }

    public IndoorDataV2 getIndoorData() {
        return this.f3303o;
    }

    public LatLonPoint getLatLonPoint() {
        return this.f3293e;
    }

    public List<Photo> getPhotos() {
        return this.f3305q;
    }

    public String getPoiId() {
        return this.f3289a;
    }

    public PoiNavi getPoiNavi() {
        return this.f3304p;
    }

    public String getProvinceCode() {
        return this.f3300l;
    }

    public String getProvinceName() {
        return this.f3297i;
    }

    public String getSnippet() {
        return this.f3295g;
    }

    public List<SubPoiItemV2> getSubPois() {
        return this.f3301m;
    }

    public String getTitle() {
        return this.f3294f;
    }

    public String getTypeCode() {
        return this.f3296h;
    }

    public String getTypeDes() {
        return this.f3292d;
    }

    public void setAdCode(String str) {
        this.f3290b = str;
    }

    public void setAdName(String str) {
        this.f3299k = str;
    }

    public void setBusiness(Business business) {
        this.f3302n = business;
    }

    public void setCityCode(String str) {
        this.f3291c = str;
    }

    public void setCityName(String str) {
        this.f3298j = str;
    }

    public void setIndoorData(IndoorDataV2 indoorDataV2) {
        this.f3303o = indoorDataV2;
    }

    public void setPhotos(List<Photo> list) {
        this.f3305q = list;
    }

    public void setPoiNavi(PoiNavi poiNavi) {
        this.f3304p = poiNavi;
    }

    public void setProvinceCode(String str) {
        this.f3300l = str;
    }

    public void setProvinceName(String str) {
        this.f3297i = str;
    }

    public void setSubPois(List<SubPoiItemV2> list) {
        this.f3301m = list;
    }

    public void setTypeCode(String str) {
        this.f3296h = str;
    }

    public void setTypeDes(String str) {
        this.f3292d = str;
    }

    public String toString() {
        return this.f3294f;
    }

    public PoiItemV2(String str, LatLonPoint latLonPoint, String str2, String str3) {
        this.f3292d = "";
        this.f3301m = new ArrayList();
        this.f3305q = new ArrayList();
        this.f3289a = str;
        this.f3293e = latLonPoint;
        this.f3294f = str2;
        this.f3295g = str3;
    }

    protected PoiItemV2(Parcel parcel) {
        this.f3292d = "";
        this.f3301m = new ArrayList();
        this.f3305q = new ArrayList();
        this.f3289a = parcel.readString();
        this.f3290b = parcel.readString();
        this.f3292d = parcel.readString();
        this.f3293e = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3294f = parcel.readString();
        this.f3295g = parcel.readString();
        this.f3291c = parcel.readString();
        this.f3297i = parcel.readString();
        this.f3298j = parcel.readString();
        this.f3299k = parcel.readString();
        this.f3300l = parcel.readString();
        this.f3296h = parcel.readString();
        this.f3301m = parcel.readArrayList(SubPoiItemV2.class.getClassLoader());
        this.f3302n = (Business) parcel.readValue(Business.class.getClassLoader());
        this.f3303o = (IndoorDataV2) parcel.readValue(IndoorDataV2.class.getClassLoader());
        this.f3304p = (PoiNavi) parcel.readValue(PoiNavi.class.getClassLoader());
        this.f3305q = parcel.createTypedArrayList(Photo.CREATOR);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3289a);
        parcel.writeString(this.f3290b);
        parcel.writeString(this.f3292d);
        parcel.writeValue(this.f3293e);
        parcel.writeString(this.f3294f);
        parcel.writeString(this.f3295g);
        parcel.writeString(this.f3291c);
        parcel.writeString(this.f3297i);
        parcel.writeString(this.f3298j);
        parcel.writeString(this.f3299k);
        parcel.writeString(this.f3300l);
        parcel.writeString(this.f3296h);
        parcel.writeList(this.f3301m);
        parcel.writeValue(this.f3302n);
        parcel.writeValue(this.f3303o);
        parcel.writeValue(this.f3304p);
        parcel.writeTypedList(this.f3305q);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        PoiItemV2 poiItemV2 = (PoiItemV2) obj;
        String str = this.f3289a;
        if (str == null) {
            if (poiItemV2.f3289a != null) {
                return false;
            }
        } else if (!str.equals(poiItemV2.f3289a)) {
            return false;
        }
        return true;
    }

    public int hashCode() {
        String str = this.f3289a;
        return (str == null ? 0 : str.hashCode()) + 31;
    }
}
