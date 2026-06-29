package com.mtxny.ibms.bean;

import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ApplistBeanForList {
    private String code;
    private ApplistData data;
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

    public ApplistData getData() {
        return this.data;
    }

    public void setData(ApplistData applistData) {
        this.data = applistData;
    }

    public class ApplistData {
        private List<RowsData> rows;
        private String total;

        public ApplistData() {
        }

        public List<RowsData> getRows() {
            return this.rows;
        }

        public void setRows(List<RowsData> list) {
            this.rows = list;
        }

        public String getTotal() {
            return this.total;
        }

        public void setTotal(String str) {
            this.total = str;
        }
    }

    public class RowsData {
        boolean isCheck;
        private String manufacturer_id;
        private String name;
        private String number;
        private String operator_id;
        private String status;
        private String status_title;
        private String store_id;

        public RowsData() {
        }

        public boolean isCheck() {
            return this.isCheck;
        }

        public void setCheck(boolean z) {
            this.isCheck = z;
        }

        public String getNumber() {
            return this.number;
        }

        public void setNumber(String str) {
            this.number = str;
        }

        public String getName() {
            return this.name;
        }

        public void setName(String str) {
            this.name = str;
        }

        public String getStatus() {
            return this.status;
        }

        public void setStatus(String str) {
            this.status = str;
        }

        public String getStatus_title() {
            return this.status_title;
        }

        public void setStatus_title(String str) {
            this.status_title = str;
        }

        public String getOperator_id() {
            return this.operator_id;
        }

        public String getManufacturer_id() {
            return this.manufacturer_id;
        }

        public String getStore_id() {
            return this.store_id;
        }
    }
}
