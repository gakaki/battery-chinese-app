package com.alibaba.sdk.android.emas;

import com.alibaba.sdk.android.tbrest.utils.LogUtil;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: CacheManager.java */
/* JADX INFO: loaded from: classes.dex */
public class c implements Cache<g> {
    private final int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private List<g> f185a;
    private final int b;
    private int c = 0;
    private final j mSendManager;

    @Override // com.alibaba.sdk.android.emas.Cache
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public g get() {
        return null;
    }

    @Override // com.alibaba.sdk.android.emas.Cache
    /* JADX INFO: renamed from: a, reason: collision with other method in class and merged with bridge method [inline-methods] */
    public boolean remove(g gVar) {
        return false;
    }

    @Override // com.alibaba.sdk.android.emas.Cache
    public void clear() {
    }

    public c(j jVar, int i, int i2) {
        this.a = i;
        this.b = i2;
        this.mSendManager = jVar;
    }

    @Override // com.alibaba.sdk.android.emas.Cache
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public synchronized void add(g gVar) {
        if (this.f185a == null) {
            this.f185a = new ArrayList();
        }
        this.f185a.add(gVar);
        this.c += gVar.length();
        if (this.f185a.size() >= this.a || this.c >= this.b) {
            LogUtil.d("CacheManager satisfy limit. immediately send. size: " + this.f185a.size() + ", current capacity: " + this.c);
            b();
        }
    }

    public synchronized void flush() {
        if (this.f185a != null && !this.f185a.isEmpty()) {
            LogUtil.d("CacheManager flush. immediately send.");
            b();
        }
    }

    private void b() {
        this.mSendManager.a(this.f185a);
        this.f185a = null;
        this.c = 0;
    }
}
