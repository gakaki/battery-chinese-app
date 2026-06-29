package com.autonavi.base.amap.mapcore;

import com.huawei.hms.support.hianalytics.HiAnalyticsConstant;

/* JADX INFO: loaded from: classes.dex */
public class LinkInfo {
    private int state = 0;
    private int time = 0;
    private int length = 0;

    public int getState() {
        return this.state;
    }

    public void setState(int i) {
        this.state = i;
    }

    public int getTime() {
        return this.time;
    }

    public void setTime(int i) {
        this.time = i;
    }

    public int getLength() {
        return this.length;
    }

    public void setLength(int i) {
        this.length = i;
    }

    public String toString() {
        return "状态：" + this.state + HiAnalyticsConstant.REPORT_VAL_SEPARATOR + "时间：" + this.time + HiAnalyticsConstant.REPORT_VAL_SEPARATOR + "长度：" + this.length;
    }
}
