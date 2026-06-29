package com.amap.api.location;

import android.location.Location;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.district.DistrictSearchQuery;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p024ui.component.WXImage;
import io.dcloud.common.constant.AbsoluteConst;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class AMapLocation extends Location implements Parcelable, Cloneable {
    public static final String COORD_TYPE_GCJ02 = "GCJ02";
    public static final String COORD_TYPE_WGS84 = "WGS84";
    public static final Parcelable.Creator<AMapLocation> CREATOR = new Parcelable.Creator<AMapLocation>() { // from class: com.amap.api.location.AMapLocation.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ AMapLocation createFromParcel(Parcel parcel) {
            return m3793a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ AMapLocation[] newArray(int i) {
            return m3794a(i);
        }

        /* JADX INFO: renamed from: a */
        private static AMapLocation m3793a(Parcel parcel) {
            AMapLocation aMapLocation = new AMapLocation((Location) Location.CREATOR.createFromParcel(parcel));
            aMapLocation.f2871h = parcel.readString();
            aMapLocation.f2872i = parcel.readString();
            aMapLocation.f2856B = parcel.readString();
            aMapLocation.f2864a = parcel.readString();
            aMapLocation.f2868e = parcel.readString();
            aMapLocation.f2870g = parcel.readString();
            aMapLocation.f2874k = parcel.readString();
            aMapLocation.f2869f = parcel.readString();
            aMapLocation.f2879p = parcel.readInt();
            aMapLocation.f2880q = parcel.readString();
            aMapLocation.f2865b = parcel.readString();
            aMapLocation.f2860F = parcel.readInt() != 0;
            aMapLocation.f2878o = parcel.readInt() != 0;
            aMapLocation.f2883t = parcel.readDouble();
            aMapLocation.f2881r = parcel.readString();
            aMapLocation.f2882s = parcel.readInt();
            aMapLocation.f2884u = parcel.readDouble();
            aMapLocation.f2858D = parcel.readInt() != 0;
            aMapLocation.f2877n = parcel.readString();
            aMapLocation.f2873j = parcel.readString();
            aMapLocation.f2867d = parcel.readString();
            aMapLocation.f2875l = parcel.readString();
            aMapLocation.f2855A = parcel.readInt();
            aMapLocation.f2857C = parcel.readInt();
            aMapLocation.f2876m = parcel.readString();
            aMapLocation.f2859E = parcel.readString();
            aMapLocation.f2861G = parcel.readString();
            aMapLocation.f2862H = parcel.readInt();
            aMapLocation.f2863I = parcel.readInt();
            return aMapLocation;
        }

        /* JADX INFO: renamed from: a */
        private static AMapLocation[] m3794a(int i) {
            return new AMapLocation[i];
        }
    };
    public static final int ERROR_CODE_AIRPLANEMODE_WIFIOFF = 18;
    public static final int ERROR_CODE_FAILURE_AUTH = 7;
    public static final int ERROR_CODE_FAILURE_CELL = 11;
    public static final int ERROR_CODE_FAILURE_COARSE_LOCATION = 20;
    public static final int ERROR_CODE_FAILURE_CONNECTION = 4;
    public static final int ERROR_CODE_FAILURE_INIT = 9;
    public static final int ERROR_CODE_FAILURE_LOCATION = 6;
    public static final int ERROR_CODE_FAILURE_LOCATION_PARAMETER = 3;
    public static final int ERROR_CODE_FAILURE_LOCATION_PERMISSION = 12;
    public static final int ERROR_CODE_FAILURE_NOENOUGHSATELLITES = 14;
    public static final int ERROR_CODE_FAILURE_NOWIFIANDAP = 13;
    public static final int ERROR_CODE_FAILURE_PARSER = 5;
    public static final int ERROR_CODE_FAILURE_SIMULATION_LOCATION = 15;
    public static final int ERROR_CODE_FAILURE_WIFI_INFO = 2;
    public static final int ERROR_CODE_INVALID_PARAMETER = 1;
    public static final int ERROR_CODE_NOCGI_WIFIOFF = 19;
    public static final int ERROR_CODE_NO_COMPENSATION_CACHE = 33;
    public static final int ERROR_CODE_SERVICE_FAIL = 10;
    public static final int ERROR_CODE_UNKNOWN = 8;
    public static final int GPS_ACCURACY_BAD = 0;
    public static final int GPS_ACCURACY_GOOD = 1;
    public static final int GPS_ACCURACY_UNKNOWN = -1;
    public static final int LOCATION_COMPENSATION = 10;
    public static final int LOCATION_SUCCESS = 0;
    public static final int LOCATION_TYPE_AMAP = 7;
    public static final int LOCATION_TYPE_CELL = 6;
    public static final int LOCATION_TYPE_COARSE_LOCATION = 11;
    public static final int LOCATION_TYPE_FAST = 3;
    public static final int LOCATION_TYPE_FIX_CACHE = 4;
    public static final int LOCATION_TYPE_GPS = 1;
    public static final int LOCATION_TYPE_LAST_LOCATION_CACHE = 9;
    public static final int LOCATION_TYPE_NETWORK = 12;
    public static final int LOCATION_TYPE_OFFLINE = 8;
    public static final int LOCATION_TYPE_SAME_REQ = 2;
    public static final int LOCATION_TYPE_WIFI = 5;
    public static final int TRUSTED_LEVEL_BAD = 4;
    public static final int TRUSTED_LEVEL_HIGH = 1;
    public static final int TRUSTED_LEVEL_LOW = 3;
    public static final int TRUSTED_LEVEL_NORMAL = 2;

    /* JADX INFO: renamed from: A */
    private int f2855A;

    /* JADX INFO: renamed from: B */
    private String f2856B;

    /* JADX INFO: renamed from: C */
    private int f2857C;

    /* JADX INFO: renamed from: D */
    private boolean f2858D;

    /* JADX INFO: renamed from: E */
    private String f2859E;

    /* JADX INFO: renamed from: F */
    private boolean f2860F;

    /* JADX INFO: renamed from: G */
    private String f2861G;

    /* JADX INFO: renamed from: H */
    private int f2862H;

    /* JADX INFO: renamed from: I */
    private int f2863I;

    /* JADX INFO: renamed from: a */
    protected String f2864a;

    /* JADX INFO: renamed from: b */
    protected String f2865b;

    /* JADX INFO: renamed from: c */
    AMapLocationQualityReport f2866c;

    /* JADX INFO: renamed from: d */
    private String f2867d;

    /* JADX INFO: renamed from: e */
    private String f2868e;

    /* JADX INFO: renamed from: f */
    private String f2869f;

    /* JADX INFO: renamed from: g */
    private String f2870g;

    /* JADX INFO: renamed from: h */
    private String f2871h;

    /* JADX INFO: renamed from: i */
    private String f2872i;

    /* JADX INFO: renamed from: j */
    private String f2873j;

    /* JADX INFO: renamed from: k */
    private String f2874k;

    /* JADX INFO: renamed from: l */
    private String f2875l;

    /* JADX INFO: renamed from: m */
    private String f2876m;

    /* JADX INFO: renamed from: n */
    private String f2877n;

    /* JADX INFO: renamed from: o */
    private boolean f2878o;

    /* JADX INFO: renamed from: p */
    private int f2879p;

    /* JADX INFO: renamed from: q */
    private String f2880q;

    /* JADX INFO: renamed from: r */
    private String f2881r;

    /* JADX INFO: renamed from: s */
    private int f2882s;

    /* JADX INFO: renamed from: t */
    private double f2883t;

    /* JADX INFO: renamed from: u */
    private double f2884u;

    /* JADX INFO: renamed from: v */
    private double f2885v;

    /* JADX INFO: renamed from: w */
    private float f2886w;

    /* JADX INFO: renamed from: x */
    private float f2887x;

    /* JADX INFO: renamed from: y */
    private Bundle f2888y;

    /* JADX INFO: renamed from: z */
    private String f2889z;

    @Override // android.location.Location, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdCode() {
        return this.f2871h;
    }

    public String getAddress() {
        return this.f2872i;
    }

    @Override // android.location.Location
    public double getAltitude() {
        return this.f2885v;
    }

    public String getAoiName() {
        return this.f2856B;
    }

    @Override // android.location.Location
    public float getBearing() {
        return this.f2887x;
    }

    public String getBuildingId() {
        return this.f2864a;
    }

    public String getCity() {
        return this.f2868e;
    }

    public String getCityCode() {
        return this.f2870g;
    }

    public int getConScenario() {
        return this.f2863I;
    }

    public String getCoordType() {
        return this.f2861G;
    }

    public String getCountry() {
        return this.f2874k;
    }

    public String getDescription() {
        return this.f2859E;
    }

    public String getDistrict() {
        return this.f2869f;
    }

    public int getErrorCode() {
        return this.f2879p;
    }

    @Override // android.location.Location
    public Bundle getExtras() {
        return this.f2888y;
    }

    public String getFloor() {
        return this.f2865b;
    }

    public int getGpsAccuracyStatus() {
        return this.f2857C;
    }

    @Override // android.location.Location
    public double getLatitude() {
        return this.f2883t;
    }

    public String getLocationDetail() {
        return this.f2881r;
    }

    public AMapLocationQualityReport getLocationQualityReport() {
        return this.f2866c;
    }

    public int getLocationType() {
        return this.f2882s;
    }

    @Override // android.location.Location
    public double getLongitude() {
        return this.f2884u;
    }

    public String getPoiName() {
        return this.f2873j;
    }

    @Override // android.location.Location
    public String getProvider() {
        return this.f2889z;
    }

    public String getProvince() {
        return this.f2867d;
    }

    public String getRoad() {
        return this.f2875l;
    }

    public int getSatellites() {
        return this.f2855A;
    }

    @Override // android.location.Location
    public float getSpeed() {
        return this.f2886w;
    }

    public String getStreet() {
        return this.f2876m;
    }

    public String getStreetNum() {
        return this.f2877n;
    }

    public int getTrustedLevel() {
        return this.f2862H;
    }

    public boolean isFixLastLocation() {
        return this.f2860F;
    }

    @Override // android.location.Location
    public boolean isMock() {
        return this.f2858D;
    }

    public boolean isOffset() {
        return this.f2878o;
    }

    public void setAdCode(String str) {
        this.f2871h = str;
    }

    public void setAddress(String str) {
        this.f2872i = str;
    }

    public void setAoiName(String str) {
        this.f2856B = str;
    }

    public void setBuildingId(String str) {
        this.f2864a = str;
    }

    public void setCity(String str) {
        this.f2868e = str;
    }

    public void setCityCode(String str) {
        this.f2870g = str;
    }

    public void setConScenario(int i) {
        this.f2863I = i;
    }

    public void setCoordType(String str) {
        this.f2861G = str;
    }

    public void setCountry(String str) {
        this.f2874k = str;
    }

    public void setDescription(String str) {
        this.f2859E = str;
    }

    public void setDistrict(String str) {
        this.f2869f = str;
    }

    public void setErrorInfo(String str) {
        this.f2880q = str;
    }

    public void setFixLastLocation(boolean z) {
        this.f2860F = z;
    }

    public void setGpsAccuracyStatus(int i) {
        this.f2857C = i;
    }

    @Override // android.location.Location
    public void setLatitude(double d) {
        this.f2883t = d;
    }

    public void setLocationDetail(String str) {
        this.f2881r = str;
    }

    public void setLocationQualityReport(AMapLocationQualityReport aMapLocationQualityReport) {
        if (aMapLocationQualityReport == null) {
            return;
        }
        this.f2866c = aMapLocationQualityReport;
    }

    public void setLocationType(int i) {
        this.f2882s = i;
    }

    @Override // android.location.Location
    public void setLongitude(double d) {
        this.f2884u = d;
    }

    @Override // android.location.Location
    public void setMock(boolean z) {
        this.f2858D = z;
    }

    public void setNumber(String str) {
        this.f2877n = str;
    }

    public void setOffset(boolean z) {
        this.f2878o = z;
    }

    public void setPoiName(String str) {
        this.f2873j = str;
    }

    public void setProvince(String str) {
        this.f2867d = str;
    }

    public void setRoad(String str) {
        this.f2875l = str;
    }

    public void setSatellites(int i) {
        this.f2855A = i;
    }

    public void setStreet(String str) {
        this.f2876m = str;
    }

    public void setTrustedLevel(int i) {
        this.f2862H = i;
    }

    public AMapLocation(String str) {
        super(str);
        this.f2867d = "";
        this.f2868e = "";
        this.f2869f = "";
        this.f2870g = "";
        this.f2871h = "";
        this.f2872i = "";
        this.f2873j = "";
        this.f2874k = "";
        this.f2875l = "";
        this.f2876m = "";
        this.f2877n = "";
        this.f2878o = true;
        this.f2879p = 0;
        this.f2880q = WXImage.SUCCEED;
        this.f2881r = "";
        this.f2882s = 0;
        this.f2883t = 0.0d;
        this.f2884u = 0.0d;
        this.f2885v = 0.0d;
        this.f2886w = 0.0f;
        this.f2887x = 0.0f;
        this.f2888y = null;
        this.f2855A = 0;
        this.f2856B = "";
        this.f2857C = -1;
        this.f2858D = false;
        this.f2859E = "";
        this.f2860F = false;
        this.f2864a = "";
        this.f2865b = "";
        this.f2866c = new AMapLocationQualityReport();
        this.f2861G = COORD_TYPE_GCJ02;
        this.f2862H = 1;
        this.f2889z = str;
    }

    public AMapLocation(Location location) {
        super(location);
        this.f2867d = "";
        this.f2868e = "";
        this.f2869f = "";
        this.f2870g = "";
        this.f2871h = "";
        this.f2872i = "";
        this.f2873j = "";
        this.f2874k = "";
        this.f2875l = "";
        this.f2876m = "";
        this.f2877n = "";
        this.f2878o = true;
        this.f2879p = 0;
        this.f2880q = WXImage.SUCCEED;
        this.f2881r = "";
        this.f2882s = 0;
        this.f2883t = 0.0d;
        this.f2884u = 0.0d;
        this.f2885v = 0.0d;
        this.f2886w = 0.0f;
        this.f2887x = 0.0f;
        this.f2888y = null;
        this.f2855A = 0;
        this.f2856B = "";
        this.f2857C = -1;
        this.f2858D = false;
        this.f2859E = "";
        this.f2860F = false;
        this.f2864a = "";
        this.f2865b = "";
        this.f2866c = new AMapLocationQualityReport();
        this.f2861G = COORD_TYPE_GCJ02;
        this.f2862H = 1;
        this.f2883t = location.getLatitude();
        this.f2884u = location.getLongitude();
        this.f2885v = location.getAltitude();
        this.f2887x = location.getBearing();
        this.f2886w = location.getSpeed();
        this.f2889z = location.getProvider();
        this.f2888y = location.getExtras() != null ? new Bundle(location.getExtras()) : null;
    }

    public void setErrorCode(int i) {
        if (this.f2879p != 0) {
            return;
        }
        this.f2880q = C1087j.m4708a(i);
        this.f2879p = i;
    }

    public String getErrorInfo() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.f2880q);
        if (this.f2879p != 0) {
            sb.append(" 请到http://lbs.amap.com/api/android-location-sdk/guide/utilities/errorcode/查看错误码说明");
            sb.append(",错误详细信息:" + this.f2881r);
        }
        return sb.toString();
    }

    public void setFloor(String str) {
        if (!TextUtils.isEmpty(str)) {
            str = str.replace("F", "");
            try {
                Integer.parseInt(str);
            } catch (Throwable th) {
                C1079b.m4607a(th, "AmapLoc", "setFloor");
                str = null;
            }
        }
        this.f2865b = str;
    }

    @Override // android.location.Location
    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        try {
            stringBuffer.append("latitude=" + this.f2883t + "#");
            stringBuffer.append("longitude=" + this.f2884u + "#");
            stringBuffer.append("province=" + this.f2867d + "#");
            stringBuffer.append("coordType=" + this.f2861G + "#");
            stringBuffer.append("city=" + this.f2868e + "#");
            stringBuffer.append("district=" + this.f2869f + "#");
            stringBuffer.append("cityCode=" + this.f2870g + "#");
            stringBuffer.append("adCode=" + this.f2871h + "#");
            stringBuffer.append("address=" + this.f2872i + "#");
            stringBuffer.append("country=" + this.f2874k + "#");
            stringBuffer.append("road=" + this.f2875l + "#");
            stringBuffer.append("poiName=" + this.f2873j + "#");
            stringBuffer.append("street=" + this.f2876m + "#");
            stringBuffer.append("streetNum=" + this.f2877n + "#");
            stringBuffer.append("aoiName=" + this.f2856B + "#");
            stringBuffer.append("poiid=" + this.f2864a + "#");
            stringBuffer.append("floor=" + this.f2865b + "#");
            stringBuffer.append("errorCode=" + this.f2879p + "#");
            stringBuffer.append("errorInfo=" + this.f2880q + "#");
            stringBuffer.append("locationDetail=" + this.f2881r + "#");
            stringBuffer.append("description=" + this.f2859E + "#");
            stringBuffer.append("locationType=" + this.f2882s + "#");
            StringBuilder sb = new StringBuilder("conScenario=");
            sb.append(this.f2863I);
            stringBuffer.append(sb.toString());
        } catch (Throwable unused) {
        }
        return stringBuffer.toString();
    }

    public String toStr() {
        return toStr(1);
    }

    public String toStr(int i) {
        JSONObject json;
        try {
            json = toJson(i);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMapLocation", "toStr part2");
            json = null;
        }
        if (json == null) {
            return null;
        }
        return json.toString();
    }

    @Override // android.location.Location
    public float getAccuracy() {
        return super.getAccuracy();
    }

    @Override // android.location.Location
    public void setBearing(float f) {
        super.setBearing(f);
        while (f < 0.0f) {
            f += 360.0f;
        }
        while (f >= 360.0f) {
            f -= 360.0f;
        }
        this.f2887x = f;
    }

    @Override // android.location.Location
    public void setAltitude(double d) {
        super.setAltitude(d);
        this.f2885v = d;
    }

    @Override // android.location.Location
    public void setSpeed(float f) {
        super.setSpeed(f);
        this.f2886w = f;
    }

    @Override // android.location.Location
    public void setProvider(String str) {
        super.setProvider(str);
        this.f2889z = str;
    }

    @Override // android.location.Location
    public void setExtras(Bundle bundle) {
        super.setExtras(bundle);
        this.f2888y = bundle == null ? null : new Bundle(bundle);
    }

    public JSONObject toJson(int i) {
        try {
            JSONObject jSONObject = new JSONObject();
            if (i == 1) {
                try {
                    jSONObject.put("altitude", getAltitude());
                    jSONObject.put("speed", getSpeed());
                    jSONObject.put("bearing", getBearing());
                } catch (Throwable unused) {
                }
                jSONObject.put("citycode", this.f2870g);
                jSONObject.put("adcode", this.f2871h);
                jSONObject.put(DistrictSearchQuery.KEYWORDS_COUNTRY, this.f2874k);
                jSONObject.put(DistrictSearchQuery.KEYWORDS_PROVINCE, this.f2867d);
                jSONObject.put(DistrictSearchQuery.KEYWORDS_CITY, this.f2868e);
                jSONObject.put(DistrictSearchQuery.KEYWORDS_DISTRICT, this.f2869f);
                jSONObject.put("road", this.f2875l);
                jSONObject.put("street", this.f2876m);
                jSONObject.put("number", this.f2877n);
                jSONObject.put("poiname", this.f2873j);
                jSONObject.put(MyLocationStyle.ERROR_CODE, this.f2879p);
                jSONObject.put(MyLocationStyle.ERROR_INFO, this.f2880q);
                jSONObject.put(MyLocationStyle.LOCATION_TYPE, this.f2882s);
                jSONObject.put("locationDetail", this.f2881r);
                jSONObject.put("aoiname", this.f2856B);
                jSONObject.put("address", this.f2872i);
                jSONObject.put("poiid", this.f2864a);
                jSONObject.put("floor", this.f2865b);
                jSONObject.put("description", this.f2859E);
            } else {
                if (i != 2) {
                    if (i != 3) {
                        return jSONObject;
                    }
                }
                jSONObject.put("provider", getProvider());
                jSONObject.put("lon", getLongitude());
                jSONObject.put("lat", getLatitude());
                jSONObject.put("accuracy", getAccuracy());
                jSONObject.put("isOffset", this.f2878o);
                jSONObject.put("isFixLastLocation", this.f2860F);
                jSONObject.put(AbsoluteConst.JSONKEY_MAP_COORD_TYPE, this.f2861G);
                return jSONObject;
            }
            jSONObject.put(Constants.Value.TIME, getTime());
            jSONObject.put("provider", getProvider());
            jSONObject.put("lon", getLongitude());
            jSONObject.put("lat", getLatitude());
            jSONObject.put("accuracy", getAccuracy());
            jSONObject.put("isOffset", this.f2878o);
            jSONObject.put("isFixLastLocation", this.f2860F);
            jSONObject.put(AbsoluteConst.JSONKEY_MAP_COORD_TYPE, this.f2861G);
            return jSONObject;
        } catch (Throwable th) {
            C1079b.m4607a(th, "AmapLoc", "toStr");
            return null;
        }
    }

    @Override // android.location.Location, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        try {
            super.writeToParcel(parcel, i);
            parcel.writeString(this.f2871h);
            parcel.writeString(this.f2872i);
            parcel.writeString(this.f2856B);
            parcel.writeString(this.f2864a);
            parcel.writeString(this.f2868e);
            parcel.writeString(this.f2870g);
            parcel.writeString(this.f2874k);
            parcel.writeString(this.f2869f);
            parcel.writeInt(this.f2879p);
            parcel.writeString(this.f2880q);
            parcel.writeString(this.f2865b);
            parcel.writeInt(this.f2860F ? 1 : 0);
            parcel.writeInt(this.f2878o ? 1 : 0);
            parcel.writeDouble(this.f2883t);
            parcel.writeString(this.f2881r);
            parcel.writeInt(this.f2882s);
            parcel.writeDouble(this.f2884u);
            parcel.writeInt(this.f2858D ? 1 : 0);
            parcel.writeString(this.f2877n);
            parcel.writeString(this.f2873j);
            parcel.writeString(this.f2867d);
            parcel.writeString(this.f2875l);
            parcel.writeInt(this.f2855A);
            parcel.writeInt(this.f2857C);
            parcel.writeString(this.f2876m);
            parcel.writeString(this.f2859E);
            parcel.writeString(this.f2861G);
            parcel.writeInt(this.f2862H);
            parcel.writeInt(this.f2863I);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMapLocation", "writeToParcel");
        }
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public AMapLocation m7776clone() {
        try {
            super.clone();
        } catch (Throwable unused) {
        }
        AMapLocation aMapLocation = new AMapLocation(this);
        try {
            aMapLocation.setLatitude(this.f2883t);
            aMapLocation.setLongitude(this.f2884u);
            aMapLocation.setAdCode(this.f2871h);
            aMapLocation.setAddress(this.f2872i);
            aMapLocation.setAoiName(this.f2856B);
            aMapLocation.setBuildingId(this.f2864a);
            aMapLocation.setCity(this.f2868e);
            aMapLocation.setCityCode(this.f2870g);
            aMapLocation.setCountry(this.f2874k);
            aMapLocation.setDistrict(this.f2869f);
            aMapLocation.setErrorCode(this.f2879p);
            aMapLocation.setErrorInfo(this.f2880q);
            aMapLocation.setFloor(this.f2865b);
            aMapLocation.setFixLastLocation(this.f2860F);
            aMapLocation.setOffset(this.f2878o);
            aMapLocation.setLocationDetail(this.f2881r);
            aMapLocation.setLocationType(this.f2882s);
            aMapLocation.setMock(this.f2858D);
            aMapLocation.setNumber(this.f2877n);
            aMapLocation.setPoiName(this.f2873j);
            aMapLocation.setProvince(this.f2867d);
            aMapLocation.setRoad(this.f2875l);
            aMapLocation.setSatellites(this.f2855A);
            aMapLocation.setGpsAccuracyStatus(this.f2857C);
            aMapLocation.setStreet(this.f2876m);
            aMapLocation.setDescription(this.f2859E);
            aMapLocation.setExtras(getExtras());
            AMapLocationQualityReport aMapLocationQualityReport = this.f2866c;
            if (aMapLocationQualityReport != null) {
                aMapLocation.setLocationQualityReport(aMapLocationQualityReport.m7778clone());
            }
            aMapLocation.setCoordType(this.f2861G);
            aMapLocation.setTrustedLevel(this.f2862H);
            aMapLocation.setConScenario(this.f2863I);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMapLocation", "clone");
        }
        return aMapLocation;
    }
}
