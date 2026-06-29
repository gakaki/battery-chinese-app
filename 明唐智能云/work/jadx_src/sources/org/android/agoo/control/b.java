package org.android.agoo.control;

import com.taobao.accs.base.TaoBaseService;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class b implements Runnable {
    final /* synthetic */ byte[] a;
    final /* synthetic */ String b;
    final /* synthetic */ TaoBaseService.ExtraInfo c;
    final /* synthetic */ AgooFactory d;

    b(AgooFactory agooFactory, byte[] bArr, String str, TaoBaseService.ExtraInfo extraInfo) {
        this.d = agooFactory;
        this.a = bArr;
        this.b = str;
        this.c = extraInfo;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.d.msgReceiverPreHandler(this.a, this.b, this.c, true);
    }
}
