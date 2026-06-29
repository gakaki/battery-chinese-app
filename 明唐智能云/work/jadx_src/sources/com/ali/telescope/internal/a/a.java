package com.ali.telescope.internal.a;

/* JADX INFO: compiled from: DataManagerProxy.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements b {
    private b a;

    /* JADX INFO: renamed from: com.ali.telescope.internal.a.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: DataManagerProxy.java */
    private static class C0009a {
        static a a = new a();
    }

    private a() {
        this.a = null;
    }

    public static a a() {
        return C0009a.a;
    }

    @Override // com.ali.telescope.internal.a.b
    public void a(String str, String str2, String str3, Object obj) {
        b bVar = this.a;
        if (bVar != null) {
            bVar.a(str, str2, str3, obj);
        }
    }

    @Override // com.ali.telescope.internal.a.b
    public void a(String str, String str2, Object obj) {
        b bVar = this.a;
        if (bVar != null) {
            bVar.a(str, str2, obj);
        }
    }
}
