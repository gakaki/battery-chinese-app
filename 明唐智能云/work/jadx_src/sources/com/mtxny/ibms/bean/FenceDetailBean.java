package com.mtxny.ibms.bean;

import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class FenceDetailBean {
    private String code;
    private DataBean data;
    private String message;
    private String result;

    public static class DataBean {
        private Object address;
        private List<LatLng> coordinate_set;
        private String number;

        public static class LatLng {
            private String lat;
            private String lng;

            public LatLng(String str, String str2) {
                this.lat = str;
                this.lng = str2;
            }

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

        public String getNumber() {
            return this.number;
        }

        public void setNumber(String str) {
            this.number = str;
        }

        public Object getAddress() {
            return this.address;
        }

        public void setAddress(Object obj) {
            this.address = obj;
        }

        public List<LatLng> getCoordinate_set() {
            return this.coordinate_set;
        }

        public void setCoordinate_set(List<LatLng> list) {
            this.coordinate_set = list;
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
