package com.mtxny.ibms.bean;

import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class MileageBean {
    private String code;
    private MileageData data;
    private String message;
    private String result;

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

    public MileageData getData() {
        return this.data;
    }

    public void setData(MileageData mileageData) {
        this.data = mileageData;
    }

    public String getMessage() {
        return this.message;
    }

    public void setMessage(String str) {
        this.message = str;
    }

    public class MileageData {
        private List<MileageDataData> data;
        private String total;

        public MileageData() {
        }

        public String getTotal() {
            return this.total;
        }

        public void setTotal(String str) {
            this.total = str;
        }

        public List<MileageDataData> getData() {
            return this.data;
        }

        public void setData(List<MileageDataData> list) {
            this.data = list;
        }
    }

    public class MileageDataData {
        private String day;
        private String endMileage;
        private String startMileage;
        private float todayMileage;

        public MileageDataData() {
        }

        public float getTodayMileage() {
            return this.todayMileage;
        }

        public void setTodayMileage(float f) {
            this.todayMileage = f;
        }

        public String getEndMileage() {
            return this.endMileage;
        }

        public void setEndMileage(String str) {
            this.endMileage = str;
        }

        public String getStartMileage() {
            return this.startMileage;
        }

        public void setStartMileage(String str) {
            this.startMileage = str;
        }

        public String getDay() {
            return this.day;
        }

        public void setDay(String str) {
            this.day = str;
        }
    }
}
