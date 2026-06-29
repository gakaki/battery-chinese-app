package uts.sdk.modules.DCloudUniCreateRequestPermissionListener;

import com.taobao.weex.bridge.WXBridgeManager;
import io.dcloud.uts.UTSArray;
import io.dcloud.uts.UTSCallback;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0016\u0018\u00002\u00020\u0001B\u000f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fH\u0016J\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fH\u0016J\u0010\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fH\u0016J\b\u0010\u000f\u001a\u00020\nH\u0016R\u001a\u0010\u0005\u001a\u00020\u0003X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\u0004¨\u0006\u0010"}, m7526d2 = {"Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListenerByJsProxy;", "", "ins", "Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;", "(Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;)V", "__instance", "get__instance", "()Luts/sdk/modules/DCloudUniCreateRequestPermissionListener/RequestPermissionListener;", "set__instance", "onCompleteByJs", "", WXBridgeManager.METHOD_CALLBACK, "Lio/dcloud/uts/UTSCallback;", "onConfirmByJs", "onRequestByJs", "stopByJs", "uni-createRequestPermissionListener_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public class RequestPermissionListenerByJsProxy {
    private RequestPermissionListener __instance;

    public RequestPermissionListener get__instance() {
        return this.__instance;
    }

    public void set__instance(RequestPermissionListener requestPermissionListener) {
        Intrinsics.checkNotNullParameter(requestPermissionListener, "<set-?>");
        this.__instance = requestPermissionListener;
    }

    public RequestPermissionListenerByJsProxy(RequestPermissionListener ins) {
        Intrinsics.checkNotNullParameter(ins, "ins");
        set__instance(ins);
    }

    public void onRequestByJs(final UTSCallback callback) {
        Intrinsics.checkNotNullParameter(callback, "callback");
        get__instance().onRequest(new Function1<UTSArray<String>, Unit>() { // from class: uts.sdk.modules.DCloudUniCreateRequestPermissionListener.RequestPermissionListenerByJsProxy.onRequestByJs.1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(UTSArray<String> uTSArray) {
                invoke2(uTSArray);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(UTSArray<String> permissions) {
                Intrinsics.checkNotNullParameter(permissions, "permissions");
                callback.invoke(permissions);
            }
        });
    }

    public void onConfirmByJs(final UTSCallback callback) {
        Intrinsics.checkNotNullParameter(callback, "callback");
        get__instance().onConfirm(new Function1<UTSArray<String>, Unit>() { // from class: uts.sdk.modules.DCloudUniCreateRequestPermissionListener.RequestPermissionListenerByJsProxy.onConfirmByJs.1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(UTSArray<String> uTSArray) {
                invoke2(uTSArray);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(UTSArray<String> permissions) {
                Intrinsics.checkNotNullParameter(permissions, "permissions");
                callback.invoke(permissions);
            }
        });
    }

    public void onCompleteByJs(final UTSCallback callback) {
        Intrinsics.checkNotNullParameter(callback, "callback");
        get__instance().onComplete(new Function1<UTSArray<String>, Unit>() { // from class: uts.sdk.modules.DCloudUniCreateRequestPermissionListener.RequestPermissionListenerByJsProxy.onCompleteByJs.1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(UTSArray<String> uTSArray) {
                invoke2(uTSArray);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(UTSArray<String> permissions) {
                Intrinsics.checkNotNullParameter(permissions, "permissions");
                callback.invoke(permissions);
            }
        });
    }

    public void stopByJs() {
        get__instance().stop();
    }
}
