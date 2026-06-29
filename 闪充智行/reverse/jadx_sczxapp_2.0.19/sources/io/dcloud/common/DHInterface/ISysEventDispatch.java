package io.dcloud.common.DHInterface;

import io.dcloud.common.DHInterface.ISysEventListener;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public interface ISysEventDispatch {
    boolean callSysEventListener(ISysEventListener.SysEventType sysEventType, Object obj);

    void registerSysEventListener(ISysEventListener iSysEventListener, ISysEventListener.SysEventType sysEventType);

    void unRegisterSysEventListener(ISysEventListener iSysEventListener, ISysEventListener.SysEventType sysEventType);
}
