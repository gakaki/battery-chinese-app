package com.amap.api.location;

import com.amap.api.location.AMapLocationClientOption;
import com.autonavi.aps.amapapi.utils.C1079b;

/* JADX INFO: loaded from: classes.dex */
public class AMapLocationQualityReport implements Cloneable {
    public static final int GPS_STATUS_MODE_SAVING = 3;
    public static final int GPS_STATUS_NOGPSPERMISSION = 4;
    public static final int GPS_STATUS_NOGPSPROVIDER = 1;
    public static final int GPS_STATUS_OFF = 2;
    public static final int GPS_STATUS_OK = 0;

    /* JADX INFO: renamed from: b */
    private boolean f2936b = false;

    /* JADX INFO: renamed from: c */
    private int f2937c = 2;

    /* JADX INFO: renamed from: d */
    private int f2938d = 0;

    /* JADX INFO: renamed from: e */
    private String f2939e = "UNKNOWN";

    /* JADX INFO: renamed from: f */
    private long f2940f = 0;

    /* JADX INFO: renamed from: g */
    private boolean f2941g = false;

    /* JADX INFO: renamed from: a */
    AMapLocationClientOption.AMapLocationMode f2935a = AMapLocationClientOption.AMapLocationMode.Hight_Accuracy;

    public int getGPSSatellites() {
        return this.f2938d;
    }

    public int getGPSStatus() {
        return this.f2937c;
    }

    public long getNetUseTime() {
        return this.f2940f;
    }

    public String getNetworkType() {
        return this.f2939e;
    }

    public boolean isInstalledHighDangerMockApp() {
        return this.f2941g;
    }

    public boolean isWifiAble() {
        return this.f2936b;
    }

    public void setGPSSatellites(int i) {
        this.f2938d = i;
    }

    public void setGpsStatus(int i) {
        this.f2937c = i;
    }

    public void setInstallHighDangerMockApp(boolean z) {
        this.f2941g = z;
    }

    public void setLocationMode(AMapLocationClientOption.AMapLocationMode aMapLocationMode) {
        this.f2935a = aMapLocationMode;
    }

    public void setNetUseTime(long j) {
        this.f2940f = j;
    }

    public void setNetworkType(String str) {
        this.f2939e = str;
    }

    public void setWifiAble(boolean z) {
        this.f2936b = z;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public AMapLocationQualityReport m7778clone() {
        AMapLocationQualityReport aMapLocationQualityReport = new AMapLocationQualityReport();
        try {
            super.clone();
        } catch (Throwable unused) {
        }
        try {
            aMapLocationQualityReport.setGpsStatus(this.f2937c);
            aMapLocationQualityReport.setGPSSatellites(this.f2938d);
            aMapLocationQualityReport.setWifiAble(this.f2936b);
            aMapLocationQualityReport.setNetUseTime(this.f2940f);
            aMapLocationQualityReport.setNetworkType(this.f2939e);
            aMapLocationQualityReport.setLocationMode(this.f2935a);
            aMapLocationQualityReport.setInstallHighDangerMockApp(this.f2941g);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AMapLocationQualityReport", "clone");
        }
        return aMapLocationQualityReport;
    }

    public String getAdviseMessage() {
        StringBuffer stringBuffer = new StringBuffer();
        if (this.f2935a != AMapLocationClientOption.AMapLocationMode.Battery_Saving) {
            int i = this.f2937c;
            if (i != 0) {
                if (i == 1) {
                    stringBuffer.append("您的设备没有GPS模块或者GPS模块异常，无法进行GPS定位\n");
                } else if (i == 2) {
                    stringBuffer.append("您的设备关闭了GPS定位功能，开启GPS定位功能有助于提高定位的精确度\n");
                } else if (i == 3) {
                    stringBuffer.append("您的设备当前设置的定位模式不包含GPS定位，选择包含GPS模式的定位模式有助于提高定位的精确度\n");
                } else if (i == 4) {
                    stringBuffer.append("您的设置禁用了GPS定位权限，开启GPS定位权限有助于提高定位的精确度\n");
                }
            } else if (this.f2935a == AMapLocationClientOption.AMapLocationMode.Device_Sensors && this.f2938d < 4) {
                stringBuffer.append("当前GPS信号弱，位置更新可能会延迟\n");
            }
        }
        if (this.f2935a != AMapLocationClientOption.AMapLocationMode.Device_Sensors) {
            if ("DISCONNECTED".equals(this.f2939e)) {
                stringBuffer.append("您的设备未连接到网络，无法进行网络定位\n");
            } else if ("2G".equals(this.f2939e)) {
                stringBuffer.append("您的设备网络状态不太好，网络定位可能会有延迟\n");
            }
            if (!this.f2936b) {
                stringBuffer.append("您的设备WIFI开关已关闭，打开WIFI开关有助于提高定位的成功率\n");
            }
        }
        return stringBuffer.toString();
    }
}
