package com.taobao.monitor.impl.processor;

import com.taobao.monitor.impl.processor.IProcessor;
import com.taobao.monitor.impl.trace.IDispatcher;

/* JADX INFO: compiled from: AbsProcessor.java */
/* JADX INFO: loaded from: classes2.dex */
public abstract class a implements IProcessor {
    private IProcessor.a a;
    private com.taobao.monitor.impl.common.a b = com.taobao.monitor.impl.common.a.a();
    private volatile boolean d = false;

    protected a(boolean z) {
    }

    protected IDispatcher a(String str) {
        return com.taobao.monitor.impl.common.a.a(str);
    }

    public void a(IProcessor.a aVar) {
        this.a = aVar;
    }

    protected void n() {
        IProcessor.a aVar = this.a;
        if (aVar != null) {
            aVar.a(this);
        }
    }

    protected void o() {
        if (this.d) {
            return;
        }
        this.d = true;
        IProcessor.a aVar = this.a;
        if (aVar != null) {
            aVar.b(this);
        }
    }
}
