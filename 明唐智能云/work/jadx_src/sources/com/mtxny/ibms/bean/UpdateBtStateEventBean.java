package com.mtxny.ibms.bean;

/* JADX INFO: loaded from: classes2.dex */
public class UpdateBtStateEventBean {
    public int arg1;
    public int arg2;
    public Object obj;
    public int what;

    public UpdateBtStateEventBean(int i) {
        this.arg1 = -1;
        this.arg2 = -1;
        this.obj = null;
        this.what = i;
    }

    public UpdateBtStateEventBean(int i, int i2, int i3) {
        this.arg1 = -1;
        this.arg2 = -1;
        this.obj = null;
        this.what = i;
        this.arg1 = i2;
        this.arg2 = i3;
    }

    public UpdateBtStateEventBean(int i, int i2, int i3, Object obj) {
        this.arg1 = -1;
        this.arg2 = -1;
        this.obj = null;
        this.what = i;
        this.arg1 = i2;
        this.arg2 = i3;
        this.obj = obj;
    }
}
