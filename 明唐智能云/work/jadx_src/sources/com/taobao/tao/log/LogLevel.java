package com.taobao.tao.log;

import androidx.exifinterface.media.ExifInterface;

/* JADX INFO: loaded from: classes2.dex */
public enum LogLevel {
    ALL("ALL", 0),
    V(ExifInterface.GPS_MEASUREMENT_INTERRUPTED, 0),
    D("D", 1),
    I("I", 2),
    W(ExifInterface.LONGITUDE_WEST, 3),
    E(ExifInterface.LONGITUDE_EAST, 4),
    F("F", 5),
    N("N", 6),
    L("L", 6);

    private int index;
    private String name;

    LogLevel(String str, int i) {
        this.name = str;
        this.index = i;
    }

    public String getName() {
        return this.name;
    }

    protected int getIndex() {
        return this.index;
    }

    protected static String getName(int i) {
        for (LogLevel logLevel : values()) {
            if (logLevel.getIndex() == i) {
                return logLevel.name;
            }
        }
        return null;
    }
}
