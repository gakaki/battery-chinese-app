package io.dcloud.p043ep;

/* JADX INFO: renamed from: io.dcloud.ep.K */
/* JADX INFO: loaded from: classes2.dex */
class C2079K {

    /* JADX INFO: renamed from: io.dcloud.ep.K$a */
    public interface a {
        /* JADX INFO: renamed from: a */
        String mo5855a(String j);
    }

    static {
        System.loadLibrary("so");
    }

    C2079K() {
    }

    /* JADX INFO: renamed from: j */
    public static String m5854j(a i) {
        return i.mo5855a(key());
    }

    public static native String key();
}
