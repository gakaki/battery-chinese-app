package uts.sdk.modules.xtBarcodeScan;

import com.xtao.barcodescan.module.BarcodeScan;
import io.dcloud.uts.Map;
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
@Metadata(d1 = {"\u0000j\n\u0000\n\u0002\u0010\u0004\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u000e\u0010\"\u001a\u00020\b2\u0006\u0010\u0007\u001a\u00020#\u001a\u000e\u0010$\u001a\u00020\f2\u0006\u0010\u000b\u001a\u00020\n\u001a\u000e\u0010%\u001a\u00020\b2\u0006\u0010\u0007\u001a\u00020&\"\u0014\u0010\u000f\u001a\u00020\u0010X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012\"!\u0010\u0013\u001a\u0012\u0012\b\u0012\u00060\u0001j\u0002`\u0015\u0012\u0004\u0012\u00020\u00100\u0014¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017\"0\u0010\u0018\u001a!\u0012\u0013\u0012\u00110\u0004¢\u0006\f\b\u0005\u0012\b\b\u0006\u0012\u0004\b\b(\u0007\u0012\u0004\u0012\u00020\b0\u0003j\u0002`\u0019¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001b\"0\u0010\u001c\u001a!\u0012\u0013\u0012\u00110\n¢\u0006\f\b\u0005\u0012\b\b\u0006\u0012\u0004\b\b(\u000b\u0012\u0004\u0012\u00020\f0\u0003j\u0002`\u001d¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001b\"0\u0010\u001f\u001a!\u0012\u0013\u0012\u00110\u000e¢\u0006\f\b\u0005\u0012\b\b\u0006\u0012\u0004\b\b(\u0007\u0012\u0004\u0012\u00020\b0\u0003j\u0002` ¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u001b*\n\u0010\u0000\"\u00020\u00012\u00020\u0001*@\u0010\u0002\"\u001d\u0012\u0013\u0012\u00110\u0004¢\u0006\f\b\u0005\u0012\b\b\u0006\u0012\u0004\b\b(\u0007\u0012\u0004\u0012\u00020\b0\u00032\u001d\u0012\u0013\u0012\u00110\u0004¢\u0006\f\b\u0005\u0012\b\b\u0006\u0012\u0004\b\b(\u0007\u0012\u0004\u0012\u00020\b0\u0003*@\u0010\t\"\u001d\u0012\u0013\u0012\u00110\n¢\u0006\f\b\u0005\u0012\b\b\u0006\u0012\u0004\b\b(\u000b\u0012\u0004\u0012\u00020\f0\u00032\u001d\u0012\u0013\u0012\u00110\n¢\u0006\f\b\u0005\u0012\b\b\u0006\u0012\u0004\b\b(\u000b\u0012\u0004\u0012\u00020\f0\u0003*@\u0010\r\"\u001d\u0012\u0013\u0012\u00110\u000e¢\u0006\f\b\u0005\u0012\b\b\u0006\u0012\u0004\b\b(\u0007\u0012\u0004\u0012\u00020\b0\u00032\u001d\u0012\u0013\u0012\u00110\u000e¢\u0006\f\b\u0005\u0012\b\b\u0006\u0012\u0004\b\b(\u0007\u0012\u0004\u0012\u00020\b0\u0003¨\u0006'"}, d2 = {"MyApiErrorCode", "", "MyApi", "Lkotlin/Function1;", "Luts/sdk/modules/xtBarcodeScan/MyApiOptions;", "Lkotlin/ParameterName;", "name", "options", "", "MyApiSync", "", "paramA", "Luts/sdk/modules/xtBarcodeScan/MyApiResult;", "ScanBarCode", "Luts/sdk/modules/xtBarcodeScan/ScanOptions;", "UniErrorSubject", "", "getUniErrorSubject", "()Ljava/lang/String;", "MyAPIErrors", "Lio/dcloud/uts/Map;", "Luts/sdk/modules/xtBarcodeScan/MyApiErrorCode;", "getMyAPIErrors", "()Lio/dcloud/uts/Map;", "myApi", "Luts/sdk/modules/xtBarcodeScan/MyApi;", "getMyApi", "()Lkotlin/jvm/functions/Function1;", "myApiSync", "Luts/sdk/modules/xtBarcodeScan/MyApiSync;", "getMyApiSync", "scanBarCode", "Luts/sdk/modules/xtBarcodeScan/ScanBarCode;", "getScanBarCode", "myApiByJs", "Luts/sdk/modules/xtBarcodeScan/MyApiOptionsJSONObject;", "myApiSyncByJs", "scanBarCodeByJs", "Luts/sdk/modules/xtBarcodeScan/ScanOptionsJSONObject;", "xt-barcode-scan_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class IndexKt {
    private static final String UniErrorSubject = "uts-api";
    private static final Map<Number, String> MyAPIErrors = new Map<>((UTSArray<UTSArray<Object>>) UTSArrayKt._uA(UTSArrayKt._uA(9010001, "custom error mseeage1"), UTSArrayKt._uA(9010002, "custom error mseeage2")));
    private static final Function1<MyApiOptions, Unit> myApi = new Function1() { // from class: uts.sdk.modules.xtBarcodeScan.IndexKt$$ExternalSyntheticLambda1
        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Object obj) {
            return IndexKt.myApi$lambda$0((MyApiOptions) obj);
        }
    };
    private static final Function1<Boolean, MyApiResult> myApiSync = new Function1() { // from class: uts.sdk.modules.xtBarcodeScan.IndexKt$$ExternalSyntheticLambda2
        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Object obj) {
            return IndexKt.myApiSync$lambda$1(((Boolean) obj).booleanValue());
        }
    };
    private static final Function1<ScanOptions, Unit> scanBarCode = new Function1() { // from class: uts.sdk.modules.xtBarcodeScan.IndexKt$$ExternalSyntheticLambda3
        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Object obj) {
            return IndexKt.scanBarCode$lambda$2((ScanOptions) obj);
        }
    };

    public static final String getUniErrorSubject() {
        return UniErrorSubject;
    }

    public static final Map<Number, String> getMyAPIErrors() {
        return MyAPIErrors;
    }

    public static final Function1<MyApiOptions, Unit> getMyApi() {
        return myApi;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit myApi$lambda$0(MyApiOptions myApiOptions) {
        if (myApiOptions.getParamA()) {
            MyApiResult myApiResult = new MyApiResult((Number) 85, true, "some message");
            Function1<MyApiResult, Unit> success = myApiOptions.getSuccess();
            if (success != null) {
                success.invoke(myApiResult);
            }
            Function1<Object, Unit> complete = myApiOptions.getComplete();
            if (complete != null) {
                complete.invoke(myApiResult);
            }
        } else {
            MyApiFailImpl myApiFailImpl = new MyApiFailImpl((Number) 9010001);
            Function1<MyApiFail, Unit> fail = myApiOptions.getFail();
            if (fail != null) {
                fail.invoke(myApiFailImpl);
            }
            Function1<Object, Unit> complete2 = myApiOptions.getComplete();
            if (complete2 != null) {
                complete2.invoke(myApiFailImpl);
            }
        }
        return Unit.INSTANCE;
    }

    public static final Function1<Boolean, MyApiResult> getMyApiSync() {
        return myApiSync;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MyApiResult myApiSync$lambda$1(boolean z) {
        return new MyApiResult((Number) 85, z, "some message");
    }

    public static final Function1<ScanOptions, Unit> getScanBarCode() {
        return scanBarCode;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit scanBarCode$lambda$2(ScanOptions scanOptions) {
        new BarcodeScan().scanBarCode(UTSAndroid.INSTANCE.getUniActivity(), scanOptions.getParams(), new UTSScanResultCallback(scanOptions));
        return Unit.INSTANCE;
    }

    public static final void myApiByJs(final MyApiOptionsJSONObject options) {
        Intrinsics.checkNotNullParameter(options, "options");
        myApi.invoke(new MyApiOptions(options.getParamA(), new Function1() { // from class: uts.sdk.modules.xtBarcodeScan.IndexKt$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return IndexKt.myApiByJs$lambda$3(options, (MyApiResult) obj);
            }
        }, new Function1() { // from class: uts.sdk.modules.xtBarcodeScan.IndexKt$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return IndexKt.myApiByJs$lambda$4(options, (MyApiFail) obj);
            }
        }, new Function1() { // from class: uts.sdk.modules.xtBarcodeScan.IndexKt$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return IndexKt.myApiByJs$lambda$5(options, obj);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit myApiByJs$lambda$3(MyApiOptionsJSONObject myApiOptionsJSONObject, MyApiResult myApiResult) {
        UTSCallback success = myApiOptionsJSONObject.getSuccess();
        if (success != null) {
            success.invoke(myApiResult);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit myApiByJs$lambda$4(MyApiOptionsJSONObject myApiOptionsJSONObject, MyApiFail myApiFail) {
        UTSCallback fail = myApiOptionsJSONObject.getFail();
        if (fail != null) {
            fail.invoke(myApiFail);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit myApiByJs$lambda$5(MyApiOptionsJSONObject myApiOptionsJSONObject, Object obj) {
        UTSCallback complete = myApiOptionsJSONObject.getComplete();
        if (complete != null) {
            complete.invoke(obj);
        }
        return Unit.INSTANCE;
    }

    public static final MyApiResult myApiSyncByJs(boolean z) {
        return myApiSync.invoke(Boolean.valueOf(z));
    }

    public static final void scanBarCodeByJs(final ScanOptionsJSONObject options) {
        Intrinsics.checkNotNullParameter(options, "options");
        scanBarCode.invoke(new ScanOptions(options.getParams(), new Function1() { // from class: uts.sdk.modules.xtBarcodeScan.IndexKt$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return IndexKt.scanBarCodeByJs$lambda$6(options, obj);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit scanBarCodeByJs$lambda$6(ScanOptionsJSONObject scanOptionsJSONObject, Object obj) {
        UTSCallback complete = scanOptionsJSONObject.getComplete();
        if (complete != null) {
            complete.invoke(obj);
        }
        return Unit.INSTANCE;
    }
}
