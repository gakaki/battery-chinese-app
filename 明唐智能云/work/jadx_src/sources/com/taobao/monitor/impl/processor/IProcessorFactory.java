package com.taobao.monitor.impl.processor;

import com.taobao.monitor.impl.processor.IProcessor;

/* JADX INFO: loaded from: classes2.dex */
public interface IProcessorFactory<T extends IProcessor> {
    T createProcessor();
}
