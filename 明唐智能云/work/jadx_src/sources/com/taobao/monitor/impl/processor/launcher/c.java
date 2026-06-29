package com.taobao.monitor.impl.processor.launcher;

import com.taobao.monitor.impl.common.DynamicConstants;
import com.taobao.monitor.impl.processor.IProcessorFactory;

/* JADX INFO: compiled from: LauncherProcessorFactory.java */
/* JADX INFO: loaded from: classes2.dex */
class c implements IProcessorFactory<b> {
    c() {
    }

    @Override // com.taobao.monitor.impl.processor.IProcessorFactory
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public b createProcessor() {
        if (DynamicConstants.needLauncher) {
            return new b();
        }
        return null;
    }
}
