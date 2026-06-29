package com.taobao.monitor.impl.processor.pageload;

import com.taobao.monitor.impl.common.DynamicConstants;
import com.taobao.monitor.impl.processor.IProcessorFactory;

/* JADX INFO: compiled from: PageLoadPopProcessorFactory.java */
/* JADX INFO: loaded from: classes2.dex */
class b implements IProcessorFactory<a> {
    b() {
    }

    @Override // com.taobao.monitor.impl.processor.IProcessorFactory
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public a createProcessor() {
        if (DynamicConstants.needPageLoadPop) {
            return new a();
        }
        return null;
    }
}
