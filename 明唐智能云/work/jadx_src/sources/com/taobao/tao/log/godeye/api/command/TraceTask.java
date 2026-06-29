package com.taobao.tao.log.godeye.api.command;

import com.heytap.mcssdk.constant.a;
import com.taobao.android.tlog.protocol.OpCode;
import com.taobao.android.tlog.protocol.model.CommandInfo;
import com.taobao.android.tlog.protocol.model.GodeyeInfo;
import com.taobao.android.tlog.protocol.model.joint.point.JointPoint;
import com.taobao.android.tlog.protocol.model.request.HeapDumpRequest;
import com.taobao.android.tlog.protocol.model.request.MethodTraceRequest;
import com.taobao.tao.log.TLogInitializer;
import com.taobao.tao.log.monitor.TLogStage;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public class TraceTask implements Serializable {
    private static final long defaultAllocMemoryLevel = 104857600;
    private static final double defaultThreshold = 0.6d;
    public Long allocMemoryLevel;
    public Boolean allowForeground;
    public String filePath;
    public String opCode;
    public String progress;
    public String requestId;
    public Long samplingInterval;
    public String sequence;
    public JointPoint start;
    public JointPoint stop;
    public Double threshold;
    public String uploadId;
    public Integer numTrys = 0;
    public Integer bufferSize = 0;
    public Integer maxTrys = 3;

    public void toTraceTask(GodeyeInfo godeyeInfo) {
        CommandInfo commandInfo = godeyeInfo.commandInfo;
        if (commandInfo == null) {
            return;
        }
        this.opCode = godeyeInfo.commandInfo.opCode;
        this.requestId = godeyeInfo.commandInfo.requestId;
        this.uploadId = godeyeInfo.uploadId;
        if (commandInfo.opCode.equals(OpCode.METHOD_TRACE_DUMP)) {
            MethodTraceRequest methodTraceRequest = new MethodTraceRequest();
            try {
                methodTraceRequest.parse(commandInfo.data, commandInfo);
            } catch (Exception e) {
                e.printStackTrace();
                TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_HANDLE, "TLOG.TraceTask", e);
            }
            if (methodTraceRequest.start != null) {
                this.start = methodTraceRequest.start;
            }
            if (methodTraceRequest.stop != null) {
                this.stop = methodTraceRequest.stop;
            }
            this.sequence = godeyeInfo.commandInfo.requestId;
            this.numTrys = 0;
            if (methodTraceRequest.maxTrys != null) {
                this.maxTrys = methodTraceRequest.maxTrys;
            } else {
                this.maxTrys = 0;
            }
            if (methodTraceRequest.samplingInterval != null) {
                this.samplingInterval = methodTraceRequest.samplingInterval;
            }
            this.numTrys = 0;
            if (this.maxTrys.intValue() == 0) {
                this.maxTrys = 3;
            }
            this.filePath = godeyeInfo.filePath;
            if (godeyeInfo.progress != null) {
                this.progress = godeyeInfo.progress;
            }
            if (this.progress == null) {
                this.progress = TraceProgress.NOT_STARTED.name();
            }
            if (godeyeInfo.bufferSize != null) {
                this.bufferSize = godeyeInfo.bufferSize;
            }
            if (this.bufferSize.intValue() == 0) {
                this.bufferSize = 4194304;
            }
            if (this.samplingInterval == null) {
                this.samplingInterval = Long.valueOf(a.q);
                return;
            }
            return;
        }
        if (commandInfo.opCode.equals(OpCode.HEAP_DUMP)) {
            HeapDumpRequest heapDumpRequest = new HeapDumpRequest();
            try {
                heapDumpRequest.parse(commandInfo.data, commandInfo);
            } catch (Exception e2) {
                e2.printStackTrace();
                TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_HANDLE, "TLOG.TraceTask", e2);
            }
            if (heapDumpRequest.start != null) {
                this.start = heapDumpRequest.start;
            }
            if (heapDumpRequest.heapSizeThreshold != null) {
                this.threshold = Double.valueOf(r6.intValue());
            } else {
                this.threshold = Double.valueOf(0.6d);
            }
            this.allocMemoryLevel = Long.valueOf(defaultAllocMemoryLevel);
        }
    }

    public boolean isEmptyTask() {
        return this.start == null;
    }

    public TraceProgress getProgress() {
        return TraceProgress.fromName(this.progress);
    }
}
