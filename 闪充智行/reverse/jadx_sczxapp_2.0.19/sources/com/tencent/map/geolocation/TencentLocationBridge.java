package com.tencent.map.geolocation;

import android.content.Context;
import android.os.Looper;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes2.dex */
public interface TencentLocationBridge {
    void addLocationListener(TencentLocationListener tencentLocationListener);

    void changeCallbackInterval(long j);

    String getBuild();

    int getCoordinateType();

    TencentLocation getLastKnownLocation();

    String getOaid();

    TencentLocation getPosition();

    String getVersion();

    void init(Context context);

    boolean isSupport();

    int isSupportBeiDou();

    void removeLocationListener(TencentLocationListener tencentLocationListener);

    void removeUpdates(TencentLocationListener tencentLocationListener);

    int requestLocationUpdates(TencentLocationRequest tencentLocationRequest, TencentLocationListener tencentLocationListener, Looper looper);

    int requestLocationWithScene(int i, TencentLocationListener tencentLocationListener);

    int requestSingleFreshLocation(TencentLocationRequest tencentLocationRequest, TencentLocationListener tencentLocationListener, Looper looper);

    void setCoordinateType(int i);

    void setDebuggable(boolean z);

    void setDeviceID(Context context, String str);

    void setExtraData(String str, String str2);

    int startDrEngine(int i);

    boolean startIndoorLocation();

    boolean stopIndoorLocation();

    void stopLocationWithScene(int i, TencentLocationListener tencentLocationListener);

    void terminateDrEngine();

    void triggerCodeGuarder(boolean z);
}
