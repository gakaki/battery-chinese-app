package com.taobao.monitor.impl.trace;

import com.taobao.monitor.impl.trace.a;

/* JADX INFO: compiled from: FPSDispatcher.java */
/* JADX INFO: loaded from: classes2.dex */
public class i extends com.taobao.monitor.impl.trace.a<a> {

    /* JADX INFO: compiled from: FPSDispatcher.java */
    public interface a {
        void b(int i);

        void c(int i);
    }

    public void b(final int i) {
        a((a.InterfaceC0084a) new a.InterfaceC0084a<a>() { // from class: com.taobao.monitor.impl.trace.i.1
            @Override // com.taobao.monitor.impl.trace.a.InterfaceC0084a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void c(a aVar) {
                aVar.b(i);
            }
        });
    }

    public void c(final int i) {
        a((a.InterfaceC0084a) new a.InterfaceC0084a<a>() { // from class: com.taobao.monitor.impl.trace.i.2
            @Override // com.taobao.monitor.impl.trace.a.InterfaceC0084a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void c(a aVar) {
                aVar.c(i);
            }
        });
    }
}
