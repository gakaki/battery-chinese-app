package com.ali.telescope.internal.plugins.systemcompoment;

import com.ali.telescope.base.report.IReportStringBean;
import com.ali.telescope.internal.report.ProtocolConstants;
import org.json.JSONObject;

/* JADX INFO: compiled from: SystemComponentReportBean.java */
/* JADX INFO: loaded from: classes.dex */
public class i implements IReportStringBean {
    private JSONObject d;
    private String h;
    private long time;

    public i(long j, String str, int i, int i2, JSONObject jSONObject, int i3) {
        int i4;
        this.time = j;
        if (i == g.av) {
            i4 = 1;
        } else if (i == g.aA) {
            i4 = 2;
        } else if (i == g.aw) {
            i4 = 3;
        } else if (i == g.ax) {
            i4 = 4;
        } else if (i == g.ay) {
            i4 = 5;
        } else if (i == g.az) {
            i4 = 6;
        } else if (i == g.aB) {
            i4 = 7;
        } else if (i == g.aC || i == g.aI) {
            i4 = 8;
        } else if (i == g.aD) {
            i4 = 9;
        } else if (i == g.aE) {
            i4 = 10;
        } else if (i == g.aF) {
            i4 = 11;
        } else if (i == g.aG) {
            i4 = 12;
        } else if (i == g.aH) {
            i4 = 13;
        } else {
            i4 = i == g.aJ ? 14 : 0;
        }
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put("time", j);
            jSONObject2.put("class_name", str);
            jSONObject2.put("call_type", i4);
            jSONObject2.put("time_cost", i2);
            if (i3 != 0) {
                jSONObject2.put("sample_times", i3);
            }
            if (jSONObject != null) {
                jSONObject2.put("method_trace", jSONObject);
            }
        } catch (Exception unused) {
        }
        this.d = jSONObject2;
        this.h = jSONObject2.toString();
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public long getTime() {
        return this.time;
    }

    @Override // com.ali.telescope.base.report.IReportBean
    public short getType() {
        return ProtocolConstants.EVENT_COMPONENT_TRACE;
    }

    @Override // com.ali.telescope.base.report.IReportStringBean
    public String getBody() {
        return this.h;
    }

    public JSONObject a() {
        return this.d;
    }
}
