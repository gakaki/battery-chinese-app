package p025dc.squareup.okhttp3.internal.cache;

import java.io.IOException;
import p025dc.squareup.okio.Buffer;
import p025dc.squareup.okio.ForwardingSink;
import p025dc.squareup.okio.Sink;

/* JADX INFO: loaded from: classes2.dex */
class FaultHidingSink extends ForwardingSink {
    private boolean hasErrors;

    FaultHidingSink(Sink sink) {
        super(sink);
    }

    protected void onException(IOException iOException) {
    }

    @Override // p025dc.squareup.okio.ForwardingSink, p025dc.squareup.okio.Sink
    public void write(Buffer buffer, long j) throws IOException {
        if (this.hasErrors) {
            buffer.skip(j);
            return;
        }
        try {
            super.write(buffer, j);
        } catch (IOException e) {
            this.hasErrors = true;
            onException(e);
        }
    }

    @Override // p025dc.squareup.okio.ForwardingSink, p025dc.squareup.okio.Sink, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.hasErrors) {
            return;
        }
        try {
            super.close();
        } catch (IOException e) {
            this.hasErrors = true;
            onException(e);
        }
    }

    @Override // p025dc.squareup.okio.ForwardingSink, p025dc.squareup.okio.Sink, java.io.Flushable
    public void flush() throws IOException {
        if (this.hasErrors) {
            return;
        }
        try {
            super.flush();
        } catch (IOException e) {
            this.hasErrors = true;
            onException(e);
        }
    }
}
