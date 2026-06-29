package com.taobao.monitor.impl.processor.fragmentload;

import com.taobao.monitor.impl.common.DynamicConstants;
import com.taobao.monitor.impl.processor.IProcessorFactory;

/* JADX INFO: compiled from: FragmentProcessorFactory.java */
/* JADX INFO: loaded from: classes2.dex */
class e implements IProcessorFactory<d> {
    e() {
    }

    @Override // com.taobao.monitor.impl.processor.IProcessorFactory
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public d createProcessor() {
        if (DynamicConstants.needFragment) {
            return new d();
        }
        return null;
    }
}
