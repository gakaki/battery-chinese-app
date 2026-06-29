package com.taobao.accs.utl;

import com.taobao.accs.utl.k;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
public class i implements k.a {
    private c[] a;
    private final int b;
    private String[] c;
    private long[] d;
    private int e;

    /* JADX INFO: compiled from: Taobao */
    interface c {
        boolean a(String str);
    }

    /* JADX INFO: compiled from: Taobao */
    private static class b {
        private static final i a = new i();

        private b() {
        }
    }

    public static i a() {
        return b.a;
    }

    private i() {
        this.b = 5;
        this.c = new String[5];
        this.d = new long[5];
        this.e = 0;
        for (int i = 0; i < 5; i++) {
            this.c[i] = null;
            this.d[i] = 0;
        }
        this.a = new c[]{new a("send msg time out"), new a("errorCode::"), new a("errorId::"), new a("TNET_JNI_ERR_LOAD_SO_FAIL")};
    }

    @Override // com.taobao.accs.utl.k.a
    public void a(String str) {
        try {
            if (a(str, this.a)) {
                b(str);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    private void b(String str) {
        int i = this.e % 5;
        this.c[i] = str;
        this.d[i] = System.currentTimeMillis() / 1000;
        this.e = i + 1;
    }

    private boolean a(String str, c[] cVarArr) {
        for (c cVar : cVarArr) {
            if (cVar.a(str)) {
                return true;
            }
        }
        return false;
    }

    public String b() {
        StringBuilder sb = new StringBuilder();
        sb.append(System.currentTimeMillis() / 1000);
        sb.append(" ");
        try {
            int i = ((this.e - 1) % 5) + 5;
            for (int i2 = 0; i2 < 5; i2++) {
                int i3 = (i - i2) % 5;
                if (this.c[i3] == null) {
                    break;
                }
                sb.append(this.d[i3]);
                sb.append(" ");
                sb.append(this.c[i3]);
                sb.append(" ");
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return sb.toString();
    }

    /* JADX INFO: compiled from: Taobao */
    static class a implements c {
        private String a;

        public a(String str) {
            this.a = str;
        }

        @Override // com.taobao.accs.utl.i.c
        public boolean a(String str) {
            return str != null && str.contains(this.a);
        }
    }
}
