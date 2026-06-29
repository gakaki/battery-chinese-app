package com.alibaba.ha.adapter.service.crash;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public interface JavaCrashListener {
    Map<String, Object> onCrashCaught(Thread thread, Throwable th);
}
