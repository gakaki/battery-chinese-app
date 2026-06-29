package com.taobao.application.common.impl;

import com.taobao.application.common.IPageListener;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: PageListenerGroup.java */
/* JADX INFO: loaded from: classes2.dex */
class h implements IPageListener, f<IPageListener> {
    private ArrayList<IPageListener> a = new ArrayList<>();

    h() {
    }

    @Override // com.taobao.application.common.IPageListener
    public void onPageChanged(final String str, final int i, final long j) {
        a(new Runnable() { // from class: com.taobao.application.common.impl.h.1
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = h.this.a.iterator();
                while (it.hasNext()) {
                    ((IPageListener) it.next()).onPageChanged(str, i, j);
                }
            }
        });
    }

    @Override // com.taobao.application.common.impl.f
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public void addListener(final IPageListener iPageListener) {
        if (iPageListener == null) {
            throw new IllegalArgumentException();
        }
        a(new Runnable() { // from class: com.taobao.application.common.impl.h.2
            @Override // java.lang.Runnable
            public void run() {
                if (h.this.a.contains(iPageListener)) {
                    return;
                }
                h.this.a.add(iPageListener);
            }
        });
    }

    @Override // com.taobao.application.common.impl.f
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void removeListener(final IPageListener iPageListener) {
        if (iPageListener == null) {
            throw new IllegalArgumentException();
        }
        a(new Runnable() { // from class: com.taobao.application.common.impl.h.3
            @Override // java.lang.Runnable
            public void run() {
                h.this.a.remove(iPageListener);
            }
        });
    }

    private void a(Runnable runnable) {
        b.a().b(runnable);
    }
}
