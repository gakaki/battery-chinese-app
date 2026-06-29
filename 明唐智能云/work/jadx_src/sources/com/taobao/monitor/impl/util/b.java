package com.taobao.monitor.impl.util;

import com.taobao.monitor.impl.common.Global;

/* JADX INFO: compiled from: DeviceUtils.java */
/* JADX INFO: loaded from: classes2.dex */
public class b {
    public static int a(int i) {
        return (int) ((i * Global.instance().context().getResources().getDisplayMetrics().density) + 0.5f);
    }
}
