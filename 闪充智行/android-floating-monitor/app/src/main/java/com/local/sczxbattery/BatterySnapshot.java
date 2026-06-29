package com.local.sczxbattery;

final class BatterySnapshot {
    String batteryCode = "";
    String bmsSn = "";
    Double soc;
    String status = "";
    Double remainingRange;
    Double totalV;
    Double currentA;
    Double maxT;
    Double minV;
    Double maxV;
    Double soh;
    Double cycles;
    Double rssi;
    Double vcellMaxVolDiff;
    Double lat;
    Double lng;
    String uploadTime = "";

    String socText() {
        return soc == null ? "--%" : Math.round(soc) + "%";
    }

    String detailText() {
        return safe(status) + "  续航 " + format(remainingRange, 1, "km")
                + "\n压差 " + format(vcellMaxVolDiff, 3, "V")
                + "  温度 " + format(maxT, 0, "℃");
    }

    boolean hasTelemetry() {
        return soc != null
                || remainingRange != null
                || totalV != null
                || currentA != null
                || lat != null
                || lng != null;
    }

    static String safe(String value) {
        return value == null || value.isEmpty() ? "--" : value;
    }

    static String format(Double value, int digits, String suffix) {
        if (value == null) return "--";
        return String.format("%." + digits + "f%s", value, suffix);
    }
}
