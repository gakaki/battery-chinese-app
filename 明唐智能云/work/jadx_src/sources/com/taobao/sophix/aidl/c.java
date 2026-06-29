package com.taobao.sophix.aidl;

import android.os.RemoteException;
import com.taobao.sophix.listener.PatchLoadStatusListener;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class c implements PatchLoadStatusListener {
    private b a;

    public c(b bVar) {
        this.a = bVar;
    }

    @Override // com.taobao.sophix.listener.PatchLoadStatusListener
    public void onLoad(int i, int i2, String str, int i3) {
        b bVar = this.a;
        if (bVar != null) {
            try {
                bVar.a(i, i2, str, i3);
            } catch (RemoteException unused) {
            }
        }
    }
}
