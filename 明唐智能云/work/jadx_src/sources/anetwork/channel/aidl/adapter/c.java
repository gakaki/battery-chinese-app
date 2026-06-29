package anetwork.channel.aidl.adapter;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class c implements Runnable {
    final /* synthetic */ byte a;
    final /* synthetic */ Object b;
    final /* synthetic */ ParcelableNetworkListenerWrapper c;

    c(ParcelableNetworkListenerWrapper parcelableNetworkListenerWrapper, byte b, Object obj) {
        this.c = parcelableNetworkListenerWrapper;
        this.a = b;
        this.b = obj;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.c.dispatchCallback(this.a, this.b);
    }
}
