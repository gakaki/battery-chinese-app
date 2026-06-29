package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lr */
/* JADX INFO: compiled from: LogJsonDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0807lr extends AbstractC0810lu {

    /* JADX INFO: renamed from: a */
    private StringBuilder f2246a;

    /* JADX INFO: renamed from: b */
    private boolean f2247b;

    public C0807lr() {
        this.f2246a = new StringBuilder();
        this.f2247b = true;
    }

    public C0807lr(AbstractC0810lu abstractC0810lu) {
        super(abstractC0810lu);
        this.f2246a = new StringBuilder();
        this.f2247b = true;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0810lu
    /* JADX INFO: renamed from: a */
    protected final byte[] mo3218a(byte[] bArr) {
        byte[] bArrM2664a = C0729iu.m2664a(this.f2246a.toString());
        this.f2252d = bArrM2664a;
        this.f2247b = true;
        StringBuilder sb = this.f2246a;
        sb.delete(0, sb.length());
        return bArrM2664a;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0810lu
    /* JADX INFO: renamed from: b */
    public final void mo3219b(byte[] bArr) {
        String strM2657a = C0729iu.m2657a(bArr);
        if (this.f2247b) {
            this.f2247b = false;
        } else {
            this.f2246a.append(",");
        }
        StringBuilder sb = this.f2246a;
        sb.append("{\"log\":\"");
        sb.append(strM2657a);
        sb.append("\"}");
    }
}
