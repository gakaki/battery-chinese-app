package com.taobao.sophix.b;

import com.taobao.sophix.e.i;
import com.taobao.sophix.listener.PatchLoadStatusListener;
import java.io.File;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    public boolean a(File file, boolean z, PatchLoadStatusListener patchLoadStatusListener, com.taobao.sophix.c.c cVar) {
        com.taobao.sophix.b.a.a bVar;
        com.taobao.sophix.e.d.b("DexManager", "patch", "supportHotfix", Boolean.valueOf(z));
        if (z) {
            bVar = new com.taobao.sophix.b.a.b.b();
        } else {
            bVar = new com.taobao.sophix.b.a.a.b(patchLoadStatusListener, cVar);
        }
        i.b(b.b, "happ_ishotfix", z);
        return bVar.a(file);
    }
}
