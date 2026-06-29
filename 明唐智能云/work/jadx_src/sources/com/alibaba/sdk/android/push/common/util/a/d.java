package com.alibaba.sdk.android.push.common.util.a;

import com.amap.api.services.core.AMapException;

/* JADX INFO: loaded from: classes.dex */
public enum d {
    UNKNOWN_TYPE(0, "unknown"),
    CONFIG(100, "config"),
    BIND_ACCOUNT(105, "Bind account"),
    UNBIND_ACCOUNT(106, "Unbind account"),
    BIND_TAG_TO_DEVICE(101, "Bind tag to device"),
    BIND_TAG_TO_ACCOUNT(102, "Bind tag to account"),
    BIND_TAG_TO_ALIAS(103, "Bind tag to alias"),
    BIND_ALIAS(104, "Add alias to device"),
    UNBIND_TAG_TO_DEVICE(AMapException.CODE_AMAP_ENGINE_RESPONSE_DATA_ERROR, "Unbind tag from device"),
    UNBIND_TAG_TO_ACCOUNT(AMapException.CODE_AMAP_ENGINE_CONNECT_TIMEOUT, "Unbind tag from account"),
    UNBIND_TAG_TO_ALIAS(AMapException.CODE_AMAP_ENGINE_RETURN_TIMEOUT, "Unbind tag from alias"),
    UNBIND_ALIAS(1104, "Remove alias"),
    LIST_TAGS(AMapException.CODE_AMAP_SERVICE_MISSING_REQUIRED_PARAMS, "List tags of device"),
    LIST_ALIASES(AMapException.CODE_AMAP_SERVICE_ILLEGAL_REQUEST, "List aliases of device"),
    TURN_OFF_PUSH(AMapException.CODE_AMAP_SERVICE_UNKNOWN_ERROR, "Turn off push"),
    TURN_ON_PUSH(1204, "Turn on push"),
    CHECK_PUSH_STATUS(1205, "Check push status"),
    BIND_PHONE_NUMBER(1206, "bind phone number to devices"),
    UNBIND_PHONE_NUMBER(1207, "unbind phone number to devices"),
    ON_APP_START(1208, "on app start");

    public static String u = "VipRequestType";
    private int v;
    private String w;

    d(int i, String str) {
        this.v = i;
        this.w = str;
    }

    public static int b() {
        return 100;
    }

    public int a() {
        return this.v;
    }
}
