package com.ali.telescope.internal.plugins.onlinemonitor;

import com.ali.ha.fulltrace.upload.UploadManager;
import com.ali.telescope.base.report.IReportRawByteBean;
import com.ali.telescope.internal.report.ProtocolConstants;
import com.ali.telescope.util.b;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class OnlineBlockOrCloseGuard implements IReportRawByteBean {
    public Map<String, String> dimensionValues;
    public Map<String, Double> measureValues;
    public long time;

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_ONLINE_BLOCK_OR_CLOSE_GUARD;
    }

    @Override // com.ali.telescope.base.report.IReportRawByteBean
    public byte[] getBody() {
        Map<String, String> map = this.dimensionValues;
        if (map == null || this.measureValues == null) {
            return null;
        }
        return b.a(OnlineHelper.getDimension(map.get("activityName")), OnlineHelper.getDimension(this.dimensionValues.get("threadName")), OnlineHelper.getDimension(this.dimensionValues.get("typeString")), OnlineHelper.getDimension(this.dimensionValues.get("stacks")), OnlineHelper.getMeasure(this.measureValues.get("type")), OnlineHelper.getMeasure(this.measureValues.get(UploadManager.SP.KEY_SIZE)));
    }
}
