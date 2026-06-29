package com.vivo.push.b;

/* JADX INFO: compiled from: OnReceiveCommand.java */
/* JADX INFO: loaded from: classes2.dex */
public class s extends com.vivo.push.o {
    private String a;
    private int b;

    @Override // com.vivo.push.o
    public String toString() {
        return "OnReceiveCommand";
    }

    public s(int i) {
        super(i);
        this.a = null;
        this.b = 0;
    }

    public final String g() {
        return this.a;
    }

    public final int h() {
        return this.b;
    }

    @Override // com.vivo.push.o
    protected void c(com.vivo.push.a aVar) {
        aVar.a("req_id", this.a);
        aVar.a("status_msg_code", this.b);
    }

    @Override // com.vivo.push.o
    protected void d(com.vivo.push.a aVar) {
        this.a = aVar.a("req_id");
        this.b = aVar.b("status_msg_code", this.b);
    }
}
