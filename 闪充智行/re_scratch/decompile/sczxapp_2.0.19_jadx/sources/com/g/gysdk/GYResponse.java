package com.g.gysdk;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public class GYResponse implements Serializable {
    private final String a;
    private final int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f411c;
    private String d;

    public GYResponse(GYResponse gYResponse, int i) {
        this.a = gYResponse.a;
        this.f411c = gYResponse.f411c;
        this.d = gYResponse.d;
        this.b = i;
    }

    public GYResponse(String str, int i, String str2, String str3) {
        this.a = str;
        this.b = i;
        this.f411c = str2;
        this.d = str3;
    }

    protected void a(String str) {
        this.d = str;
    }

    public int getCode() {
        return this.b;
    }

    public String getGyuid() {
        return this.a;
    }

    public String getMsg() {
        return this.d;
    }

    public String getOperator() {
        return this.f411c;
    }

    public boolean isSuccess() {
        return this.b == GyCode.SUCCESS.value;
    }

    public String toString() {
        return "GYResponse{gyuid='" + this.a + "', success=" + isSuccess() + ", code=" + this.b + ", operator='" + this.f411c + "', msg='" + this.d + "'}";
    }
}
