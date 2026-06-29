package com.taobao.monitor.impl.trace;

import com.taobao.monitor.impl.trace.a;

/* JADX INFO: compiled from: ApplicationGCDispatcher.java */
/* JADX INFO: loaded from: classes2.dex */
public class e extends com.taobao.monitor.impl.trace.a<a> {

    /* JADX INFO: compiled from: ApplicationGCDispatcher.java */
    public interface a {
        void gc();
    }

    public void r() {
        a((a.InterfaceC0084a) new a.InterfaceC0084a<a>() { // from class: com.taobao.monitor.impl.trace.e.1
            @Override // com.taobao.monitor.impl.trace.a.InterfaceC0084a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void c(a aVar) {
                aVar.gc();
            }
        });
    }
}
