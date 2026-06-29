package com.autonavi.aps.amapapi.restruct;

import android.net.wifi.WifiInfo;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.h */
/* JADX INFO: compiled from: SystemApiWrapper.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1064h {
    /* JADX INFO: renamed from: a */
    public static String m4417a(WifiInfo wifiInfo) {
        if (wifiInfo == null) {
            return null;
        }
        return wifiInfo.getBSSID();
    }

    /* JADX INFO: renamed from: b */
    public static String m4418b(WifiInfo wifiInfo) {
        if (wifiInfo == null) {
            return null;
        }
        return wifiInfo.getSSID();
    }

    /* JADX INFO: renamed from: c */
    public static int m4419c(WifiInfo wifiInfo) {
        if (wifiInfo == null) {
            return -1;
        }
        return wifiInfo.getRssi();
    }
}
