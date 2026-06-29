package uts.sdk.modules.DCloudUniExit;

import com.taobao.weex.adapter.IWXUserTrackAdapter;
import io.dcloud.uts.JsonNotNull;
import io.dcloud.uts.UTSObject;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\b\u0016\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004R\u001e\u0010\u0002\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\u0004¨\u0006\b"}, m7526d2 = {"Luts/sdk/modules/DCloudUniExit/ExitSuccess;", "Lio/dcloud/uts/UTSObject;", IWXUserTrackAdapter.MONITOR_ERROR_MSG, "", "(Ljava/lang/String;)V", "getErrMsg", "()Ljava/lang/String;", "setErrMsg", "uni-exit_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public class ExitSuccess extends UTSObject {

    @JsonNotNull
    private String errMsg;

    public String getErrMsg() {
        return this.errMsg;
    }

    public void setErrMsg(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.errMsg = str;
    }

    public ExitSuccess(String errMsg) {
        Intrinsics.checkNotNullParameter(errMsg, "errMsg");
        this.errMsg = errMsg;
    }
}
