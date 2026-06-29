package uts.sdk.modules.DCloudUniGetLocationTencentUni1;

import com.tencent.map.geolocation.TencentLocation;
import io.dcloud.common.constant.AbsoluteConst;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\b\u0016\u0018\u00002\u00020\u0001B\u0011\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J \u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J \u0010\u0012\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0015\u001a\u00020\u0011H\u0016R\u001a\u0010\u0006\u001a\u00020\u0003X\u0096.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\u0005¨\u0006\u0016"}, d2 = {"Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;", "", AbsoluteConst.JSON_KEY_OPTION, "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;", "<init>", "(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;)V", "hostOption", "getHostOption", "()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;", "setHostOption", "onLocationChanged", "", "location", "Lcom/tencent/map/geolocation/TencentLocation;", "_error", "", "_reason", "", "onStatusUpdate", "_name", "_status", "_desc", "uni-getLocation-tencent-uni1_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class LocationOptionsWapper {
    public GetLocationOptions hostOption;

    public void onStatusUpdate(String _name, int _status, String _desc) {
        Intrinsics.checkNotNullParameter(_name, "_name");
        Intrinsics.checkNotNullParameter(_desc, "_desc");
    }

    public GetLocationOptions getHostOption() {
        GetLocationOptions getLocationOptions = this.hostOption;
        if (getLocationOptions != null) {
            return getLocationOptions;
        }
        Intrinsics.throwUninitializedPropertyAccessException("hostOption");
        return null;
    }

    public void setHostOption(GetLocationOptions getLocationOptions) {
        Intrinsics.checkNotNullParameter(getLocationOptions, "<set-?>");
        this.hostOption = getLocationOptions;
    }

    public LocationOptionsWapper(GetLocationOptions option) {
        Intrinsics.checkNotNullParameter(option, "option");
        setHostOption(option);
    }

    public void onLocationChanged(TencentLocation location, int _error, String _reason) {
        Intrinsics.checkNotNullParameter(location, "location");
        Intrinsics.checkNotNullParameter(_reason, "_reason");
        GetLocationSuccess getLocationSuccess = new GetLocationSuccess(Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude()), (Number) 0, Float.valueOf(location.getAccuracy()), Double.valueOf(location.getAltitude()), (Number) 0, Float.valueOf(location.getAccuracy()), location.getAddress());
        Function1<GetLocationSuccess, Unit> success = getHostOption().getSuccess();
        if (success != null) {
            success.invoke(getLocationSuccess);
        }
        Function1<Object, Unit> complete = getHostOption().getComplete();
        if (complete != null) {
            complete.invoke(getLocationSuccess);
        }
    }
}
