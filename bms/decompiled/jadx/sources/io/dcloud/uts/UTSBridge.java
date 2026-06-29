package io.dcloud.uts;

import io.dcloud.feature.utsplugin.ProxyModule;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UTSBridge.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0001¨\u0006\u0006"}, m7526d2 = {"Lio/dcloud/uts/UTSBridge;", "", "()V", "registerJavaScriptClassInstance", "", "nativeInstance", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class UTSBridge {
    public static final UTSBridge INSTANCE = new UTSBridge();

    private UTSBridge() {
    }

    public final int registerJavaScriptClassInstance(java.lang.Object nativeInstance) {
        Intrinsics.checkNotNullParameter(nativeInstance, "nativeInstance");
        ProxyModule.Companion companion = ProxyModule.INSTANCE;
        companion.setInstanceDynamicId(companion.getInstanceDynamicId() + 1);
        ProxyModule.INSTANCE.getUtsInstances().put(Integer.valueOf(ProxyModule.INSTANCE.getInstanceDynamicId()), nativeInstance);
        return ProxyModule.INSTANCE.getInstanceDynamicId();
    }
}
