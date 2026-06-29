package com.taobao.application.common.impl;

import com.taobao.application.common.IApmEventListener;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: ApmEventListenerGroup.java */
/* JADX INFO: loaded from: classes2.dex */
public class a implements IApmEventListener, f<IApmEventListener> {
    private final ArrayList<IApmEventListener> a = new ArrayList<>();

    @Override // com.taobao.application.common.IApmEventListener
    public void onEvent(final int i) {
        a(new Runnable() { // from class: com.taobao.application.common.impl.a.1
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = a.this.a.iterator();
                while (it.hasNext()) {
                    ((IApmEventListener) it.next()).onEvent(i);
                }
            }
        });
    }

    @Override // com.taobao.application.common.impl.f
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public void addListener(final IApmEventListener iApmEventListener) {
        if (iApmEventListener == null) {
            throw new IllegalArgumentException();
        }
        a(new Runnable() { // from class: com.taobao.application.common.impl.a.2
            @Override // java.lang.Runnable
            public void run() {
                if (a.this.a.contains(iApmEventListener)) {
                    return;
                }
                a.this.a.add(iApmEventListener);
            }
        });
    }

    @Override // com.taobao.application.common.impl.f
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void removeListener(final IApmEventListener iApmEventListener) {
        if (iApmEventListener == null) {
            throw new IllegalArgumentException();
        }
        a(new Runnable() { // from class: com.taobao.application.common.impl.a.3
            @Override // java.lang.Runnable
            public void run() {
                a.this.a.remove(iApmEventListener);
            }
        });
    }

    private void a(Runnable runnable) {
        b.a().b(runnable);
    }
}
