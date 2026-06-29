package com.mtxny.ibms.bean;

/* JADX INFO: loaded from: classes2.dex */
public class ScanResultBean {
    public static final int TYPE_ALARM = 1;
    public static final int TYPE_LIST = 2;
    public static final int TYPE_LOGIN = 4;
    public static final int TYPE_SEARCH_LIST = 3;
    private String result;
    private int type;

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }

    public String getResult() {
        return this.result;
    }

    public void setResult(String str) {
        this.result = str;
    }
}
