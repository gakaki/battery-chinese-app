package com.mtxny.ibms.bean;

/* JADX INFO: loaded from: classes2.dex */
public class LoginBean {
    private String code;
    private DataBean data;
    private String message;
    private String result;

    public static class DataBean {
        private int company_id;
        private int login_identity;
        private String phone;
        private String sid;
        private String userkey;

        public String getSid() {
            return this.sid;
        }

        public void setSid(String str) {
            this.sid = str;
        }

        public String getUserkey() {
            return this.userkey;
        }

        public void setUserkey(String str) {
            this.userkey = str;
        }

        public int getLogin_identity() {
            return this.login_identity;
        }

        public void setLogin_identity(int i) {
            this.login_identity = i;
        }

        public int getCompany_id() {
            return this.company_id;
        }

        public String getPhone() {
            return this.phone;
        }

        public void setPhone(String str) {
            this.phone = str;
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
