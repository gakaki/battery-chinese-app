package uts.sdk.modules.DCloudUniGetLocationTencentUni1;

import androidx.core.location.LocationCompat;
import io.dcloud.uts.JsonNotNull;
import io.dcloud.uts.UTSObject;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0004\n\u0002\b\u0007\n\u0002\u0010\u000e\n\u0002\b\u0017\b\u0016\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\u0004\b\f\u0010\rR\u001e\u0010\u0002\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u001e\u0010\u0004\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0012\u0010\u000f\"\u0004\b\u0013\u0010\u0011R\u001e\u0010\u0005\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u000f\"\u0004\b\u0015\u0010\u0011R\u001e\u0010\u0006\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u000f\"\u0004\b\u0017\u0010\u0011R\u001e\u0010\u0007\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u000f\"\u0004\b\u0019\u0010\u0011R\u001e\u0010\b\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001a\u0010\u000f\"\u0004\b\u001b\u0010\u0011R\u001e\u0010\t\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u000f\"\u0004\b\u001d\u0010\u0011R\u001c\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u001f\"\u0004\b \u0010!¨\u0006\""}, d2 = {"Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;", "Lio/dcloud/uts/UTSObject;", "latitude", "", "longitude", "speed", "accuracy", "altitude", LocationCompat.EXTRA_VERTICAL_ACCURACY, "horizontalAccuracy", "address", "", "<init>", "(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/String;)V", "getLatitude", "()Ljava/lang/Number;", "setLatitude", "(Ljava/lang/Number;)V", "getLongitude", "setLongitude", "getSpeed", "setSpeed", "getAccuracy", "setAccuracy", "getAltitude", "setAltitude", "getVerticalAccuracy", "setVerticalAccuracy", "getHorizontalAccuracy", "setHorizontalAccuracy", "getAddress", "()Ljava/lang/String;", "setAddress", "(Ljava/lang/String;)V", "uni-getLocation-tencent-uni1_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class GetLocationSuccess extends UTSObject {

    @JsonNotNull
    private Number accuracy;
    private String address;

    @JsonNotNull
    private Number altitude;

    @JsonNotNull
    private Number horizontalAccuracy;

    @JsonNotNull
    private Number latitude;

    @JsonNotNull
    private Number longitude;

    @JsonNotNull
    private Number speed;

    @JsonNotNull
    private Number verticalAccuracy;

    public /* synthetic */ GetLocationSuccess(Number number, Number number2, Number number3, Number number4, Number number5, Number number6, Number number7, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(number, number2, number3, number4, number5, number6, number7, (i & 128) != 0 ? null : str);
    }

    public Number getLatitude() {
        return this.latitude;
    }

    public void setLatitude(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        this.latitude = number;
    }

    public Number getLongitude() {
        return this.longitude;
    }

    public void setLongitude(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        this.longitude = number;
    }

    public Number getSpeed() {
        return this.speed;
    }

    public void setSpeed(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        this.speed = number;
    }

    public Number getAccuracy() {
        return this.accuracy;
    }

    public void setAccuracy(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        this.accuracy = number;
    }

    public Number getAltitude() {
        return this.altitude;
    }

    public void setAltitude(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        this.altitude = number;
    }

    public Number getVerticalAccuracy() {
        return this.verticalAccuracy;
    }

    public void setVerticalAccuracy(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        this.verticalAccuracy = number;
    }

    public Number getHorizontalAccuracy() {
        return this.horizontalAccuracy;
    }

    public void setHorizontalAccuracy(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        this.horizontalAccuracy = number;
    }

    public String getAddress() {
        return this.address;
    }

    public void setAddress(String str) {
        this.address = str;
    }

    public GetLocationSuccess(Number latitude, Number longitude, Number speed, Number accuracy, Number altitude, Number verticalAccuracy, Number horizontalAccuracy, String str) {
        Intrinsics.checkNotNullParameter(latitude, "latitude");
        Intrinsics.checkNotNullParameter(longitude, "longitude");
        Intrinsics.checkNotNullParameter(speed, "speed");
        Intrinsics.checkNotNullParameter(accuracy, "accuracy");
        Intrinsics.checkNotNullParameter(altitude, "altitude");
        Intrinsics.checkNotNullParameter(verticalAccuracy, "verticalAccuracy");
        Intrinsics.checkNotNullParameter(horizontalAccuracy, "horizontalAccuracy");
        this.latitude = latitude;
        this.longitude = longitude;
        this.speed = speed;
        this.accuracy = accuracy;
        this.altitude = altitude;
        this.verticalAccuracy = verticalAccuracy;
        this.horizontalAccuracy = horizontalAccuracy;
        this.address = str;
    }
}
