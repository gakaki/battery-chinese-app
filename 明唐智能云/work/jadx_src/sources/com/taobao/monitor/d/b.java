package com.taobao.monitor.d;

/* JADX INFO: compiled from: NetworkSenderProxy.java */
/* JADX INFO: loaded from: classes2.dex */
public class b implements com.taobao.monitor.d.a {
    private com.taobao.monitor.d.a a;

    /* JADX INFO: compiled from: NetworkSenderProxy.java */
    private static class a {
        static final b b = new b();
    }

    private b() {
        this.a = new com.taobao.monitor.d.a() { // from class: com.taobao.monitor.d.b.1
            @Override // com.taobao.monitor.d.a
            public void b(String str, String str2) {
            }
        };
    }

    public static b a() {
        return a.b;
    }

    public b a(com.taobao.monitor.d.a aVar) {
        this.a = aVar;
        return this;
    }

    @Override // com.taobao.monitor.d.a
    public void b(String str, String str2) {
        com.taobao.monitor.d.a aVar = this.a;
        if (aVar != null) {
            aVar.b(str, str2);
        }
    }
}
