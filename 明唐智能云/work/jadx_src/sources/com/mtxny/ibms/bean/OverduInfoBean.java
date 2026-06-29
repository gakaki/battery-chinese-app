package com.mtxny.ibms.bean;

/* JADX INFO: loaded from: classes2.dex */
public class OverduInfoBean {
    private String code;
    private DataBean data;
    private String message;
    private String result;

    public static class DataBean {
        private String over;
        private String popFlag;
        private String total;

        public String getTotal() {
            return this.total;
        }

        public String getPopFlag() {
            return this.popFlag;
        }

        public String getOver() {
            return this.over;
        }
    }

    public String getMessage() {
        return this.message;
    }

    public String getCode() {
        return this.code;
    }

    public String getResult() {
        return this.result;
    }

    public DataBean getData() {
        return this.data;
    }
}
