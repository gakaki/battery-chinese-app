package com.taobao.monitor.impl.trace;

import com.taobao.monitor.impl.trace.a;

/* JADX INFO: compiled from: ApplicationBackgroundChangedDispatcher.java */
/* JADX INFO: loaded from: classes2.dex */
public class d extends com.taobao.monitor.impl.trace.a<a> {

    /* JADX INFO: compiled from: ApplicationBackgroundChangedDispatcher.java */
    public interface a {
        void c(int i, long j);
    }

    public void d(final int i, final long j) {
        a((a.InterfaceC0084a) new a.InterfaceC0084a<a>() { // from class: com.taobao.monitor.impl.trace.d.1
            @Override // com.taobao.monitor.impl.trace.a.InterfaceC0084a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void c(a aVar) {
                aVar.c(i, j);
            }
        });
    }
}
