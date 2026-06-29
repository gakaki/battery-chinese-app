package com.efs.sdk.base.core.util.b;

import com.efs.sdk.base.core.util.a.e;
import com.efs.sdk.base.http.HttpResponse;

/* JADX INFO: loaded from: classes.dex */
public final class c extends e<HttpResponse> {
    public b a;

    c(b bVar) {
        super(bVar);
        this.a = bVar;
    }

    public final HttpResponse b() {
        this.a.e = "post";
        return a();
    }
}
