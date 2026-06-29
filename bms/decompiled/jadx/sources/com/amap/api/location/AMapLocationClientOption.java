package com.amap.api.location;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.core.app.NotificationCompat;
import com.autonavi.aps.amapapi.utils.C1079b;
import io.dcloud.WebAppActivity;

/* JADX INFO: loaded from: classes.dex */
public class AMapLocationClientOption implements Parcelable, Cloneable {

    /* JADX INFO: renamed from: d */
    private static int f2893d = 0;

    /* JADX INFO: renamed from: e */
    private static int f2894e = 1;

    /* JADX INFO: renamed from: f */
    private static int f2895f = 2;

    /* JADX INFO: renamed from: g */
    private static int f2896g = 4;

    /* JADX INFO: renamed from: A */
    private boolean f2898A;

    /* JADX INFO: renamed from: B */
    private int f2899B;

    /* JADX INFO: renamed from: C */
    private int f2900C;

    /* JADX INFO: renamed from: D */
    private boolean f2901D;

    /* JADX INFO: renamed from: E */
    private boolean f2902E;

    /* JADX INFO: renamed from: F */
    private boolean f2903F;

    /* JADX INFO: renamed from: G */
    private boolean f2904G;

    /* JADX INFO: renamed from: H */
    private float f2905H;

    /* JADX INFO: renamed from: I */
    private AMapLocationPurpose f2906I;

    /* JADX INFO: renamed from: b */
    boolean f2907b;

    /* JADX INFO: renamed from: c */
    String f2908c;

    /* JADX INFO: renamed from: h */
    private long f2909h;

    /* JADX INFO: renamed from: i */
    private long f2910i;

    /* JADX INFO: renamed from: j */
    private boolean f2911j;

    /* JADX INFO: renamed from: k */
    private boolean f2912k;

    /* JADX INFO: renamed from: l */
    private boolean f2913l;

    /* JADX INFO: renamed from: m */
    private boolean f2914m;

    /* JADX INFO: renamed from: n */
    private boolean f2915n;

    /* JADX INFO: renamed from: o */
    private AMapLocationMode f2916o;

    /* JADX INFO: renamed from: q */
    private boolean f2917q;

    /* JADX INFO: renamed from: r */
    private boolean f2918r;

    /* JADX INFO: renamed from: s */
    private boolean f2919s;

    /* JADX INFO: renamed from: t */
    private boolean f2920t;

    /* JADX INFO: renamed from: u */
    private boolean f2921u;

    /* JADX INFO: renamed from: v */
    private boolean f2922v;

    /* JADX INFO: renamed from: w */
    private boolean f2923w;

    /* JADX INFO: renamed from: x */
    private long f2924x;

    /* JADX INFO: renamed from: y */
    private long f2925y;

    /* JADX INFO: renamed from: z */
    private GeoLanguage f2926z;

    /* JADX INFO: renamed from: p */
    private static AMapLocationProtocol f2897p = AMapLocationProtocol.HTTP;

    /* JADX INFO: renamed from: a */
    static String f2892a = "";
    public static final Parcelable.Creator<AMapLocationClientOption> CREATOR = new Parcelable.Creator<AMapLocationClientOption>() { // from class: com.amap.api.location.AMapLocationClientOption.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ AMapLocationClientOption createFromParcel(Parcel parcel) {
            return m3797a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ AMapLocationClientOption[] newArray(int i) {
            return m3798a(i);
        }

        /* JADX INFO: renamed from: a */
        private static AMapLocationClientOption m3797a(Parcel parcel) {
            return new AMapLocationClientOption(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static AMapLocationClientOption[] m3798a(int i) {
            return new AMapLocationClientOption[i];
        }
    };
    public static boolean OPEN_ALWAYS_SCAN_WIFI = true;
    public static long SCAN_WIFI_INTERVAL = 30000;

    public enum AMapLocationMode {
        Battery_Saving,
        Device_Sensors,
        Hight_Accuracy
    }

    public enum AMapLocationPurpose {
        SignIn,
        Transport,
        Sport
    }

    public enum GeoLanguage {
        DEFAULT,
        ZH,
        EN
    }

    public static String getAPIKEY() {
        return f2892a;
    }

    public static boolean isDownloadCoordinateConvertLibrary() {
        return false;
    }

    public static boolean isOpenAlwaysScanWifi() {
        return OPEN_ALWAYS_SCAN_WIFI;
    }

    public static void setDownloadCoordinateConvertLibrary(boolean z) {
    }

    public static void setLocationProtocol(AMapLocationProtocol aMapLocationProtocol) {
        f2897p = aMapLocationProtocol;
    }

    public static void setOpenAlwaysScanWifi(boolean z) {
        OPEN_ALWAYS_SCAN_WIFI = z;
    }

    public static void setScanWifiInterval(long j) {
        SCAN_WIFI_INTERVAL = j;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean getCacheCallBack() {
        return this.f2898A;
    }

    public int getCacheCallBackTime() {
        return this.f2899B;
    }

    public int getCacheTimeOut() {
        return this.f2900C;
    }

    public float getDeviceModeDistanceFilter() {
        return this.f2905H;
    }

    public GeoLanguage getGeoLanguage() {
        return this.f2926z;
    }

    public long getGpsFirstTimeout() {
        return this.f2925y;
    }

    public long getHttpTimeOut() {
        return this.f2910i;
    }

    public long getInterval() {
        return this.f2909h;
    }

    public long getLastLocationLifeCycle() {
        return this.f2924x;
    }

    public AMapLocationMode getLocationMode() {
        return this.f2916o;
    }

    public AMapLocationProtocol getLocationProtocol() {
        return f2897p;
    }

    public AMapLocationPurpose getLocationPurpose() {
        return this.f2906I;
    }

    public long getScanWifiInterval() {
        return SCAN_WIFI_INTERVAL;
    }

    public boolean isBeidouFirst() {
        return this.f2901D;
    }

    public boolean isGpsFirst() {
        return this.f2918r;
    }

    public boolean isKillProcess() {
        return this.f2917q;
    }

    public boolean isLocationCacheEnable() {
        return this.f2920t;
    }

    public boolean isMockEnable() {
        return this.f2912k;
    }

    public boolean isNeedAddress() {
        return this.f2913l;
    }

    public boolean isNoLocReqCgiEnable() {
        return this.f2903F;
    }

    public boolean isOffset() {
        return this.f2919s;
    }

    public boolean isOnceLocation() {
        return this.f2911j;
    }

    public boolean isOnceLocationLatest() {
        return this.f2921u;
    }

    public boolean isSelfStartServiceEnable() {
        return this.f2902E;
    }

    public boolean isSensorEnable() {
        return this.f2922v;
    }

    public boolean isSysNetworkLocEnable() {
        return this.f2904G;
    }

    public boolean isWifiActiveScan() {
        return this.f2914m;
    }

    public boolean isWifiScan() {
        return this.f2923w;
    }

    public AMapLocationClientOption setBeidouFirst(boolean z) {
        this.f2901D = z;
        return this;
    }

    public void setCacheCallBack(boolean z) {
        this.f2898A = z;
    }

    public void setCacheCallBackTime(int i) {
        this.f2899B = i;
    }

    public void setCacheTimeOut(int i) {
        this.f2900C = i;
    }

    public AMapLocationClientOption setDeviceModeDistanceFilter(float f) {
        if (f < 0.0f) {
            f = 0.0f;
        }
        this.f2905H = f;
        return this;
    }

    public AMapLocationClientOption setGeoLanguage(GeoLanguage geoLanguage) {
        this.f2926z = geoLanguage;
        return this;
    }

    public AMapLocationClientOption setGpsFirst(boolean z) {
        this.f2918r = z;
        return this;
    }

    public AMapLocationClientOption setGpsFirstTimeout(long j) {
        if (j < WebAppActivity.SPLASH_SECOND) {
            j = 5000;
        }
        if (j > 30000) {
            j = 30000;
        }
        this.f2925y = j;
        return this;
    }

    public AMapLocationClientOption setHttpTimeOut(long j) {
        this.f2910i = j;
        return this;
    }

    public AMapLocationClientOption setInterval(long j) {
        if (j <= 800) {
            j = 800;
        }
        this.f2909h = j;
        return this;
    }

    public AMapLocationClientOption setKillProcess(boolean z) {
        this.f2917q = z;
        return this;
    }

    public AMapLocationClientOption setLastLocationLifeCycle(long j) {
        this.f2924x = j;
        return this;
    }

    public AMapLocationClientOption setLocationCacheEnable(boolean z) {
        this.f2920t = z;
        return this;
    }

    public AMapLocationClientOption setLocationMode(AMapLocationMode aMapLocationMode) {
        this.f2916o = aMapLocationMode;
        return this;
    }

    public AMapLocationClientOption setMockEnable(boolean z) {
        this.f2912k = z;
        return this;
    }

    public AMapLocationClientOption setNeedAddress(boolean z) {
        this.f2913l = z;
        return this;
    }

    public void setNoLocReqCgiEnable(boolean z) {
        this.f2903F = z;
    }

    public AMapLocationClientOption setOffset(boolean z) {
        this.f2919s = z;
        return this;
    }

    public AMapLocationClientOption setOnceLocation(boolean z) {
        this.f2911j = z;
        return this;
    }

    public AMapLocationClientOption setOnceLocationLatest(boolean z) {
        this.f2921u = z;
        return this;
    }

    public void setSelfStartServiceEnable(boolean z) {
        this.f2902E = z;
    }

    public AMapLocationClientOption setSensorEnable(boolean z) {
        this.f2922v = z;
        return this;
    }

    public void setSysNetworkLocEnable(boolean z) {
        this.f2904G = z;
    }

    public AMapLocationClientOption setWifiActiveScan(boolean z) {
        this.f2914m = z;
        this.f2915n = z;
        return this;
    }

    public AMapLocationClientOption setWifiScan(boolean z) {
        this.f2923w = z;
        if (z) {
            this.f2914m = this.f2915n;
        } else {
            this.f2914m = false;
        }
        return this;
    }

    public enum AMapLocationProtocol {
        HTTP(0),
        HTTPS(1);


        /* JADX INFO: renamed from: a */
        private int f2930a;

        public final int getValue() {
            return this.f2930a;
        }

        AMapLocationProtocol(int i) {
            this.f2930a = i;
        }
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public AMapLocationClientOption m7777clone() {
        try {
            super.clone();
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return new AMapLocationClientOption().m3796a(this);
    }

    /* JADX INFO: renamed from: com.amap.api.location.AMapLocationClientOption$2 */
    static /* synthetic */ class C08912 {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f2927a;

        static {
            int[] iArr = new int[AMapLocationPurpose.values().length];
            f2927a = iArr;
            try {
                iArr[AMapLocationPurpose.SignIn.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f2927a[AMapLocationPurpose.Transport.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f2927a[AMapLocationPurpose.Sport.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public AMapLocationClientOption setLocationPurpose(AMapLocationPurpose aMapLocationPurpose) {
        this.f2906I = aMapLocationPurpose;
        if (aMapLocationPurpose != null) {
            int i = C08912.f2927a[aMapLocationPurpose.ordinal()];
            if (i == 1) {
                this.f2916o = AMapLocationMode.Hight_Accuracy;
                this.f2911j = true;
                this.f2921u = true;
                this.f2918r = false;
                this.f2901D = false;
                this.f2912k = false;
                this.f2923w = true;
                this.f2902E = true;
                this.f2903F = true;
                this.f2904G = true;
                int i2 = f2893d;
                int i3 = f2894e;
                if ((i2 & i3) == 0) {
                    this.f2907b = true;
                    f2893d = i2 | i3;
                    this.f2908c = "signin";
                }
            } else if (i == 2) {
                int i4 = f2893d;
                int i5 = f2895f;
                if ((i4 & i5) == 0) {
                    this.f2907b = true;
                    f2893d = i4 | i5;
                    this.f2908c = NotificationCompat.CATEGORY_TRANSPORT;
                }
                this.f2916o = AMapLocationMode.Hight_Accuracy;
                this.f2911j = false;
                this.f2921u = false;
                this.f2918r = true;
                this.f2901D = false;
                this.f2902E = true;
                this.f2903F = true;
                this.f2904G = true;
                this.f2912k = false;
                this.f2923w = true;
            } else if (i == 3) {
                int i6 = f2893d;
                int i7 = f2896g;
                if ((i6 & i7) == 0) {
                    this.f2907b = true;
                    f2893d = i6 | i7;
                    this.f2908c = "sport";
                }
                this.f2916o = AMapLocationMode.Hight_Accuracy;
                this.f2911j = false;
                this.f2921u = false;
                this.f2918r = true;
                this.f2901D = false;
                this.f2902E = true;
                this.f2903F = true;
                this.f2904G = true;
                this.f2912k = false;
                this.f2923w = true;
            }
        }
        return this;
    }

    /* JADX INFO: renamed from: a */
    private AMapLocationClientOption m3796a(AMapLocationClientOption aMapLocationClientOption) {
        this.f2909h = aMapLocationClientOption.f2909h;
        this.f2911j = aMapLocationClientOption.f2911j;
        this.f2916o = aMapLocationClientOption.f2916o;
        this.f2912k = aMapLocationClientOption.f2912k;
        this.f2917q = aMapLocationClientOption.f2917q;
        this.f2918r = aMapLocationClientOption.f2918r;
        this.f2901D = aMapLocationClientOption.f2901D;
        this.f2913l = aMapLocationClientOption.f2913l;
        this.f2914m = aMapLocationClientOption.f2914m;
        this.f2910i = aMapLocationClientOption.f2910i;
        this.f2919s = aMapLocationClientOption.f2919s;
        this.f2920t = aMapLocationClientOption.f2920t;
        this.f2921u = aMapLocationClientOption.f2921u;
        this.f2922v = aMapLocationClientOption.isSensorEnable();
        this.f2923w = aMapLocationClientOption.isWifiScan();
        this.f2924x = aMapLocationClientOption.f2924x;
        setLocationProtocol(aMapLocationClientOption.getLocationProtocol());
        this.f2926z = aMapLocationClientOption.f2926z;
        setDownloadCoordinateConvertLibrary(isDownloadCoordinateConvertLibrary());
        this.f2905H = aMapLocationClientOption.f2905H;
        this.f2906I = aMapLocationClientOption.f2906I;
        setOpenAlwaysScanWifi(isOpenAlwaysScanWifi());
        setScanWifiInterval(aMapLocationClientOption.getScanWifiInterval());
        this.f2925y = aMapLocationClientOption.f2925y;
        this.f2900C = aMapLocationClientOption.getCacheTimeOut();
        this.f2898A = aMapLocationClientOption.getCacheCallBack();
        this.f2899B = aMapLocationClientOption.getCacheCallBackTime();
        this.f2902E = aMapLocationClientOption.isSelfStartServiceEnable();
        this.f2903F = aMapLocationClientOption.isNoLocReqCgiEnable();
        this.f2904G = aMapLocationClientOption.isSysNetworkLocEnable();
        return this;
    }

    public String toString() {
        return "interval:" + String.valueOf(this.f2909h) + "#isOnceLocation:" + String.valueOf(this.f2911j) + "#locationMode:" + String.valueOf(this.f2916o) + "#locationProtocol:" + String.valueOf(f2897p) + "#isMockEnable:" + String.valueOf(this.f2912k) + "#isKillProcess:" + String.valueOf(this.f2917q) + "#isGpsFirst:" + String.valueOf(this.f2918r) + "#isBeidouFirst:" + String.valueOf(this.f2901D) + "#isSelfStartServiceEnable:" + String.valueOf(this.f2902E) + "#noLocReqCgiEnable:" + String.valueOf(this.f2903F) + "#sysNetworkLocEnable:" + String.valueOf(this.f2904G) + "#isNeedAddress:" + String.valueOf(this.f2913l) + "#isWifiActiveScan:" + String.valueOf(this.f2914m) + "#wifiScan:" + String.valueOf(this.f2923w) + "#httpTimeOut:" + String.valueOf(this.f2910i) + "#isLocationCacheEnable:" + String.valueOf(this.f2920t) + "#isOnceLocationLatest:" + String.valueOf(this.f2921u) + "#sensorEnable:" + String.valueOf(this.f2922v) + "#geoLanguage:" + String.valueOf(this.f2926z) + "#locationPurpose:" + String.valueOf(this.f2906I) + "#callback:" + String.valueOf(this.f2898A) + "#time:" + String.valueOf(this.f2899B) + "#";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeLong(this.f2909h);
        parcel.writeLong(this.f2910i);
        parcel.writeByte(this.f2911j ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2912k ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2913l ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2914m ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2915n ? (byte) 1 : (byte) 0);
        AMapLocationMode aMapLocationMode = this.f2916o;
        parcel.writeInt(aMapLocationMode == null ? -1 : aMapLocationMode.ordinal());
        parcel.writeByte(this.f2917q ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2918r ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2901D ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2902E ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2903F ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2904G ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2919s ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2920t ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2921u ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2922v ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f2923w ? (byte) 1 : (byte) 0);
        parcel.writeLong(this.f2924x);
        parcel.writeInt(f2897p == null ? -1 : getLocationProtocol().ordinal());
        GeoLanguage geoLanguage = this.f2926z;
        parcel.writeInt(geoLanguage == null ? -1 : geoLanguage.ordinal());
        parcel.writeFloat(this.f2905H);
        AMapLocationPurpose aMapLocationPurpose = this.f2906I;
        parcel.writeInt(aMapLocationPurpose != null ? aMapLocationPurpose.ordinal() : -1);
        parcel.writeInt(OPEN_ALWAYS_SCAN_WIFI ? 1 : 0);
        parcel.writeLong(this.f2925y);
    }

    public AMapLocationClientOption() {
        this.f2909h = 2000L;
        this.f2910i = C1079b.f4373i;
        this.f2911j = false;
        this.f2912k = true;
        this.f2913l = true;
        this.f2914m = true;
        this.f2915n = true;
        this.f2916o = AMapLocationMode.Hight_Accuracy;
        this.f2917q = false;
        this.f2918r = false;
        this.f2919s = true;
        this.f2920t = true;
        this.f2921u = false;
        this.f2922v = false;
        this.f2923w = true;
        this.f2924x = 30000L;
        this.f2925y = 30000L;
        this.f2926z = GeoLanguage.DEFAULT;
        this.f2898A = false;
        this.f2899B = 1500;
        this.f2900C = 21600000;
        this.f2901D = false;
        this.f2902E = true;
        this.f2903F = true;
        this.f2904G = true;
        this.f2905H = 0.0f;
        this.f2906I = null;
        this.f2907b = false;
        this.f2908c = null;
    }

    protected AMapLocationClientOption(Parcel parcel) {
        this.f2909h = 2000L;
        this.f2910i = C1079b.f4373i;
        this.f2911j = false;
        this.f2912k = true;
        this.f2913l = true;
        this.f2914m = true;
        this.f2915n = true;
        this.f2916o = AMapLocationMode.Hight_Accuracy;
        this.f2917q = false;
        this.f2918r = false;
        this.f2919s = true;
        this.f2920t = true;
        this.f2921u = false;
        this.f2922v = false;
        this.f2923w = true;
        this.f2924x = 30000L;
        this.f2925y = 30000L;
        this.f2926z = GeoLanguage.DEFAULT;
        this.f2898A = false;
        this.f2899B = 1500;
        this.f2900C = 21600000;
        this.f2901D = false;
        this.f2902E = true;
        this.f2903F = true;
        this.f2904G = true;
        this.f2905H = 0.0f;
        this.f2906I = null;
        this.f2907b = false;
        this.f2908c = null;
        this.f2909h = parcel.readLong();
        this.f2910i = parcel.readLong();
        this.f2911j = parcel.readByte() != 0;
        this.f2912k = parcel.readByte() != 0;
        this.f2913l = parcel.readByte() != 0;
        this.f2914m = parcel.readByte() != 0;
        this.f2915n = parcel.readByte() != 0;
        int i = parcel.readInt();
        this.f2916o = i == -1 ? AMapLocationMode.Hight_Accuracy : AMapLocationMode.values()[i];
        this.f2917q = parcel.readByte() != 0;
        this.f2918r = parcel.readByte() != 0;
        this.f2901D = parcel.readByte() != 0;
        this.f2902E = parcel.readByte() != 0;
        this.f2903F = parcel.readByte() != 0;
        this.f2904G = parcel.readByte() != 0;
        this.f2919s = parcel.readByte() != 0;
        this.f2920t = parcel.readByte() != 0;
        this.f2921u = parcel.readByte() != 0;
        this.f2922v = parcel.readByte() != 0;
        this.f2923w = parcel.readByte() != 0;
        this.f2924x = parcel.readLong();
        int i2 = parcel.readInt();
        f2897p = i2 == -1 ? AMapLocationProtocol.HTTP : AMapLocationProtocol.values()[i2];
        int i3 = parcel.readInt();
        this.f2926z = i3 == -1 ? GeoLanguage.DEFAULT : GeoLanguage.values()[i3];
        this.f2905H = parcel.readFloat();
        int i4 = parcel.readInt();
        this.f2906I = i4 != -1 ? AMapLocationPurpose.values()[i4] : null;
        OPEN_ALWAYS_SCAN_WIFI = parcel.readByte() != 0;
        this.f2925y = parcel.readLong();
    }
}
