package anetwork.channel.entity;

import android.os.RemoteException;
import anetwork.channel.aidl.ParcelableHeader;
import anetwork.channel.aidl.ParcelableNetworkListener;
import java.util.Map;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class d implements Runnable {
    final /* synthetic */ ParcelableNetworkListener a;
    final /* synthetic */ int b;
    final /* synthetic */ Map c;
    final /* synthetic */ c d;

    d(c cVar, ParcelableNetworkListener parcelableNetworkListener, int i, Map map) {
        this.d = cVar;
        this.a = parcelableNetworkListener;
        this.b = i;
        this.c = map;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            this.a.onResponseCode(this.b, new ParcelableHeader(this.b, this.c));
        } catch (RemoteException unused) {
        }
    }
}
