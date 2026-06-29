package com.taobao.application.common.data;

/* JADX INFO: compiled from: BackgroundForegroundHelper.java */
/* JADX INFO: loaded from: classes2.dex */
public class d extends a {
    public void c(boolean z) {
        this.preferences.putBoolean("isInBackground", z);
    }

    public void d(boolean z) {
        this.preferences.putBoolean("isFullInBackground", z);
    }
}
