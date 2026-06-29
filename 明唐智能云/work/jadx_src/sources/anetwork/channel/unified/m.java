package anetwork.channel.unified;

import anetwork.channel.unified.k.a;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class m implements Runnable {
    final /* synthetic */ k a;

    m(k kVar) {
        this.a = kVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        k kVar = this.a;
        kVar.new a(0, kVar.a.a.a(), this.a.a.b).proceed(this.a.a.a.a(), this.a.a.b);
    }
}
