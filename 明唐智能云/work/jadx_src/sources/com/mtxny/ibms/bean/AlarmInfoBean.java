package com.mtxny.ibms.bean;

import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class AlarmInfoBean {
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
            private String content;
            private String createtime;
            private String device_id;
            private String device_number;
            private String id;
            private String imei;
            private String name;
            private String number;
            private int status;
            private String title;
            private String type;

            public String getId() {
                return this.id;
            }

            public void setId(String str) {
                this.id = str;
            }

            public String getType() {
                return this.type;
            }

            public void setType(String str) {
                this.type = str;
            }

            public String getDevice_id() {
                return this.device_id;
            }

            public void setDevice_id(String str) {
                this.device_id = str;
            }

            public String getNumber() {
                return this.number;
            }

            public void setNumber(String str) {
                this.number = str;
            }

            public int getStatus() {
                return this.status;
            }

            public void setStatus(int i) {
                this.status = i;
            }

            public String getCreatetime() {
                return this.createtime;
            }

            public void setCreatetime(String str) {
                this.createtime = str;
            }

            public String getContent() {
                return this.content;
            }

            public void setContent(String str) {
                this.content = str;
            }

            public String getDevice_number() {
                return this.device_number;
            }

            public void setDevice_number(String str) {
                this.device_number = str;
            }

            public String getName() {
                return this.name;
            }

            public void setName(String str) {
                this.name = str;
            }

            public String getImei() {
                return this.imei;
            }

            public void setImei(String str) {
                this.imei = str;
            }

            public String getTitle() {
                return this.title;
            }

            public void setTitle(String str) {
                this.title = str;
            }
        }
    }
}
