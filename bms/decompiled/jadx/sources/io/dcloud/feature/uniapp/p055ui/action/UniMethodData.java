package io.dcloud.feature.uniapp.p055ui.action;

import com.alibaba.fastjson.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class UniMethodData {
    JSONArray args;
    String method;

    public UniMethodData(String str, JSONArray jSONArray) {
        this.method = str;
        this.args = jSONArray;
    }

    public JSONArray getArgs() {
        return this.args;
    }

    public String getMethod() {
        return this.method;
    }
}
