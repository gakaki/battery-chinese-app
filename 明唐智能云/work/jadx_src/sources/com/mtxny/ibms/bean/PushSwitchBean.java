package com.mtxny.ibms.bean;

/* JADX INFO: loaded from: classes2.dex */
public class PushSwitchBean {
    private String code;
    private DataBean data;
    private String message;
    private String result;

    public static class DataBean {
        private int push_switch;

        public int getPush_switch() {
            return this.push_switch;
        }

        public void setPush_switch(int i) {
            this.push_switch = i;
        }
    }

    public String getMessage() {
        return this.message;
    }

    public void setMessage(String str) {
        this.message = str;
    }

    public String getCode() {
        return this.code;
    }

    public void setCode(String str) {
        this.code = str;
    }

    public String getResult() {
        return this.result;
    }

    public void setResult(String str) {
        this.result = str;
    }

    public DataBean getData() {
        return this.data;
    }

    public void setData(DataBean dataBean) {
        this.data = dataBean;
    }
}
