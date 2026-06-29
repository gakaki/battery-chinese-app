package uts.sdk.modules.DCloudUniGetLocationTencentUni1;

import com.taobao.weex.common.Constants;
import com.taobao.weex.ui.component.WXImage;
import io.dcloud.uts.UTSCallback;
import io.dcloud.uts.UTSJSONObject;
import kotlin.Metadata;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\t\n\u0002\u0010\u0004\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u000b\b\u0016\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\tR\u001e\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0096\u000e¢\u0006\u0010\n\u0002\u0010\u0010\u001a\u0004\b\f\u0010\r\"\u0004\b\u000e\u0010\u000fR\u001e\u0010\u0011\u001a\u0004\u0018\u00010\u000bX\u0096\u000e¢\u0006\u0010\n\u0002\u0010\u0010\u001a\u0004\b\u0012\u0010\r\"\u0004\b\u0013\u0010\u000fR\u001c\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u0017\"\u0004\b\u0018\u0010\u0019R\u001e\u0010\u001a\u001a\u0004\u0018\u00010\u000bX\u0096\u000e¢\u0006\u0010\n\u0002\u0010\u0010\u001a\u0004\b\u001a\u0010\r\"\u0004\b\u001b\u0010\u000fR\u001c\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u001f\"\u0004\b \u0010!R\u001c\u0010\"\u001a\u0004\u0018\u00010\u001dX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b#\u0010\u001f\"\u0004\b$\u0010!R\u001c\u0010%\u001a\u0004\u0018\u00010\u001dX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b&\u0010\u001f\"\u0004\b'\u0010!¨\u0006("}, d2 = {"Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;", "Lio/dcloud/uts/UTSJSONObject;", "<init>", "()V", "type", "", "getType", "()Ljava/lang/String;", "setType", "(Ljava/lang/String;)V", "altitude", "", "getAltitude", "()Ljava/lang/Boolean;", "setAltitude", "(Ljava/lang/Boolean;)V", "Ljava/lang/Boolean;", "geocode", "getGeocode", "setGeocode", "highAccuracyExpireTime", "", "getHighAccuracyExpireTime", "()Ljava/lang/Number;", "setHighAccuracyExpireTime", "(Ljava/lang/Number;)V", "isHighAccuracy", "setHighAccuracy", WXImage.SUCCEED, "Lio/dcloud/uts/UTSCallback;", "getSuccess", "()Lio/dcloud/uts/UTSCallback;", "setSuccess", "(Lio/dcloud/uts/UTSCallback;)V", Constants.Event.FAIL, "getFail", "setFail", "complete", "getComplete", "setComplete", "uni-getLocation-tencent-uni1_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class GetLocationOptionsJSONObject extends UTSJSONObject {
    private Boolean altitude;
    private UTSCallback complete;
    private UTSCallback fail;
    private Boolean geocode;
    private Number highAccuracyExpireTime;
    private Boolean isHighAccuracy;
    private UTSCallback success;
    private String type;

    public String getType() {
        return this.type;
    }

    public void setType(String str) {
        this.type = str;
    }

    public Boolean getAltitude() {
        return this.altitude;
    }

    public void setAltitude(Boolean bool) {
        this.altitude = bool;
    }

    public Boolean getGeocode() {
        return this.geocode;
    }

    public void setGeocode(Boolean bool) {
        this.geocode = bool;
    }

    public Number getHighAccuracyExpireTime() {
        return this.highAccuracyExpireTime;
    }

    public void setHighAccuracyExpireTime(Number number) {
        this.highAccuracyExpireTime = number;
    }

    /* JADX INFO: renamed from: isHighAccuracy, reason: from getter */
    public Boolean getIsHighAccuracy() {
        return this.isHighAccuracy;
    }

    public void setHighAccuracy(Boolean bool) {
        this.isHighAccuracy = bool;
    }

    public UTSCallback getSuccess() {
        return this.success;
    }

    public void setSuccess(UTSCallback uTSCallback) {
        this.success = uTSCallback;
    }

    public UTSCallback getFail() {
        return this.fail;
    }

    public void setFail(UTSCallback uTSCallback) {
        this.fail = uTSCallback;
    }

    public UTSCallback getComplete() {
        return this.complete;
    }

    public void setComplete(UTSCallback uTSCallback) {
        this.complete = uTSCallback;
    }
}
