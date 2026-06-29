package com.xiaomi.push;

import com.xiaomi.push.jb;
import java.io.ByteArrayOutputStream;

/* JADX INFO: loaded from: classes2.dex */
public class ja {
    private jf a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final jm f1261a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final ByteArrayOutputStream f1262a;

    public ja() {
        this(new jb.a());
    }

    public ja(jh jhVar) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        this.f1262a = byteArrayOutputStream;
        jm jmVar = new jm(byteArrayOutputStream);
        this.f1261a = jmVar;
        this.a = jhVar.a(jmVar);
    }

    public byte[] a(iu iuVar) {
        this.f1262a.reset();
        iuVar.b(this.a);
        return this.f1262a.toByteArray();
    }
}
