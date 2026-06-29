package anetwork.channel.entity;

import android.os.RemoteException;
import anet.channel.bytes.ByteArray;
import anetwork.channel.aidl.DefaultProgressEvent;
import anetwork.channel.aidl.ParcelableNetworkListener;
import anetwork.channel.aidl.adapter.ParcelableInputStreamImpl;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class e implements Runnable {
    final /* synthetic */ int a;
    final /* synthetic */ ByteArray b;
    final /* synthetic */ int c;
    final /* synthetic */ ParcelableNetworkListener d;
    final /* synthetic */ c e;

    e(c cVar, int i, ByteArray byteArray, int i2, ParcelableNetworkListener parcelableNetworkListener) {
        this.e = cVar;
        this.a = i;
        this.b = byteArray;
        this.c = i2;
        this.d = parcelableNetworkListener;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            if (this.e.d) {
                try {
                    if (this.e.c != null) {
                        this.e.c.write(this.b);
                    } else {
                        this.e.c = new ParcelableInputStreamImpl();
                        this.e.c.init(this.e.e, this.c);
                        this.e.c.write(this.b);
                        this.d.onInputStreamGet(this.e.c);
                    }
                } catch (Exception unused) {
                    if (this.e.c == null) {
                    } else {
                        this.e.c.close();
                    }
                }
            } else {
                this.d.onDataReceived(new DefaultProgressEvent(this.a, this.b.getDataLength(), this.c, this.b.getBuffer()));
            }
        } catch (RemoteException unused2) {
        }
    }
}
