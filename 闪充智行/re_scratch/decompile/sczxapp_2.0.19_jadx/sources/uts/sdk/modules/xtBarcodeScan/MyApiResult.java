package uts.sdk.modules.xtBarcodeScan;

import io.dcloud.uts.JsonNotNull;
import io.dcloud.uts.UTSObject;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0004\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000f\b\u0016\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tR\u001e\u0010\u0002\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u000b\"\u0004\b\f\u0010\rR\u001e\u0010\u0004\u001a\u00020\u00058\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u001e\u0010\u0006\u001a\u00020\u00078\u0016@\u0016X\u0097\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0012\u0010\u0013\"\u0004\b\u0014\u0010\u0015¨\u0006\u0016"}, d2 = {"Luts/sdk/modules/xtBarcodeScan/MyApiResult;", "Lio/dcloud/uts/UTSObject;", "fieldA", "", "fieldB", "", "fieldC", "", "<init>", "(Ljava/lang/Number;ZLjava/lang/String;)V", "getFieldA", "()Ljava/lang/Number;", "setFieldA", "(Ljava/lang/Number;)V", "getFieldB", "()Z", "setFieldB", "(Z)V", "getFieldC", "()Ljava/lang/String;", "setFieldC", "(Ljava/lang/String;)V", "xt-barcode-scan_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class MyApiResult extends UTSObject {

    @JsonNotNull
    private Number fieldA;

    @JsonNotNull
    private boolean fieldB;

    @JsonNotNull
    private String fieldC;

    public /* synthetic */ MyApiResult(Number number, boolean z, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(number, (i & 2) != 0 ? false : z, str);
    }

    public Number getFieldA() {
        return this.fieldA;
    }

    public void setFieldA(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        this.fieldA = number;
    }

    public boolean getFieldB() {
        return this.fieldB;
    }

    public void setFieldB(boolean z) {
        this.fieldB = z;
    }

    public String getFieldC() {
        return this.fieldC;
    }

    public void setFieldC(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.fieldC = str;
    }

    public MyApiResult(Number fieldA, boolean z, String fieldC) {
        Intrinsics.checkNotNullParameter(fieldA, "fieldA");
        Intrinsics.checkNotNullParameter(fieldC, "fieldC");
        this.fieldA = fieldA;
        this.fieldB = z;
        this.fieldC = fieldC;
    }
}
