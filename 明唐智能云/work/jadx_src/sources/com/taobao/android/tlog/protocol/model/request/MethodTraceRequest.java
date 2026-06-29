package com.taobao.android.tlog.protocol.model.request;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.alibaba.sdk.android.oss.common.RequestParameters;
import com.taobao.android.tlog.protocol.model.CommandInfo;
import com.taobao.android.tlog.protocol.model.joint.point.JointPoint;
import com.taobao.android.tlog.protocol.model.reply.ParseHelper;

/* JADX INFO: loaded from: classes2.dex */
public class MethodTraceRequest {
    private String TAG = "TLOG.Protocol.MethodTraceRequest";
    public Integer maxTrys;
    public Long samplingInterval;
    public JointPoint start;
    public JointPoint stop;
    public String uploadId;
    public Boolean useMmap;

    public void parse(JSON json, CommandInfo commandInfo) throws Exception {
        JointPoint jointPointJointPointParse;
        JointPoint jointPointJointPointParse2;
        JSONObject jSONObject = (JSONObject) json;
        if (jSONObject.containsKey("samplingInterval")) {
            this.samplingInterval = jSONObject.getLong("samplingInterval");
        }
        if (jSONObject.containsKey("maxTrys")) {
            this.maxTrys = jSONObject.getInteger("maxTrys");
        }
        if (jSONObject.containsKey("useMmap")) {
            this.useMmap = jSONObject.getBoolean("useMmap");
        }
        if (jSONObject.containsKey(RequestParameters.UPLOAD_ID)) {
            this.uploadId = jSONObject.getString(RequestParameters.UPLOAD_ID);
        }
        String string = null;
        if (jSONObject.containsKey("start")) {
            JSONObject jSONObject2 = jSONObject.getJSONObject("start");
            String string2 = (jSONObject2 == null || !jSONObject2.containsKey("type")) ? null : jSONObject2.getString("type");
            if (string2 != null && (jointPointJointPointParse2 = ParseHelper.jointPointParse(string2, jSONObject2)) != null) {
                jointPointJointPointParse2.type = string2;
                this.start = jointPointJointPointParse2;
            }
        }
        if (jSONObject.containsKey("stop")) {
            JSONObject jSONObject3 = jSONObject.getJSONObject("stop");
            if (jSONObject3 != null && jSONObject3.containsKey("type")) {
                string = jSONObject3.getString("type");
            }
            if (string == null || (jointPointJointPointParse = ParseHelper.jointPointParse(string, jSONObject3)) == null) {
                return;
            }
            jointPointJointPointParse.type = string;
            this.stop = jointPointJointPointParse;
        }
    }
}
