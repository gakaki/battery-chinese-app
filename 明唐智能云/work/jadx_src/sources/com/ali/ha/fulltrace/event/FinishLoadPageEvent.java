package com.ali.ha.fulltrace.event;

import com.ali.ha.fulltrace.ByteUtils;
import com.ali.ha.fulltrace.IReportRawByteEvent;
import com.ali.ha.fulltrace.ProtocolConstants;
import com.ali.ha.fulltrace.TimeUtils;

/* JADX INFO: loaded from: classes.dex */
public class FinishLoadPageEvent implements IReportRawByteEvent {
    public float cpuUsageOfApp;
    public float cpuUsageOfDevice;
    public float duration;
    public float freeMemory;
    public String pageName;
    public float residentMemory;
    public long time = TimeUtils.currentTimeMillis();
    public float virtualMemory;

    @Override // com.ali.ha.fulltrace.IReportRawByteEvent
    public byte[] getBody() {
        String str = this.pageName;
        int length = str == null ? 0 : str.length();
        String str2 = this.pageName;
        return ByteUtils.merge(ByteUtils.int2Bytes(length), str2 == null ? new byte[0] : str2.getBytes(), ByteUtils.floatToBytes(this.duration), ByteUtils.floatToBytes(this.freeMemory), ByteUtils.floatToBytes(this.residentMemory), ByteUtils.floatToBytes(this.virtualMemory), ByteUtils.floatToBytes(this.cpuUsageOfApp), ByteUtils.floatToBytes(this.cpuUsageOfDevice));
    }

    @Override // com.ali.ha.fulltrace.IReportEvent
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.ha.fulltrace.IReportEvent
    public short getType() {
        return ProtocolConstants.EVENT_FINISH_LOAD_PAGE;
    }
}
