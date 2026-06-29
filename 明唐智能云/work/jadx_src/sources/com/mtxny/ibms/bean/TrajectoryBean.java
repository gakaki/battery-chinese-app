package com.mtxny.ibms.bean;

import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class TrajectoryBean {
    private String code;
    private TrajectoryData data;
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

    public TrajectoryData getData() {
        return this.data;
    }

    public void setData(TrajectoryData trajectoryData) {
        this.data = trajectoryData;
    }

    public class TrajectoryData {
        private List<TrajectoryDataData> data;
        private String end_time;
        private String start_time;
        private String sumTrade;
        private String sumTrade1;

        public TrajectoryData() {
        }

        public String getSumTrade() {
            return this.sumTrade;
        }

        public String getSumTrade1() {
            return this.sumTrade1;
        }

        public String getStart_time() {
            return this.start_time;
        }

        public String getEnd_time() {
            return this.end_time;
        }

        public List<TrajectoryDataData> getData() {
            return this.data;
        }

        public void setData(List<TrajectoryDataData> list) {
            this.data = list;
        }
    }

    public class TrajectoryDataData {
        private String createtime;
        private String distance;
        private String endtime;
        private String id;
        private String imei;
        private double lat;
        private double lng;
        private String name;
        private String number;
        private String speed;
        private String trade;

        public TrajectoryDataData() {
        }

        public String getSpeed() {
            return this.speed;
        }

        public void setSpeed(String str) {
            this.speed = str;
        }

        public void setId(String str) {
            this.id = str;
        }

        public String getId() {
            return this.id;
        }

        public void setNumber(String str) {
            this.number = str;
        }

        public String getNumber() {
            return this.number;
        }

        public void setName(String str) {
            this.name = str;
        }

        public String getName() {
            return this.name;
        }

        public void setImei(String str) {
            this.imei = str;
        }

        public String getImei() {
            return this.imei;
        }

        public double getLat() {
            return this.lat;
        }

        public void setLat(double d) {
            this.lat = d;
        }

        public double getLng() {
            return this.lng;
        }

        public void setLng(double d) {
            this.lng = d;
        }

        public void setCreatetime(String str) {
            this.createtime = str;
        }

        public String getCreatetime() {
            return this.createtime;
        }

        public void setEndtime(String str) {
            this.endtime = str;
        }

        public String getEndtime() {
            return this.endtime;
        }

        public String getDistance() {
            return this.distance;
        }
    }
}
