package com.mtxny.ibms.bean;

/* JADX INFO: loaded from: classes2.dex */
public class DeviceInfoBean {
    private String code;
    private DeviceInfoData data;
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

    public DeviceInfoData getData() {
        return this.data;
    }

    public void setData(DeviceInfoData deviceInfoData) {
        this.data = deviceInfoData;
    }

    public class DeviceInfoData {
        private String accState;
        private String active_time;
        private String app_show_soc;
        private String area;
        private String chCur;
        private String dChCur;
        private String deviceType;
        private String exit_time;
        private String expire;
        private String gnss;
        private String iccid;
        private String id;
        private String imei;
        private String is_soft;
        private String lat;
        private String live;
        private String lng;
        private String locateType;
        private String locatetime;
        private String model;
        private String name;
        private String number;
        private String rssi;
        private String soc;
        private String status_title;
        private String theftState;
        private String volt;
        private String workState;

        public DeviceInfoData() {
        }

        public String getAccState() {
            return this.accState;
        }

        public void setAcc(String str) {
            this.accState = str;
        }

        public void setId(String str) {
            this.id = str;
        }

        public String getId() {
            return this.id;
        }

        public void setName(String str) {
            this.name = str;
        }

        public String getName() {
            return this.name;
        }

        public void setNumber(String str) {
            this.number = str;
        }

        public String getNumber() {
            return this.number;
        }

        public void setRssi(String str) {
            this.rssi = str;
        }

        public String getRssi() {
            return this.rssi;
        }

        public void setLocatetime(String str) {
            this.locatetime = str;
        }

        public String getLocatetime() {
            return this.locatetime;
        }

        public void setGnss(String str) {
            this.gnss = str;
        }

        public String getGnss() {
            return this.gnss;
        }

        public void setImei(String str) {
            this.imei = str;
        }

        public String getImei() {
            return this.imei;
        }

        public void setExpire(String str) {
            this.expire = str;
        }

        public String getExpire() {
            return this.expire;
        }

        public void setActive_time(String str) {
            this.active_time = str;
        }

        public String getActive_time() {
            return this.active_time;
        }

        public void setExit_time(String str) {
            this.exit_time = str;
        }

        public String getExit_time() {
            return this.exit_time;
        }

        public void setLive(String str) {
            this.live = str;
        }

        public String getLive() {
            return this.live;
        }

        public void setLat(String str) {
            this.lat = str;
        }

        public String getLat() {
            return this.lat;
        }

        public void setLng(String str) {
            this.lng = str;
        }

        public String getLng() {
            return this.lng;
        }

        public void setDeviceType(String str) {
            this.deviceType = str;
        }

        public String getDeviceType() {
            return this.deviceType;
        }

        public void setTheftState(String str) {
            this.theftState = str;
        }

        public String getTheftState() {
            return this.theftState;
        }

        public void setModel(String str) {
            this.model = str;
        }

        public String getModel() {
            return this.model;
        }

        public void setArea(String str) {
            this.area = str;
        }

        public String getArea() {
            return this.area;
        }

        public void setIccid(String str) {
            this.iccid = str;
        }

        public String getIccid() {
            return this.iccid;
        }

        public void setVolt(String str) {
            this.volt = str;
        }

        public String getVolt() {
            return this.volt;
        }

        public void setLocateType(String str) {
            this.locateType = str;
        }

        public String getLocateType() {
            return this.locateType;
        }

        public void setStatus_title(String str) {
            this.status_title = str;
        }

        public String getStatus_title() {
            return this.status_title;
        }

        public String getIs_soft() {
            return this.is_soft;
        }

        public String getChCur() {
            return this.chCur;
        }

        public String getdChCur() {
            return this.dChCur;
        }

        public String getWorkState() {
            return this.workState;
        }

        public String getSoc() {
            return this.soc;
        }

        public String getApp_show_soc() {
            return this.app_show_soc;
        }
    }
}
