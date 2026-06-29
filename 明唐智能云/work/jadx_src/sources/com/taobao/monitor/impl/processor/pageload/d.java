package com.taobao.monitor.impl.processor.pageload;

import com.taobao.monitor.impl.common.DynamicConstants;
import com.taobao.monitor.impl.processor.IProcessorFactory;

/* JADX INFO: compiled from: PageLoadProcessorFactory.java */
/* JADX INFO: loaded from: classes2.dex */
class d implements IProcessorFactory<c> {
    d() {
    }

    @Override // com.taobao.monitor.impl.processor.IProcessorFactory
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public c createProcessor() {
        if (DynamicConstants.needPageLoad) {
            return new c();
        }
        return null;
    }
}
