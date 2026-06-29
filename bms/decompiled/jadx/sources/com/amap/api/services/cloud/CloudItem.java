package com.amap.api.services.cloud;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CloudItem implements Parcelable {
    public static final Parcelable.Creator<CloudItem> CREATOR = new Parcelable.Creator<CloudItem>() { // from class: com.amap.api.services.cloud.CloudItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ CloudItem createFromParcel(Parcel parcel) {
            return m4014a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ CloudItem[] newArray(int i) {
            return m4015a(i);
        }

        /* JADX INFO: renamed from: a */
        private static CloudItem m4014a(Parcel parcel) {
            return new CloudItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static CloudItem[] m4015a(int i) {
            return new CloudItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3223a;

    /* JADX INFO: renamed from: b */
    private int f3224b;

    /* JADX INFO: renamed from: c */
    private String f3225c;

    /* JADX INFO: renamed from: d */
    private String f3226d;

    /* JADX INFO: renamed from: e */
    private HashMap<String, String> f3227e;

    /* JADX INFO: renamed from: f */
    private List<CloudImage> f3228f;
    protected final LatLonPoint mPoint;
    protected final String mSnippet;
    protected final String mTitle;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<CloudImage> getCloudImage() {
        return this.f3228f;
    }

    public String getCreatetime() {
        return this.f3225c;
    }

    public HashMap<String, String> getCustomfield() {
        return this.f3227e;
    }

    public int getDistance() {
        return this.f3224b;
    }

    public String getID() {
        return this.f3223a;
    }

    public LatLonPoint getLatLonPoint() {
        return this.mPoint;
    }

    public String getSnippet() {
        return this.mSnippet;
    }

    public String getTitle() {
        return this.mTitle;
    }

    public String getUpdatetime() {
        return this.f3226d;
    }

    public void setCreatetime(String str) {
        this.f3225c = str;
    }

    public void setCustomfield(HashMap<String, String> map) {
        this.f3227e = map;
    }

    public void setDistance(int i) {
        this.f3224b = i;
    }

    public void setUpdatetime(String str) {
        this.f3226d = str;
    }

    public void setmCloudImage(List<CloudImage> list) {
        this.f3228f = list;
    }

    public String toString() {
        return this.mTitle;
    }

    public CloudItem(String str, LatLonPoint latLonPoint, String str2, String str3) {
        this.f3224b = -1;
        this.f3223a = str;
        this.mPoint = latLonPoint;
        this.mTitle = str2;
        this.mSnippet = str3;
    }

    protected CloudItem(Parcel parcel) {
        this.f3224b = -1;
        this.f3223a = parcel.readString();
        this.f3224b = parcel.readInt();
        this.mPoint = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.mTitle = parcel.readString();
        this.mSnippet = parcel.readString();
        this.f3225c = parcel.readString();
        this.f3226d = parcel.readString();
        HashMap<String, String> map = new HashMap<>();
        this.f3227e = map;
        parcel.readMap(map, HashMap.class.getClassLoader());
        List arrayList = new ArrayList();
        this.f3228f = arrayList;
        parcel.readList(arrayList, getClass().getClassLoader());
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3223a);
        parcel.writeInt(this.f3224b);
        parcel.writeValue(this.mPoint);
        parcel.writeString(this.mTitle);
        parcel.writeString(this.mSnippet);
        parcel.writeString(this.f3225c);
        parcel.writeString(this.f3226d);
        parcel.writeMap(this.f3227e);
        parcel.writeList(this.f3228f);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || !(obj instanceof CloudItem)) {
            return false;
        }
        CloudItem cloudItem = (CloudItem) obj;
        String str = this.f3223a;
        if (str == null) {
            if (cloudItem.f3223a != null) {
                return false;
            }
        } else if (!str.equals(cloudItem.f3223a)) {
            return false;
        }
        return true;
    }

    public int hashCode() {
        String str = this.f3223a;
        return (str == null ? 0 : str.hashCode()) + 31;
    }
}
