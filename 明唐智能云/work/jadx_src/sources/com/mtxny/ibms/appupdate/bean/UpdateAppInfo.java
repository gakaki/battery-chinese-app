package com.mtxny.ibms.appupdate.bean;

/* JADX INFO: loaded from: classes2.dex */
public class UpdateAppInfo {
    public UpdateInfo data;
    public Integer error_code;
    public String error_msg;

    public static class UpdateInfo {
        public String appname;
        public String lastForce;
        public String serverFlag;
        public String serverVersion;
        public String updateurl;
        public String upgradeinfo;

        public String getAppname() {
            return this.appname;
        }

        public void setAppname(String str) {
            this.appname = str;
        }

        public String getServerVersion() {
            return this.serverVersion;
        }

        public void setServerVersion(String str) {
            this.serverVersion = str;
        }

        public String getServerFlag() {
            return this.serverFlag;
        }

        public void setServerFlag(String str) {
            this.serverFlag = str;
        }

        public String getLastForce() {
            return this.lastForce;
        }

        public void setLastForce(String str) {
            this.lastForce = str;
        }

        public String getUpdateurl() {
            return this.updateurl;
        }

        public void setUpdateurl(String str) {
            this.updateurl = str;
        }

        public String getUpgradeinfo() {
            return this.upgradeinfo;
        }

        public void setUpgradeinfo(String str) {
            this.upgradeinfo = str;
        }
    }

    public UpdateInfo getData() {
        return this.data;
    }

    public void setData(UpdateInfo updateInfo) {
        this.data = updateInfo;
    }

    public Integer getError_code() {
        return this.error_code;
    }

    public void setError_code(Integer num) {
        this.error_code = num;
    }

    public String getError_msg() {
        return this.error_msg;
    }

    public void setError_msg(String str) {
        this.error_msg = str;
    }
}
