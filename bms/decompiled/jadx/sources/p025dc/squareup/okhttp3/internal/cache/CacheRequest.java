package p025dc.squareup.okhttp3.internal.cache;

import java.io.IOException;
import p025dc.squareup.okio.Sink;

/* JADX INFO: loaded from: classes2.dex */
public interface CacheRequest {
    void abort();

    Sink body() throws IOException;
}
