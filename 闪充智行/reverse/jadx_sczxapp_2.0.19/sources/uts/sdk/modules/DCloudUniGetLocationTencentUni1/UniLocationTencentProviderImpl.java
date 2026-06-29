package uts.sdk.modules.DCloudUniGetLocationTencentUni1;

import android.app.Activity;
import com.hjq.permissions.Permission;
import com.taobao.weex.adapter.IWXUserTrackAdapter;
import com.tencent.map.geolocation.TencentLocationManager;
import io.dcloud.uts.UTSAndroid;
import io.dcloud.uts.UTSArray;
import io.dcloud.uts.UTSArrayKt;
import io.dcloud.uts.console;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0004\n\u0002\b\u0003\b\u0016\u0018\u00002\u00020\u0001B\t\b\u0016¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0006\u001a\u00020\u0007H\u0002J\u0010\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0002J\u0010\u0010\f\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u0005H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;", "", "<init>", "()V", "locationOptions", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;", "checkHasIntegration", "", "failedAction", "", IWXUserTrackAdapter.MONITOR_ERROR_CODE, "", "getLocation", "options", "uni-getLocation-tencent-uni1_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class UniLocationTencentProviderImpl {
    private GetLocationOptions locationOptions;

    private final boolean checkHasIntegration() {
        try {
            Class.forName("com.tencent.map.geolocation.TencentLocationListener");
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    private final void failedAction(Number errCode) {
        Function1<Object, Unit> complete;
        Function1<IGetLocationFail, Unit> fail;
        GetLocationFailImpl getLocationFailImpl = new GetLocationFailImpl(errCode);
        GetLocationOptions getLocationOptions = this.locationOptions;
        if (getLocationOptions != null && (fail = getLocationOptions.getFail()) != null) {
            fail.invoke2(getLocationFailImpl);
        }
        GetLocationOptions getLocationOptions2 = this.locationOptions;
        if (getLocationOptions2 == null || (complete = getLocationOptions2.getComplete()) == null) {
            return;
        }
        complete.invoke2(getLocationFailImpl);
    }

    public void getLocation(final GetLocationOptions options) {
        Intrinsics.checkNotNullParameter(options, "options");
        this.locationOptions = options;
        if (!IndexKt.checkLocationConfig()) {
            failedAction((Number) 1505605);
            return;
        }
        TencentLocationManager.setUserAgreePrivacy(true);
        UTSArray uTSArray_uA = UTSArrayKt._uA(Permission.ACCESS_FINE_LOCATION);
        UTSAndroid uTSAndroid = UTSAndroid.INSTANCE;
        Activity uniActivity = UTSAndroid.INSTANCE.getUniActivity();
        Intrinsics.checkNotNull(uniActivity);
        uTSAndroid.requestSystemPermission(uniActivity, uTSArray_uA, new Function2() { // from class: uts.sdk.modules.DCloudUniGetLocationTencentUni1.UniLocationTencentProviderImpl$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return UniLocationTencentProviderImpl.getLocation$lambda$0(options, ((Boolean) obj).booleanValue(), (UTSArray) obj2);
            }
        }, new Function2() { // from class: uts.sdk.modules.DCloudUniGetLocationTencentUni1.UniLocationTencentProviderImpl$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return UniLocationTencentProviderImpl.getLocation$lambda$1(this.f$0, ((Boolean) obj).booleanValue(), (UTSArray) obj2);
            }
        }, (16 & 16) != 0 ? false : false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit getLocation$lambda$0(GetLocationOptions getLocationOptions, boolean z, UTSArray<String> uTSArray) {
        if (z) {
            IndexKt.getLocationImpl(getLocationOptions);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit getLocation$lambda$1(UniLocationTencentProviderImpl uniLocationTencentProviderImpl, boolean z, UTSArray<String> uTSArray) {
        console.log("用户拒绝了部分权限:");
        uniLocationTencentProviderImpl.failedAction((Number) 1505605);
        return Unit.INSTANCE;
    }
}
