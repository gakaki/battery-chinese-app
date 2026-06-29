package com.ali.ha.fulltrace.event;

import com.ali.ha.fulltrace.ByteUtils;
import com.ali.ha.fulltrace.IReportRawByteEvent;
import com.ali.ha.fulltrace.ProtocolConstants;
import com.ali.ha.fulltrace.TimeUtils;

/* JADX INFO: loaded from: classes.dex */
public class StartUpBeginEvent implements IReportRawByteEvent {
    public boolean firstInstall;
    public String launchType;
    public boolean isBackgroundLaunch = false;
    public long time = TimeUtils.currentTimeMillis();

    @Override // com.ali.ha.fulltrace.IReportEvent
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.ha.fulltrace.IReportEvent
    public short getType() {
        return ProtocolConstants.EVENT_APP_START_UP_BEGIN;
    }

    @Override // com.ali.ha.fulltrace.IReportRawByteEvent
    public byte[] getBody() {
        byte[] bArrInt2Bytes;
        byte[] bArr = {this.firstInstall ? (byte) 1 : (byte) 0, this.isBackgroundLaunch ? (byte) 1 : (byte) 0};
        String str = this.launchType;
        if (str == null || str.length() == 0) {
            bArrInt2Bytes = ByteUtils.int2Bytes(0);
        } else {
            byte[] bytes = this.launchType.getBytes();
            bArrInt2Bytes = ByteUtils.merge(ByteUtils.int2Bytes(bytes.length), bytes);
        }
        return ByteUtils.merge(bArr, bArrInt2Bytes);
    }
}
