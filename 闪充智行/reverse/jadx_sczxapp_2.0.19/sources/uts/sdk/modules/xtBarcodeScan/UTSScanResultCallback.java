package uts.sdk.modules.xtBarcodeScan;

import com.xtao.barcodescan.module.ScanResultCallback;
import io.dcloud.common.constant.AbsoluteConst;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0016\u0018\u00002\u00020\u0001B\u0011\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0012\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rH\u0016R\u001a\u0010\u0006\u001a\u00020\u0003X\u0096.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\u0005¨\u0006\u000e"}, d2 = {"Luts/sdk/modules/xtBarcodeScan/UTSScanResultCallback;", "Lcom/xtao/barcodescan/module/ScanResultCallback;", AbsoluteConst.JSON_KEY_OPTION, "Luts/sdk/modules/xtBarcodeScan/ScanOptions;", "<init>", "(Luts/sdk/modules/xtBarcodeScan/ScanOptions;)V", "op", "getOp", "()Luts/sdk/modules/xtBarcodeScan/ScanOptions;", "setOp", "onResult", "", "result", "", "xt-barcode-scan_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class UTSScanResultCallback implements ScanResultCallback {
    public ScanOptions op;

    public ScanOptions getOp() {
        ScanOptions scanOptions = this.op;
        if (scanOptions != null) {
            return scanOptions;
        }
        Intrinsics.throwUninitializedPropertyAccessException("op");
        return null;
    }

    public void setOp(ScanOptions scanOptions) {
        Intrinsics.checkNotNullParameter(scanOptions, "<set-?>");
        this.op = scanOptions;
    }

    public UTSScanResultCallback(ScanOptions option) {
        Intrinsics.checkNotNullParameter(option, "option");
        setOp(option);
    }

    @Override // com.xtao.barcodescan.module.ScanResultCallback
    public void onResult(String result) {
        if (result == null) {
            result = "no data";
        }
        Function1<Object, Unit> complete = getOp().getComplete();
        if (complete != null) {
            complete.invoke(result);
        }
    }
}
