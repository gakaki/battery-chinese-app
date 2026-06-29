package com.mtxny.ibms.bean;

/* JADX INFO: loaded from: classes2.dex */
public class ListCountBean {
    private String code;
    private DataBean data;
    private String message;
    private String result;

    public static class DataBean {
        private String all;
        private String expire;
        private String initail;
        private String offline;
        private String online;

        public String getAll() {
            return this.all;
        }

        public void setAll(String str) {
            this.all = str;
        }

        public String getOnline() {
            return this.online;
        }

        public void setOnline(String str) {
            this.online = str;
        }

        public String getOffline() {
            return this.offline;
        }

        public void setOffline(String str) {
            this.offline = str;
        }

        public String getExpire() {
            return this.expire;
        }

        public void setExpire(String str) {
            this.expire = str;
        }

        public String getInitail() {
            return this.initail;
        }

        public void setInitail(String str) {
            this.initail = str;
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
