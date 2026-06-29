package com.taobao.monitor.impl.processor.fragmentload;

import com.taobao.monitor.impl.common.DynamicConstants;
import com.taobao.monitor.impl.processor.IProcessorFactory;

/* JADX INFO: compiled from: FragmentPopProcessorFactory.java */
/* JADX INFO: loaded from: classes2.dex */
class c implements IProcessorFactory<b> {
    c() {
    }

    @Override // com.taobao.monitor.impl.processor.IProcessorFactory
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public b createProcessor() {
        if (DynamicConstants.needFragmentPop) {
            return new b();
        }
        return null;
    }
}
