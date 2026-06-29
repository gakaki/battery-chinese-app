package com.tencent.map.geolocation;

import android.os.Bundle;
import android.text.TextUtils;
import c.t.m.g.m7;
import com.taobao.weex.common.WXRequest;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.WebAppActivity;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes2.dex */
public final class TencentLocationRequest {
    public static final int GNSS_SOURCE_BEIDOU_FIRST = 21;
    public static final int GNSS_SOURCE_BEIDOU_ONLY = 22;
    public static final int GNSS_SOURCE_GPS_FIRST = 20;
    public static final int GNSS_SOURCE_RTK_FIRST = 31;
    public static final int HIGH_ACCURACY_MODE = 10;
    public static final int ONLY_GPS_MODE = 12;
    public static final int ONLY_GPS_TIME_OUT = 8000;
    public static final int ONLY_NETWORK_MODE = 11;
    public static final int REQUEST_LEVEL_ADMIN_AREA = 3;
    public static final int REQUEST_LEVEL_GEO = 0;
    public static final int REQUEST_LEVEL_NAME = 1;
    public static final int REQUEST_LEVEL_POI = 4;
    public long a;
    public int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f546c;
    public boolean d;
    public boolean e;
    public boolean f;
    public boolean g;
    public long h;
    public int i;
    public int j;
    public String k;
    public String l;
    public Bundle m;
    public int n;
    public boolean o;
    public int p;
    public boolean q;

    public TencentLocationRequest() {
    }

    public static void copy(TencentLocationRequest tencentLocationRequest, TencentLocationRequest tencentLocationRequest2) {
        if (tencentLocationRequest == null || tencentLocationRequest2 == null) {
            return;
        }
        tencentLocationRequest.a = tencentLocationRequest2.a;
        tencentLocationRequest.b = tencentLocationRequest2.b;
        tencentLocationRequest.e = tencentLocationRequest2.e;
        tencentLocationRequest.f = tencentLocationRequest2.f;
        tencentLocationRequest.h = tencentLocationRequest2.h;
        tencentLocationRequest.j = tencentLocationRequest2.j;
        tencentLocationRequest.i = tencentLocationRequest2.i;
        tencentLocationRequest.g = tencentLocationRequest2.g;
        tencentLocationRequest.f546c = tencentLocationRequest2.f546c;
        tencentLocationRequest.d = tencentLocationRequest2.d;
        tencentLocationRequest.l = tencentLocationRequest2.l;
        tencentLocationRequest.k = tencentLocationRequest2.k;
        tencentLocationRequest.m.clear();
        tencentLocationRequest.m.putAll(tencentLocationRequest2.m);
        tencentLocationRequest.n = tencentLocationRequest2.n;
        tencentLocationRequest.o = tencentLocationRequest2.o;
        tencentLocationRequest.p = tencentLocationRequest2.p;
        tencentLocationRequest.q = tencentLocationRequest2.q;
    }

    public static TencentLocationRequest create() {
        TencentLocationRequest tencentLocationRequest = new TencentLocationRequest();
        tencentLocationRequest.a = WebAppActivity.SPLASH_SECOND;
        tencentLocationRequest.b = 3;
        tencentLocationRequest.e = false;
        tencentLocationRequest.f = false;
        tencentLocationRequest.j = 20;
        tencentLocationRequest.g = false;
        tencentLocationRequest.h = Long.MAX_VALUE;
        tencentLocationRequest.i = Integer.MAX_VALUE;
        tencentLocationRequest.f546c = true;
        tencentLocationRequest.d = true;
        tencentLocationRequest.l = "";
        tencentLocationRequest.k = "";
        tencentLocationRequest.m = new Bundle();
        tencentLocationRequest.n = 10;
        tencentLocationRequest.o = false;
        tencentLocationRequest.p = 5000;
        tencentLocationRequest.q = false;
        return tencentLocationRequest;
    }

    public Bundle getExtras() {
        return this.m;
    }

    public int getGnssSource() {
        return this.j;
    }

    public int getGpsFirstTimeOut() {
        return this.p;
    }

    public long getInterval() {
        return this.a;
    }

    public int getLocMode() {
        return this.n;
    }

    public String getPhoneNumber() {
        String string = this.m.getString("phoneNumber");
        return string == null ? "" : string;
    }

    public String getQQ() {
        return this.l;
    }

    public int getRequestLevel() {
        return this.b;
    }

    public String getSmallAppKey() {
        return this.k;
    }

    public boolean isAllowBLE() {
        return this.d;
    }

    public boolean isAllowCache() {
        return this.e;
    }

    public boolean isAllowDirection() {
        return this.f;
    }

    public boolean isAllowGPS() {
        return this.f546c;
    }

    public boolean isEnableAntiMock() {
        return this.q;
    }

    public boolean isGpsFirst() {
        return this.o;
    }

    public boolean isIndoorLocationMode() {
        return this.g;
    }

    public TencentLocationRequest setAllowBLE(boolean z) {
        this.d = z;
        return this;
    }

    public TencentLocationRequest setAllowCache(boolean z) {
        this.e = z;
        return this;
    }

    public TencentLocationRequest setAllowDirection(boolean z) {
        this.f = z;
        return this;
    }

    public TencentLocationRequest setAllowGPS(boolean z) {
        if (this.n == 10) {
            this.f546c = z;
        }
        return this;
    }

    public TencentLocationRequest setEnableAntiMock(boolean z) {
        this.q = z;
        return this;
    }

    public TencentLocationRequest setGnssSource(int i) {
        if (i == 21 || i == 20 || i == 31 || i == 22) {
            this.j = i;
            return this;
        }
        throw new IllegalArgumentException("gnss_source: " + i + " not supported!");
    }

    public TencentLocationRequest setGpsFirst(boolean z) {
        this.o = z;
        this.f546c = z || this.f546c;
        return this;
    }

    public TencentLocationRequest setGpsFirstTimeOut(int i) {
        if (i >= 60000) {
            this.p = WXRequest.DEFAULT_TIMEOUT_MS;
            return this;
        }
        if (i < 0) {
            throw new IllegalArgumentException("GpsFirstTimeOut illegalArgument, time should 0");
        }
        this.p = i;
        return this;
    }

    public TencentLocationRequest setIndoorLocationMode(boolean z) {
        this.g = z;
        return this;
    }

    public TencentLocationRequest setInterval(long j) {
        if (j < 0) {
            throw new IllegalArgumentException("interval should >= 0");
        }
        this.a = j;
        return this;
    }

    public TencentLocationRequest setLocMode(int i) {
        if (!m7.b(i)) {
            throw new IllegalArgumentException("locMode: " + i + " not supported!");
        }
        this.n = i;
        if (i == 11) {
            this.f546c = false;
            return this;
        }
        if (i == 12) {
            this.f546c = true;
        }
        return this;
    }

    public TencentLocationRequest setPhoneNumber(String str) {
        if (str == null) {
            str = "";
        }
        this.m.putString("phoneNumber", str);
        return this;
    }

    public TencentLocationRequest setQQ(String str) {
        this.l = str;
        return this;
    }

    public TencentLocationRequest setRequestLevel(int i) {
        if (m7.a(i)) {
            this.b = i;
            return this;
        }
        throw new IllegalArgumentException("request_level: " + i + " not supported!");
    }

    public TencentLocationRequest setSmallAppKey(String str) {
        if (!TextUtils.isEmpty(str)) {
            this.k = str;
        }
        return this;
    }

    public String toBriefString() {
        return "TencentLocationRequest{mInterval=" + this.a + ", mRequestLevel=" + this.b + ", mAllowGps=" + this.f546c + ", mLocMode=" + this.n + ", mIsGpsFirst=" + this.o + ", mGpsFirstTimeOut=" + this.p + Operators.BLOCK_END;
    }

    public String toString() {
        return "TencentLocationRequest{mInterval=" + this.a + ", mRequestLevel=" + this.b + ", mAllowGps=" + this.f546c + ", mAllowBLE=" + this.d + ", mAllowCache=" + this.e + ", mAllowDirection=" + this.f + ", mIndoorLocationMode=" + this.g + ", mExpirationTime=" + this.h + ", mNumUpdates=" + this.i + ", mGnssSource=" + this.j + ", mSmallAppKey='" + this.k + "', mQQ='" + this.l + "', mExtras=" + this.m + ", mLocMode=" + this.n + ", mIsGpsFirst=" + this.o + ", mGpsFirstTimeOut=" + this.p + Operators.BLOCK_END;
    }

    public TencentLocationRequest(TencentLocationRequest tencentLocationRequest) {
        this.a = tencentLocationRequest.a;
        this.b = tencentLocationRequest.b;
        this.e = tencentLocationRequest.e;
        this.f = tencentLocationRequest.f;
        this.h = tencentLocationRequest.h;
        this.i = tencentLocationRequest.i;
        this.f546c = tencentLocationRequest.f546c;
        this.d = tencentLocationRequest.d;
        this.j = tencentLocationRequest.j;
        this.g = tencentLocationRequest.g;
        this.l = tencentLocationRequest.l;
        this.k = tencentLocationRequest.k;
        Bundle bundle = new Bundle();
        this.m = bundle;
        bundle.putAll(tencentLocationRequest.m);
        setLocMode(tencentLocationRequest.n);
        this.o = tencentLocationRequest.o;
        this.p = tencentLocationRequest.p;
        this.q = tencentLocationRequest.q;
    }
}
