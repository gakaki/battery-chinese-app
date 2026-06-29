package com.taobao.accs.utl;

import java.io.ByteArrayOutputStream;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
public class g extends ByteArrayOutputStream {
    public g(int i) {
        super(i);
    }

    public g() {
    }

    public g a(byte b) {
        write(b);
        return this;
    }

    public g a(short s) {
        write(s >> 8);
        write(s);
        return this;
    }
}
