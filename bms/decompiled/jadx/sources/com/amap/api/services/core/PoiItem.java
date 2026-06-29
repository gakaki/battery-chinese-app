package com.amap.api.services.core;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.poisearch.IndoorData;
import com.amap.api.services.poisearch.Photo;
import com.amap.api.services.poisearch.PoiItemExtension;
import com.amap.api.services.poisearch.SubPoiItem;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PoiItem implements Parcelable {
    public static final Parcelable.Creator<PoiItem> CREATOR = new Parcelable.Creator<PoiItem>() { // from class: com.amap.api.services.core.PoiItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ PoiItem createFromParcel(Parcel parcel) {
            return m4033a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ PoiItem[] newArray(int i) {
            return m4034a(i);
        }

        /* JADX INFO: renamed from: a */
        private static PoiItem m4033a(Parcel parcel) {
            return new PoiItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static PoiItem[] m4034a(int i) {
            return new PoiItem[i];
        }
    };

    /* JADX INFO: renamed from: A */
    private String f3261A;

    /* JADX INFO: renamed from: B */
    private String f3262B;

    /* JADX INFO: renamed from: a */
    private String f3263a;

    /* JADX INFO: renamed from: b */
    private String f3264b;

    /* JADX INFO: renamed from: c */
    private String f3265c;

    /* JADX INFO: renamed from: d */
    private String f3266d;

    /* JADX INFO: renamed from: e */
    private String f3267e;

    /* JADX INFO: renamed from: f */
    private int f3268f;

    /* JADX INFO: renamed from: g */
    private final LatLonPoint f3269g;

    /* JADX INFO: renamed from: h */
    private final String f3270h;

    /* JADX INFO: renamed from: i */
    private final String f3271i;

    /* JADX INFO: renamed from: j */
    private LatLonPoint f3272j;

    /* JADX INFO: renamed from: k */
    private LatLonPoint f3273k;

    /* JADX INFO: renamed from: l */
    private String f3274l;

    /* JADX INFO: renamed from: m */
    private String f3275m;

    /* JADX INFO: renamed from: n */
    private String f3276n;

    /* JADX INFO: renamed from: o */
    private String f3277o;

    /* JADX INFO: renamed from: p */
    private String f3278p;

    /* JADX INFO: renamed from: q */
    private String f3279q;

    /* JADX INFO: renamed from: r */
    private String f3280r;

    /* JADX INFO: renamed from: s */
    private boolean f3281s;

    /* JADX INFO: renamed from: t */
    private IndoorData f3282t;

    /* JADX INFO: renamed from: u */
    private String f3283u;

    /* JADX INFO: renamed from: v */
    private String f3284v;

    /* JADX INFO: renamed from: w */
    private String f3285w;

    /* JADX INFO: renamed from: x */
    private List<SubPoiItem> f3286x;

    /* JADX INFO: renamed from: y */
    private List<Photo> f3287y;

    /* JADX INFO: renamed from: z */
    private PoiItemExtension f3288z;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdCode() {
        return this.f3265c;
    }

    public String getAdName() {
        return this.f3280r;
    }

    public String getBusinessArea() {
        return this.f3284v;
    }

    public String getCityCode() {
        return this.f3266d;
    }

    public String getCityName() {
        return this.f3279q;
    }

    public String getDirection() {
        return this.f3277o;
    }

    public int getDistance() {
        return this.f3268f;
    }

    public String getEmail() {
        return this.f3276n;
    }

    public LatLonPoint getEnter() {
        return this.f3272j;
    }

    public LatLonPoint getExit() {
        return this.f3273k;
    }

    public IndoorData getIndoorData() {
        return this.f3282t;
    }

    public LatLonPoint getLatLonPoint() {
        return this.f3269g;
    }

    public String getParkingType() {
        return this.f3285w;
    }

    public List<Photo> getPhotos() {
        return this.f3287y;
    }

    public PoiItemExtension getPoiExtension() {
        return this.f3288z;
    }

    public String getPoiId() {
        return this.f3263a;
    }

    public String getPostcode() {
        return this.f3275m;
    }

    public String getProvinceCode() {
        return this.f3283u;
    }

    public String getProvinceName() {
        return this.f3278p;
    }

    public String getShopID() {
        return this.f3262B;
    }

    public String getSnippet() {
        return this.f3271i;
    }

    public List<SubPoiItem> getSubPois() {
        return this.f3286x;
    }

    public String getTel() {
        return this.f3264b;
    }

    public String getTitle() {
        return this.f3270h;
    }

    public String getTypeCode() {
        return this.f3261A;
    }

    public String getTypeDes() {
        return this.f3267e;
    }

    public String getWebsite() {
        return this.f3274l;
    }

    public boolean isIndoorMap() {
        return this.f3281s;
    }

    public void setAdCode(String str) {
        this.f3265c = str;
    }

    public void setAdName(String str) {
        this.f3280r = str;
    }

    public void setBusinessArea(String str) {
        this.f3284v = str;
    }

    public void setCityCode(String str) {
        this.f3266d = str;
    }

    public void setCityName(String str) {
        this.f3279q = str;
    }

    public void setDirection(String str) {
        this.f3277o = str;
    }

    public void setDistance(int i) {
        this.f3268f = i;
    }

    public void setEmail(String str) {
        this.f3276n = str;
    }

    public void setEnter(LatLonPoint latLonPoint) {
        this.f3272j = latLonPoint;
    }

    public void setExit(LatLonPoint latLonPoint) {
        this.f3273k = latLonPoint;
    }

    public void setIndoorDate(IndoorData indoorData) {
        this.f3282t = indoorData;
    }

    public void setIndoorMap(boolean z) {
        this.f3281s = z;
    }

    public void setParkingType(String str) {
        this.f3285w = str;
    }

    public void setPhotos(List<Photo> list) {
        this.f3287y = list;
    }

    public void setPoiExtension(PoiItemExtension poiItemExtension) {
        this.f3288z = poiItemExtension;
    }

    public void setPostcode(String str) {
        this.f3275m = str;
    }

    public void setProvinceCode(String str) {
        this.f3283u = str;
    }

    public void setProvinceName(String str) {
        this.f3278p = str;
    }

    public void setShopID(String str) {
        this.f3262B = str;
    }

    public void setSubPois(List<SubPoiItem> list) {
        this.f3286x = list;
    }

    public void setTel(String str) {
        this.f3264b = str;
    }

    public void setTypeCode(String str) {
        this.f3261A = str;
    }

    public void setTypeDes(String str) {
        this.f3267e = str;
    }

    public void setWebsite(String str) {
        this.f3274l = str;
    }

    public String toString() {
        return this.f3270h;
    }

    public PoiItem(String str, LatLonPoint latLonPoint, String str2, String str3) {
        this.f3267e = "";
        this.f3268f = -1;
        this.f3286x = new ArrayList();
        this.f3287y = new ArrayList();
        this.f3263a = str;
        this.f3269g = latLonPoint;
        this.f3270h = str2;
        this.f3271i = str3;
    }

    protected PoiItem(Parcel parcel) {
        this.f3267e = "";
        this.f3268f = -1;
        this.f3286x = new ArrayList();
        this.f3287y = new ArrayList();
        this.f3263a = parcel.readString();
        this.f3265c = parcel.readString();
        this.f3264b = parcel.readString();
        this.f3267e = parcel.readString();
        this.f3268f = parcel.readInt();
        this.f3269g = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3270h = parcel.readString();
        this.f3271i = parcel.readString();
        this.f3266d = parcel.readString();
        this.f3272j = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3273k = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3274l = parcel.readString();
        this.f3275m = parcel.readString();
        this.f3276n = parcel.readString();
        boolean[] zArr = new boolean[1];
        parcel.readBooleanArray(zArr);
        this.f3281s = zArr[0];
        this.f3277o = parcel.readString();
        this.f3278p = parcel.readString();
        this.f3279q = parcel.readString();
        this.f3280r = parcel.readString();
        this.f3283u = parcel.readString();
        this.f3284v = parcel.readString();
        this.f3285w = parcel.readString();
        this.f3286x = parcel.readArrayList(SubPoiItem.class.getClassLoader());
        this.f3282t = (IndoorData) parcel.readValue(IndoorData.class.getClassLoader());
        this.f3287y = parcel.createTypedArrayList(Photo.CREATOR);
        this.f3288z = (PoiItemExtension) parcel.readParcelable(PoiItemExtension.class.getClassLoader());
        this.f3261A = parcel.readString();
        this.f3262B = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3263a);
        parcel.writeString(this.f3265c);
        parcel.writeString(this.f3264b);
        parcel.writeString(this.f3267e);
        parcel.writeInt(this.f3268f);
        parcel.writeValue(this.f3269g);
        parcel.writeString(this.f3270h);
        parcel.writeString(this.f3271i);
        parcel.writeString(this.f3266d);
        parcel.writeValue(this.f3272j);
        parcel.writeValue(this.f3273k);
        parcel.writeString(this.f3274l);
        parcel.writeString(this.f3275m);
        parcel.writeString(this.f3276n);
        parcel.writeBooleanArray(new boolean[]{this.f3281s});
        parcel.writeString(this.f3277o);
        parcel.writeString(this.f3278p);
        parcel.writeString(this.f3279q);
        parcel.writeString(this.f3280r);
        parcel.writeString(this.f3283u);
        parcel.writeString(this.f3284v);
        parcel.writeString(this.f3285w);
        parcel.writeList(this.f3286x);
        parcel.writeValue(this.f3282t);
        parcel.writeTypedList(this.f3287y);
        parcel.writeParcelable(this.f3288z, i);
        parcel.writeString(this.f3261A);
        parcel.writeString(this.f3262B);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        PoiItem poiItem = (PoiItem) obj;
        String str = this.f3263a;
        if (str == null) {
            if (poiItem.f3263a != null) {
                return false;
            }
        } else if (!str.equals(poiItem.f3263a)) {
            return false;
        }
        return true;
    }

    public int hashCode() {
        String str = this.f3263a;
        return (str == null ? 0 : str.hashCode()) + 31;
    }
}
