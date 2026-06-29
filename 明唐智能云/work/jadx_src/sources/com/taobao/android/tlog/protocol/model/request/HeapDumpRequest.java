package com.taobao.android.tlog.protocol.model.request;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.alibaba.sdk.android.oss.common.RequestParameters;
import com.taobao.android.tlog.protocol.model.CommandInfo;
import com.taobao.android.tlog.protocol.model.joint.point.JointPoint;
import com.taobao.android.tlog.protocol.model.reply.ParseHelper;

/* JADX INFO: loaded from: classes2.dex */
public class HeapDumpRequest {
    private String TAG = "TLOG.Protocol.LogUploadRequest";
    public Boolean allowForeground;
    public Integer heapSizeThreshold;
    public JointPoint start;
    public String uploadId;

    public void parse(JSON json, CommandInfo commandInfo) throws Exception {
        JointPoint jointPointJointPointParse;
        JSONObject jSONObject = (JSONObject) json;
        if (jSONObject.containsKey("allowForeground")) {
            this.allowForeground = jSONObject.getBoolean("allowForeground");
        }
        if (jSONObject.containsKey("heapSizeThreshold")) {
            this.heapSizeThreshold = jSONObject.getInteger("heapSizeThreshold");
        }
        if (jSONObject.containsKey(RequestParameters.UPLOAD_ID)) {
            this.uploadId = jSONObject.getString(RequestParameters.UPLOAD_ID);
        }
        if (jSONObject.containsKey(RequestParameters.UPLOAD_ID)) {
            this.uploadId = jSONObject.getString(RequestParameters.UPLOAD_ID);
        }
        if (jSONObject.containsKey("start")) {
            JSONObject jSONObject2 = jSONObject.getJSONObject("start");
            String string = null;
            if (jSONObject2 != null && jSONObject2.containsKey("type")) {
                string = jSONObject2.getString("type");
            }
            if (string == null || (jointPointJointPointParse = ParseHelper.jointPointParse(string, jSONObject2)) == null) {
                return;
            }
            jointPointJointPointParse.type = string;
            this.start = jointPointJointPointParse;
        }
    }
}
