package com.mtxny.ibms.bean;

import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ElectronicFenceBean {
    private String code;
    private DataBean data;
    private String message;
    private String result;

    public static class DataBean {
        private Object address;
        private String now_user_id;
        private List<RowItem> rows;

        public static class RowItem {
            private List<LatLnt> coordinate_set;
            private String id;
            private int isapp;
            private String number;
            private String user_id;

            public static class LatLnt {
                private String lat;
                private String lng;

                public String getLat() {
                    return this.lat;
                }

                public void setLat(String str) {
                    this.lat = str;
                }

                public String getLng() {
                    return this.lng;
                }

                public void setLng(String str) {
                    this.lng = str;
                }
            }

            public int getIsapp() {
                return this.isapp;
            }

            public void setIsapp(int i) {
                this.isapp = i;
            }

            public String getUser_id() {
                return this.user_id;
            }

            public void setUser_id(String str) {
                this.user_id = str;
            }

            public String getId() {
                return this.id;
            }

            public void setId(String str) {
                this.id = str;
            }

            public String getNumber() {
                return this.number;
            }

            public void setNumber(String str) {
                this.number = str;
            }

            public List<LatLnt> getCoordinate_set() {
                return this.coordinate_set;
            }

            public void setCoordinate_set(List<LatLnt> list) {
                this.coordinate_set = list;
            }
        }

        public String getNow_user_id() {
            return this.now_user_id;
        }

        public void setNow_user_id(String str) {
            this.now_user_id = str;
        }

        public Object getAddress() {
            return this.address;
        }

        public void setAddress(Object obj) {
            this.address = obj;
        }

        public List<RowItem> getRows() {
            return this.rows;
        }

        public void setRows(List<RowItem> list) {
            this.rows = list;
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
