package com.mtxny.ibms.bean;

import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class RepairsInfoBean {
    private String code;
    private DataBean data;
    private String message;
    private String result;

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

    public static class DataBean {
        private List<ItemBean> rows;
        private int total;

        public int getTotal() {
            return this.total;
        }

        public void setTotal(int i) {
            this.total = i;
        }

        public List<ItemBean> getRows() {
            return this.rows;
        }

        public void setRows(List<ItemBean> list) {
            this.rows = list;
        }

        public static class ItemBean {
            private String device_imei;
            private String device_no;
            private String device_title;
            private int device_type;
            private String device_type_title;
            private String id;
            private String repair_remark;
            private String report_content;
            private String report_user;
            private String report_user_type;
            private String status_title;
            private int status_value;

            public String getId() {
                return this.id;
            }

            public void setId(String str) {
                this.id = str;
            }

            public String getDevice_no() {
                return this.device_no;
            }

            public void setDevice_no(String str) {
                this.device_no = str;
            }

            public String getDevice_title() {
                return this.device_title;
            }

            public void setDevice_title(String str) {
                this.device_title = str;
            }

            public String getDevice_type_title() {
                return this.device_type_title;
            }

            public void setDevice_type_title(String str) {
                this.device_type_title = str;
            }

            public int getDevice_type() {
                return this.device_type;
            }

            public void setDevice_type(int i) {
                this.device_type = i;
            }

            public String getDevice_imei() {
                return this.device_imei;
            }

            public void setDevice_imei(String str) {
                this.device_imei = str;
            }

            public String getStatus_title() {
                return this.status_title;
            }

            public void setStatus_title(String str) {
                this.status_title = str;
            }

            public int getStatus_value() {
                return this.status_value;
            }

            public void setStatus_value(int i) {
                this.status_value = i;
            }

            public String getReport_user_type() {
                return this.report_user_type;
            }

            public void setReport_user_type(String str) {
                this.report_user_type = str;
            }

            public String getReport_user() {
                return this.report_user;
            }

            public void setReport_user(String str) {
                this.report_user = str;
            }

            public String getReport_content() {
                return this.report_content;
            }

            public void setReport_content(String str) {
                this.report_content = str;
            }

            public String getRepair_remark() {
                return this.repair_remark;
            }

            public void setRepair_remark(String str) {
                this.repair_remark = str;
            }
        }
    }
}
