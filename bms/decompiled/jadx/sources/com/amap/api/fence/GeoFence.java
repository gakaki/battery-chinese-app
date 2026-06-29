package com.amap.api.fence;

import android.app.PendingIntent;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.DPoint;
import com.autonavi.aps.amapapi.utils.C1087j;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class GeoFence implements Parcelable {
    public static final int ADDGEOFENCE_SUCCESS = 0;
    public static final String BUNDLE_KEY_CUSTOMID = "customId";
    public static final String BUNDLE_KEY_FENCE = "fence";
    public static final String BUNDLE_KEY_FENCEID = "fenceid";
    public static final String BUNDLE_KEY_FENCESTATUS = "event";
    public static final String BUNDLE_KEY_LOCERRORCODE = "location_errorcode";
    public static final Parcelable.Creator<GeoFence> CREATOR = new Parcelable.Creator<GeoFence>() { // from class: com.amap.api.fence.GeoFence.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ GeoFence createFromParcel(Parcel parcel) {
            return m3761a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ GeoFence[] newArray(int i) {
            return m3762a(i);
        }

        /* JADX INFO: renamed from: a */
        private static GeoFence m3761a(Parcel parcel) {
            return new GeoFence(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static GeoFence[] m3762a(int i) {
            return new GeoFence[i];
        }
    };
    public static final int ERROR_CODE_EXISTS = 17;
    public static final int ERROR_CODE_FAILURE_AUTH = 7;
    public static final int ERROR_CODE_FAILURE_CONNECTION = 4;
    public static final int ERROR_CODE_FAILURE_PARSER = 5;
    public static final int ERROR_CODE_INVALID_PARAMETER = 1;
    public static final int ERROR_CODE_UNKNOWN = 8;
    public static final int ERROR_NO_VALIDFENCE = 16;
    public static final int STATUS_IN = 1;
    public static final int STATUS_LOCFAIL = 4;
    public static final int STATUS_OUT = 2;
    public static final int STATUS_STAYED = 3;
    public static final int STATUS_UNKNOWN = 0;
    public static final int TYPE_AMAPPOI = 2;
    public static final int TYPE_DISTRICT = 3;
    public static final int TYPE_POLYGON = 1;
    public static final int TYPE_ROUND = 0;

    /* JADX INFO: renamed from: a */
    private String f2824a;

    /* JADX INFO: renamed from: b */
    private String f2825b;

    /* JADX INFO: renamed from: c */
    private String f2826c;

    /* JADX INFO: renamed from: d */
    private PendingIntent f2827d;

    /* JADX INFO: renamed from: e */
    private int f2828e;

    /* JADX INFO: renamed from: f */
    private PoiItem f2829f;

    /* JADX INFO: renamed from: g */
    private List<DistrictItem> f2830g;

    /* JADX INFO: renamed from: h */
    private List<List<DPoint>> f2831h;

    /* JADX INFO: renamed from: i */
    private float f2832i;

    /* JADX INFO: renamed from: j */
    private long f2833j;

    /* JADX INFO: renamed from: k */
    private int f2834k;

    /* JADX INFO: renamed from: l */
    private float f2835l;

    /* JADX INFO: renamed from: m */
    private float f2836m;

    /* JADX INFO: renamed from: n */
    private DPoint f2837n;

    /* JADX INFO: renamed from: o */
    private int f2838o;

    /* JADX INFO: renamed from: p */
    private long f2839p;

    /* JADX INFO: renamed from: q */
    private boolean f2840q;

    /* JADX INFO: renamed from: r */
    private AMapLocation f2841r;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getActivatesAction() {
        return this.f2834k;
    }

    public DPoint getCenter() {
        return this.f2837n;
    }

    public AMapLocation getCurrentLocation() {
        return this.f2841r;
    }

    public String getCustomId() {
        return this.f2825b;
    }

    public List<DistrictItem> getDistrictItemList() {
        return this.f2830g;
    }

    public long getEnterTime() {
        return this.f2839p;
    }

    public long getExpiration() {
        return this.f2833j;
    }

    public String getFenceId() {
        return this.f2824a;
    }

    public float getMaxDis2Center() {
        return this.f2836m;
    }

    public float getMinDis2Center() {
        return this.f2835l;
    }

    public PendingIntent getPendingIntent() {
        return this.f2827d;
    }

    public String getPendingIntentAction() {
        return this.f2826c;
    }

    public PoiItem getPoiItem() {
        return this.f2829f;
    }

    public List<List<DPoint>> getPointList() {
        return this.f2831h;
    }

    public float getRadius() {
        return this.f2832i;
    }

    public int getStatus() {
        return this.f2838o;
    }

    public int getType() {
        return this.f2828e;
    }

    public boolean isAble() {
        return this.f2840q;
    }

    public void setAble(boolean z) {
        this.f2840q = z;
    }

    public void setActivatesAction(int i) {
        this.f2834k = i;
    }

    public void setCenter(DPoint dPoint) {
        this.f2837n = dPoint;
    }

    public void setCustomId(String str) {
        this.f2825b = str;
    }

    public void setDistrictItemList(List<DistrictItem> list) {
        this.f2830g = list;
    }

    public void setEnterTime(long j) {
        this.f2839p = j;
    }

    public void setFenceId(String str) {
        this.f2824a = str;
    }

    public void setMaxDis2Center(float f) {
        this.f2836m = f;
    }

    public void setMinDis2Center(float f) {
        this.f2835l = f;
    }

    public void setPendingIntent(PendingIntent pendingIntent) {
        this.f2827d = pendingIntent;
    }

    public void setPendingIntentAction(String str) {
        this.f2826c = str;
    }

    public void setPoiItem(PoiItem poiItem) {
        this.f2829f = poiItem;
    }

    public void setPointList(List<List<DPoint>> list) {
        this.f2831h = list;
    }

    public void setRadius(float f) {
        this.f2832i = f;
    }

    public void setStatus(int i) {
        this.f2838o = i;
    }

    public void setType(int i) {
        this.f2828e = i;
    }

    public GeoFence() {
        this.f2827d = null;
        this.f2828e = 0;
        this.f2829f = null;
        this.f2830g = null;
        this.f2832i = 0.0f;
        this.f2833j = -1L;
        this.f2834k = 1;
        this.f2835l = 0.0f;
        this.f2836m = 0.0f;
        this.f2837n = null;
        this.f2838o = 0;
        this.f2839p = -1L;
        this.f2840q = true;
        this.f2841r = null;
    }

    public void setExpiration(long j) {
        if (j < 0) {
            this.f2833j = -1L;
        } else {
            this.f2833j = j + C1087j.m4727b();
        }
    }

    public void setCurrentLocation(AMapLocation aMapLocation) {
        this.f2841r = aMapLocation.m7776clone();
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof GeoFence)) {
            return false;
        }
        GeoFence geoFence = (GeoFence) obj;
        if (TextUtils.isEmpty(this.f2825b)) {
            if (!TextUtils.isEmpty(geoFence.f2825b)) {
                return false;
            }
        } else if (!this.f2825b.equals(geoFence.f2825b)) {
            return false;
        }
        DPoint dPoint = this.f2837n;
        if (dPoint == null) {
            if (geoFence.f2837n != null) {
                return false;
            }
        } else if (!dPoint.equals(geoFence.f2837n)) {
            return false;
        }
        if (this.f2832i != geoFence.f2832i) {
            return false;
        }
        List<List<DPoint>> list = this.f2831h;
        return list == null ? geoFence.f2831h == null : list.equals(geoFence.f2831h);
    }

    public int hashCode() {
        return this.f2825b.hashCode() + this.f2831h.hashCode() + this.f2837n.hashCode() + ((int) (this.f2832i * 100.0f));
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f2824a);
        parcel.writeString(this.f2825b);
        parcel.writeString(this.f2826c);
        parcel.writeParcelable(this.f2827d, i);
        parcel.writeInt(this.f2828e);
        parcel.writeParcelable(this.f2829f, i);
        parcel.writeTypedList(this.f2830g);
        parcel.writeFloat(this.f2832i);
        parcel.writeLong(this.f2833j);
        parcel.writeInt(this.f2834k);
        parcel.writeFloat(this.f2835l);
        parcel.writeFloat(this.f2836m);
        parcel.writeParcelable(this.f2837n, i);
        parcel.writeInt(this.f2838o);
        parcel.writeLong(this.f2839p);
        List<List<DPoint>> list = this.f2831h;
        if (list != null && !list.isEmpty()) {
            parcel.writeInt(this.f2831h.size());
            Iterator<List<DPoint>> it = this.f2831h.iterator();
            while (it.hasNext()) {
                parcel.writeTypedList(it.next());
            }
        }
        parcel.writeByte(this.f2840q ? (byte) 1 : (byte) 0);
        parcel.writeParcelable(this.f2841r, i);
    }

    protected GeoFence(Parcel parcel) {
        this.f2827d = null;
        this.f2828e = 0;
        this.f2829f = null;
        this.f2830g = null;
        this.f2832i = 0.0f;
        this.f2833j = -1L;
        this.f2834k = 1;
        this.f2835l = 0.0f;
        this.f2836m = 0.0f;
        this.f2837n = null;
        this.f2838o = 0;
        this.f2839p = -1L;
        this.f2840q = true;
        this.f2841r = null;
        this.f2824a = parcel.readString();
        this.f2825b = parcel.readString();
        this.f2826c = parcel.readString();
        this.f2827d = (PendingIntent) parcel.readParcelable(PendingIntent.class.getClassLoader());
        this.f2828e = parcel.readInt();
        this.f2829f = (PoiItem) parcel.readParcelable(PoiItem.class.getClassLoader());
        this.f2830g = parcel.createTypedArrayList(DistrictItem.CREATOR);
        this.f2832i = parcel.readFloat();
        this.f2833j = parcel.readLong();
        this.f2834k = parcel.readInt();
        this.f2835l = parcel.readFloat();
        this.f2836m = parcel.readFloat();
        this.f2837n = (DPoint) parcel.readParcelable(DPoint.class.getClassLoader());
        this.f2838o = parcel.readInt();
        this.f2839p = parcel.readLong();
        int i = parcel.readInt();
        if (i != 0) {
            this.f2831h = new ArrayList();
            for (int i2 = 0; i2 < i; i2++) {
                this.f2831h.add(parcel.createTypedArrayList(DPoint.CREATOR));
            }
        }
        this.f2840q = parcel.readByte() != 0;
        this.f2841r = (AMapLocation) parcel.readParcelable(AMapLocation.class.getClassLoader());
    }
}
