package uts.sdk.modules.DCloudUniGetLocationTencentUni1;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.Looper;
import com.taobao.weex.adapter.IWXUserTrackAdapter;
import com.taobao.weex.el.parse.Operators;
import com.tencent.map.geolocation.TencentLocationManager;
import com.tencent.map.geolocation.TencentLocationRequest;
import io.dcloud.uts.Map;
import io.dcloud.uts.StringKt;
import io.dcloud.uts.UTSAndroid;
import io.dcloud.uts.UTSArray;
import io.dcloud.uts.UTSArrayKt;
import io.dcloud.uts.UTSCallback;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000h\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0004\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\u001d\u001a\u00060\u0005j\u0002`\u001a2\u0006\u0010\u001e\u001a\u00020\u0005\u001a\u0006\u0010#\u001a\u00020$\u001a\u000e\u0010%\u001a\u00020\u000e2\u0006\u0010&\u001a\u00020\n\u001a\u0012\u0010'\u001a\u00060\u0005j\u0002`\u001a2\u0006\u0010\u001e\u001a\u00020\u0005\u001a\u000e\u0010(\u001a\u00020\u000e2\u0006\u0010\r\u001a\u00020)\"\u0014\u0010\u0000\u001a\u00020\u0001X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0002\u0010\u0003\"!\u0010\u0018\u001a\u0012\u0012\b\u0012\u00060\u0005j\u0002`\u001a\u0012\u0004\u0012\u00020\u00010\u0019¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001c\"0\u0010\u001f\u001a!\u0012\u0013\u0012\u00110\n¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\r\u0012\u0004\u0012\u00020\u000e0\tj\u0002` ¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"*\n\u0010\u0004\"\u00020\u00052\u00020\u0005*\n\u0010\u0006\"\u00020\u00072\u00020\u0007*@\u0010\b\"\u001d\u0012\u0013\u0012\u00110\n¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\r\u0012\u0004\u0012\u00020\u000e0\t2\u001d\u0012\u0013\u0012\u00110\n¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\r\u0012\u0004\u0012\u00020\u000e0\t*@\u0010\u000f\"\u001d\u0012\u0013\u0012\u00110\u0010¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011\u0012\u0004\u0012\u00020\u000e0\t2\u001d\u0012\u0013\u0012\u00110\u0010¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011\u0012\u0004\u0012\u00020\u000e0\t*S\u0010\u0012\"\u001d\u0012\u0013\u0012\u0011`\u0013¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011\u0012\u0004\u0012\u00020\u000e0\t20\u0012&\u0012$0\u0007j\u0011`\u0013¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011\u0012\u0004\u0012\u00020\u000e0\t*\n\u0010\u0014\"\u00020\u00152\u00020\u0015*S\u0010\u0016\"\u001d\u0012\u0013\u0012\u0011`\u0017¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011\u0012\u0004\u0012\u00020\u000e0\t20\u0012&\u0012$0\u0015j\u0011`\u0017¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011\u0012\u0004\u0012\u00020\u000e0\t¨\u0006*"}, d2 = {"LocationUniErrorSubject", "", "getLocationUniErrorSubject", "()Ljava/lang/String;", "LocationErrorCode", "", "GetLocationFail", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/IGetLocationFail;", "GetLocation", "Lkotlin/Function1;", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;", "Lkotlin/ParameterName;", "name", "options", "", "GetLocationSuccessCallback", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;", "result", "GetLocationFailCallback", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationFail;", "GetLocationComplete", "", "GetLocationCompleteCallback", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationComplete;", "LocationUniErrors", "Lio/dcloud/uts/Map;", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationErrorCode;", "getLocationUniErrors", "()Lio/dcloud/uts/Map;", "getLocationErrorCode", IWXUserTrackAdapter.MONITOR_ERROR_CODE, "getLocation", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocation;", "getGetLocation", "()Lkotlin/jvm/functions/Function1;", "checkLocationConfig", "", "getLocationImpl", "locationOptions", "getLocationErrorCodeByJs", "getLocationByJs", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;", "uni-getLocation-tencent-uni1_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class IndexKt {
    private static final String LocationUniErrorSubject = "uni-location";
    private static final Map<Number, String> LocationUniErrors = new Map<>((UTSArray<UTSArray<Object>>) UTSArrayKt._uA(UTSArrayKt._uA(1505003, "maybe not turn on the system location permission."), UTSArrayKt._uA(1505004, "maybe not obtain GPS Permission."), UTSArrayKt._uA(1505600, "location fail: timeout"), UTSArrayKt._uA(1505601, "system location support wgs84 only."), UTSArrayKt._uA(1505602, "location fail: request error"), UTSArrayKt._uA(1505603, "The system failed to retrieve geocode for the location."), UTSArrayKt._uA(1505604, "Failed to get provider."), UTSArrayKt._uA(1505700, "system location not support geocode."), UTSArrayKt._uA(1505701, "Provider is not find,Please ensure that the device location function is turned on"), UTSArrayKt._uA(1505800, "Unauthorized access to high-accuracy location services."), UTSArrayKt._uA(1505605, "The Tencent api key is misconfigured."), UTSArrayKt._uA(1505607, "GCJ-02 support only.")));
    private static final Function1<GetLocationOptions, Unit> getLocation = new Function1() { // from class: uts.sdk.modules.DCloudUniGetLocationTencentUni1.IndexKt$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function1
        /* JADX INFO: renamed from: invoke */
        public final Object invoke2(Object obj) {
            return IndexKt.getLocation$lambda$0((GetLocationOptions) obj);
        }
    };

    public static final String getLocationUniErrorSubject() {
        return LocationUniErrorSubject;
    }

    public static final Map<Number, String> getLocationUniErrors() {
        return LocationUniErrors;
    }

    public static final Number getLocationErrorCode(Number errCode) {
        Intrinsics.checkNotNullParameter(errCode, "errCode");
        return LocationUniErrors.get(errCode) == null ? (Number) 1505021 : errCode;
    }

    public static final Function1<GetLocationOptions, Unit> getGetLocation() {
        return getLocation;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit getLocation$lambda$0(GetLocationOptions getLocationOptions) {
        new UniLocationTencentProviderImpl().getLocation(getLocationOptions);
        return Unit.INSTANCE;
    }

    public static final boolean checkLocationConfig() throws PackageManager.NameNotFoundException {
        String string;
        Context appContext = UTSAndroid.INSTANCE.getAppContext();
        Intrinsics.checkNotNull(appContext);
        String packageName = appContext.getPackageName();
        Context appContext2 = UTSAndroid.INSTANCE.getAppContext();
        Intrinsics.checkNotNull(appContext2);
        PackageManager packageManager = appContext2.getPackageManager();
        Intrinsics.checkNotNull(packageManager);
        ApplicationInfo applicationInfo = packageManager.getApplicationInfo(packageName, 128);
        Intrinsics.checkNotNullExpressionValue(applicationInfo, "getApplicationInfo(...)");
        Bundle bundle = applicationInfo.metaData;
        return (bundle == null || (string = bundle.getString("TencentMapSDK")) == null || StringKt.split(string, Operators.SUB).size() <= 5) ? false : true;
    }

    public static final void getLocationImpl(GetLocationOptions locationOptions) {
        Intrinsics.checkNotNullParameter(locationOptions, "locationOptions");
        if (locationOptions.getType() != null) {
            String type = locationOptions.getType();
            Intrinsics.checkNotNull(type);
            if (!Intrinsics.areEqual(StringKt.toUpperCase(type), "GCJ-02")) {
                String type2 = locationOptions.getType();
                Intrinsics.checkNotNull(type2);
                if (!Intrinsics.areEqual(StringKt.toUpperCase(type2), "GCJ02")) {
                    GetLocationFailImpl getLocationFailImpl = new GetLocationFailImpl((Number) 1505607);
                    Function1<IGetLocationFail, Unit> fail = locationOptions.getFail();
                    if (fail != null) {
                        fail.invoke2(getLocationFailImpl);
                    }
                    Function1<Object, Unit> complete = locationOptions.getComplete();
                    if (complete != null) {
                        complete.invoke2(getLocationFailImpl);
                        return;
                    }
                    return;
                }
            }
        }
        TencentLocationManager tencentLocationManager = TencentLocationManager.getInstance(UTSAndroid.INSTANCE.getAppContext());
        SingleLocationListener singleLocationListener = new SingleLocationListener(new LocationOptionsWapper(locationOptions));
        TencentLocationRequest tencentLocationRequestCreate = TencentLocationRequest.create();
        if (locationOptions.getGeocode() != null && Intrinsics.areEqual((Object) locationOptions.getGeocode(), (Object) true)) {
            tencentLocationRequestCreate.setRequestLevel(1);
        } else {
            tencentLocationRequestCreate.setRequestLevel(0);
        }
        if (locationOptions.getIsHighAccuracy() != null && Intrinsics.areEqual((Object) locationOptions.getIsHighAccuracy(), (Object) true)) {
            tencentLocationRequestCreate.setAllowGPS(true);
        }
        if (locationOptions.getAltitude() != null && Intrinsics.areEqual((Object) locationOptions.getAltitude(), (Object) true)) {
            tencentLocationRequestCreate.setAllowGPS(true);
        }
        tencentLocationManager.requestSingleFreshLocation(tencentLocationRequestCreate, singleLocationListener, Looper.getMainLooper());
    }

    public static final Number getLocationErrorCodeByJs(Number errCode) {
        Intrinsics.checkNotNullParameter(errCode, "errCode");
        return getLocationErrorCode(errCode);
    }

    public static final void getLocationByJs(final GetLocationOptionsJSONObject options) {
        Intrinsics.checkNotNullParameter(options, "options");
        getLocation.invoke2(new GetLocationOptions(options.getType(), options.getAltitude(), options.getGeocode(), options.getHighAccuracyExpireTime(), options.getIsHighAccuracy(), new Function1() { // from class: uts.sdk.modules.DCloudUniGetLocationTencentUni1.IndexKt$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            /* JADX INFO: renamed from: invoke */
            public final Object invoke2(Object obj) {
                return IndexKt.getLocationByJs$lambda$1(options, (GetLocationSuccess) obj);
            }
        }, new Function1() { // from class: uts.sdk.modules.DCloudUniGetLocationTencentUni1.IndexKt$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function1
            /* JADX INFO: renamed from: invoke */
            public final Object invoke2(Object obj) {
                return IndexKt.getLocationByJs$lambda$2(options, (IGetLocationFail) obj);
            }
        }, new Function1() { // from class: uts.sdk.modules.DCloudUniGetLocationTencentUni1.IndexKt$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            /* JADX INFO: renamed from: invoke */
            public final Object invoke2(Object obj) {
                return IndexKt.getLocationByJs$lambda$3(options, obj);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit getLocationByJs$lambda$1(GetLocationOptionsJSONObject getLocationOptionsJSONObject, GetLocationSuccess getLocationSuccess) {
        UTSCallback success = getLocationOptionsJSONObject.getSuccess();
        if (success != null) {
            success.invoke(getLocationSuccess);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit getLocationByJs$lambda$2(GetLocationOptionsJSONObject getLocationOptionsJSONObject, IGetLocationFail iGetLocationFail) {
        UTSCallback fail = getLocationOptionsJSONObject.getFail();
        if (fail != null) {
            fail.invoke(iGetLocationFail);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit getLocationByJs$lambda$3(GetLocationOptionsJSONObject getLocationOptionsJSONObject, Object obj) {
        UTSCallback complete = getLocationOptionsJSONObject.getComplete();
        if (complete != null) {
            complete.invoke(obj);
        }
        return Unit.INSTANCE;
    }
}
