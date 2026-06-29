package com.alibaba.sdk.android.push.b;

import com.alibaba.sdk.android.error.ErrorCode;

/* JADX INFO: loaded from: classes.dex */
public class f extends Exception {
    private ErrorCode a;

    public f(ErrorCode errorCode) {
        super(errorCode.toShortString());
        this.a = errorCode;
    }

    public ErrorCode a() {
        return this.a;
    }
}
