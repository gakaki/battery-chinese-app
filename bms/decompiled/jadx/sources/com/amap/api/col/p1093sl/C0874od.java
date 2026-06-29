package com.amap.api.col.p1093sl;

import java.nio.CharBuffer;
import java.nio.charset.Charset;
import java.nio.charset.CharsetDecoder;

/* JADX INFO: renamed from: com.amap.api.col.3sl.od */
/* JADX INFO: compiled from: Table.java */
/* JADX INFO: loaded from: classes.dex */
public class C0874od {

    /* JADX INFO: renamed from: b */
    private static final ThreadLocal<CharsetDecoder> f2681b = new ThreadLocal<CharsetDecoder>() { // from class: com.amap.api.col.3sl.od.1
        @Override // java.lang.ThreadLocal
        protected final /* synthetic */ CharsetDecoder initialValue() {
            return m3638a();
        }

        /* JADX INFO: renamed from: a */
        private static CharsetDecoder m3638a() {
            return Charset.forName("UTF-8").newDecoder();
        }
    };

    /* JADX INFO: renamed from: a */
    public static final ThreadLocal<Charset> f2680a = new ThreadLocal<Charset>() { // from class: com.amap.api.col.3sl.od.2
        @Override // java.lang.ThreadLocal
        protected final /* synthetic */ Charset initialValue() {
            return m3639a();
        }

        /* JADX INFO: renamed from: a */
        private static Charset m3639a() {
            return Charset.forName("UTF-8");
        }
    };

    /* JADX INFO: renamed from: c */
    private static final ThreadLocal<CharBuffer> f2682c = new ThreadLocal<>();
}
