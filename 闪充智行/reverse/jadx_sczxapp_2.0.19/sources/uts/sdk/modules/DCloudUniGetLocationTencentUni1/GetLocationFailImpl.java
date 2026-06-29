package uts.sdk.modules.DCloudUniGetLocationTencentUni1;

import com.taobao.weex.adapter.IWXUserTrackAdapter;
import io.dcloud.uniapp.UniError;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0016\u0018\u00002\u00020\u00012\u00020\u0002B\u0015\b\u0016\u0012\n\u0010\u0003\u001a\u00060\u0004j\u0002`\u0005¢\u0006\u0004\b\u0006\u0010\u0007¨\u0006\b"}, d2 = {"Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationFailImpl;", "Lio/dcloud/uniapp/UniError;", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/IGetLocationFail;", IWXUserTrackAdapter.MONITOR_ERROR_CODE, "", "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationErrorCode;", "<init>", "(Ljava/lang/Number;)V", "uni-getLocation-tencent-uni1_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class GetLocationFailImpl extends UniError implements IGetLocationFail {
    public GetLocationFailImpl(Number errCode) {
        Intrinsics.checkNotNullParameter(errCode, "errCode");
        setErrSubject(IndexKt.getLocationUniErrorSubject());
        setErrCode(errCode);
        String str = IndexKt.getLocationUniErrors().get(errCode);
        setErrMsg(str == null ? "" : str);
    }
}
