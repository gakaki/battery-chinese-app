package com.alibaba.sdk.android.push.common.util.a;

import com.alibaba.sdk.android.error.ErrorCode;

/* JADX INFO: loaded from: classes.dex */
public class a extends Exception {
    private ErrorCode a;

    public a(ErrorCode errorCode) {
        super(errorCode.toShortString());
        this.a = errorCode;
    }

    public ErrorCode a() {
        return this.a;
    }
}
