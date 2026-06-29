package com.taobao.application.common.impl;

import com.taobao.application.common.IAppLaunchListener;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: AppLaunchListenerGroup.java */
/* JADX INFO: loaded from: classes2.dex */
class c implements IAppLaunchListener, f<IAppLaunchListener> {
    private final List<IAppLaunchListener> a = new ArrayList(2);

    c() {
    }

    @Override // com.taobao.application.common.impl.f
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public void addListener(final IAppLaunchListener iAppLaunchListener) {
        if (iAppLaunchListener == null) {
            throw new IllegalArgumentException();
        }
        a(new Runnable() { // from class: com.taobao.application.common.impl.c.1
            @Override // java.lang.Runnable
            public void run() {
                if (c.this.a.contains(iAppLaunchListener)) {
                    return;
                }
                c.this.a.add(iAppLaunchListener);
            }
        });
    }

    @Override // com.taobao.application.common.impl.f
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public void removeListener(final IAppLaunchListener iAppLaunchListener) {
        if (iAppLaunchListener == null) {
            throw new IllegalArgumentException();
        }
        a(new Runnable() { // from class: com.taobao.application.common.impl.c.2
            @Override // java.lang.Runnable
            public void run() {
                c.this.a.remove(iAppLaunchListener);
            }
        });
    }

    @Override // com.taobao.application.common.IAppLaunchListener
    public void onLaunchChanged(final int i, final int i2) {
        a(new Runnable() { // from class: com.taobao.application.common.impl.c.3
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = c.this.a.iterator();
                while (it.hasNext()) {
                    ((IAppLaunchListener) it.next()).onLaunchChanged(i, i2);
                }
            }
        });
    }

    private void a(Runnable runnable) {
        b.a().b(runnable);
    }
}
