package com.mtxny.ibms.bean;

/* JADX INFO: loaded from: classes2.dex */
public class VersionBean {
    private String code;
    private DataBean data;
    private String message;
    private String result;

    public static class DataBean {

        /* JADX INFO: renamed from: android, reason: collision with root package name */
        private String f1486android;
        private String id;
        private String ios;
        private String isdel;
        private String note;
        private String version;

        public String getId() {
            return this.id;
        }

        public void setId(String str) {
            this.id = str;
        }

        public String getVersion() {
            return this.version;
        }

        public void setVersion(String str) {
            this.version = str;
        }

        public String getAndroid() {
            return this.f1486android;
        }

        public void setAndroid(String str) {
            this.f1486android = str;
        }

        public String getIos() {
            return this.ios;
        }

        public void setIos(String str) {
            this.ios = str;
        }

        public String getNote() {
            return this.note;
        }

        public void setNote(String str) {
            this.note = str;
        }

        public String getIsdel() {
            return this.isdel;
        }

        public void setIsdel(String str) {
            this.isdel = str;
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
