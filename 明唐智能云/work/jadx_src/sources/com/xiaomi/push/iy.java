package com.xiaomi.push;

import com.xiaomi.push.jb;

/* JADX INFO: loaded from: classes2.dex */
public class iy {
    private final jf a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final jo f1257a;

    public iy() {
        this(new jb.a());
    }

    public iy(jh jhVar) {
        jo joVar = new jo();
        this.f1257a = joVar;
        this.a = jhVar.a(joVar);
    }

    public void a(iu iuVar, byte[] bArr) {
        try {
            this.f1257a.a(bArr);
            iuVar.a(this.a);
        } finally {
            this.a.k();
        }
    }
}
