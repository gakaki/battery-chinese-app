package com.ali.ha.fulltrace.event;

import com.ali.ha.fulltrace.ByteUtils;
import com.ali.ha.fulltrace.IReportRawByteEvent;
import com.ali.ha.fulltrace.ProtocolConstants;
import com.ali.ha.fulltrace.TimeUtils;

/* JADX INFO: loaded from: classes.dex */
public class OpenAppFromURL implements IReportRawByteEvent {
    public long time = TimeUtils.currentTimeMillis();
    public String url;

    @Override // com.ali.ha.fulltrace.IReportRawByteEvent
    public byte[] getBody() {
        String str = this.url;
        if (str == null || str.length() == 0) {
            return ByteUtils.int2Bytes(0);
        }
        byte[] bytes = this.url.getBytes();
        return ByteUtils.merge(ByteUtils.int2Bytes(bytes.length), bytes);
    }

    @Override // com.ali.ha.fulltrace.IReportEvent
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.ha.fulltrace.IReportEvent
    public short getType() {
        return ProtocolConstants.EVENT_OPEN_APP_FROM_URL;
    }
}
