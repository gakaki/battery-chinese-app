package com.taobao.monitor.performance;

/* JADX INFO: loaded from: classes2.dex */
public interface IApmAdapterFactory {
    IWXApmAdapter createApmAdapter();

    IWXApmAdapter createApmAdapterByType(String str);
}
