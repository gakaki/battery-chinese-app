package com.ali.ha.fulltrace.event;

import com.ali.ha.fulltrace.ProtocolConstants;

/* JADX INFO: loaded from: classes.dex */
public class LauncherUsableEvent extends UsableEvent {
    @Override // com.ali.ha.fulltrace.event.UsableEvent, com.ali.ha.fulltrace.IReportEvent
    public short getType() {
        return ProtocolConstants.EVENT_LAUNCHER_USABLE;
    }
}
