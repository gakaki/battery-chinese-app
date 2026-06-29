package com.mtxny.ibms.bean;

/* JADX INFO: loaded from: classes2.dex */
public class BaseResponse<T> {
    private String code;
    private T data;
    private String message;
    private String result;

    public BaseResponse(String str, String str2, String str3) {
        this.message = str;
        this.code = str2;
        this.result = str3;
    }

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

    public T getData() {
        return this.data;
    }

    public void setData(T t) {
        this.data = t;
    }
}
