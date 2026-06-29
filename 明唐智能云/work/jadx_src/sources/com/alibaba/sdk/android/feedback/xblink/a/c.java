package com.alibaba.sdk.android.feedback.xblink.a;

import android.util.LruCache;

/* JADX INFO: loaded from: classes.dex */
class c extends LruCache {
    final /* synthetic */ b a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    c(b bVar, int i) {
        super(i);
        this.a = bVar;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.util.LruCache
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int sizeOf(String str, d dVar) {
        return ((int) dVar.b) / 1024;
    }
}
