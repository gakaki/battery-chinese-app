package uts.sdk.modules.DCloudUniGetLocationTencentUni1;

import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationListener;
import io.dcloud.common.constant.AbsoluteConst;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\b\u0016\u0018\u00002\u00020\u0001B\u0011\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J \u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J \u0010\u0012\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0015\u001a\u00020\u0011H\u0016R\u001a\u0010\u0006\u001a\u00020\u0003X\u0096.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\u0005¨\u0006\u0016"}, d2 = {"Luts/sdk/modules/DCloudUniGetLocationTencentUni1/SingleLocationListener;", "Lcom/tencent/map/geolocation/TencentLocationListener;", AbsoluteConst.JSON_KEY_OPTION, "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;", "<init>", "(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;)V", "hostOptionWraper", "getHostOptionWraper", "()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;", "setHostOptionWraper", "onLocationChanged", "", "location", "Lcom/tencent/map/geolocation/TencentLocation;", "error", "", "reason", "", "onStatusUpdate", "name", "status", "desc", "uni-getLocation-tencent-uni1_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class SingleLocationListener implements TencentLocationListener {
    public LocationOptionsWapper hostOptionWraper;

    public LocationOptionsWapper getHostOptionWraper() {
        LocationOptionsWapper locationOptionsWapper = this.hostOptionWraper;
        if (locationOptionsWapper != null) {
            return locationOptionsWapper;
        }
        Intrinsics.throwUninitializedPropertyAccessException("hostOptionWraper");
        return null;
    }

    public void setHostOptionWraper(LocationOptionsWapper locationOptionsWapper) {
        Intrinsics.checkNotNullParameter(locationOptionsWapper, "<set-?>");
        this.hostOptionWraper = locationOptionsWapper;
    }

    public SingleLocationListener(LocationOptionsWapper option) {
        Intrinsics.checkNotNullParameter(option, "option");
        setHostOptionWraper(option);
    }

    @Override // com.tencent.map.geolocation.TencentLocationListener
    public void onLocationChanged(TencentLocation location, int error, String reason) {
        Intrinsics.checkNotNullParameter(location, "location");
        Intrinsics.checkNotNullParameter(reason, "reason");
        getHostOptionWraper().onLocationChanged(location, error, reason);
    }

    @Override // com.tencent.map.geolocation.TencentLocationListener
    public void onStatusUpdate(String name, int status, String desc) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(desc, "desc");
        getHostOptionWraper().onStatusUpdate(name, status, desc);
    }
}
