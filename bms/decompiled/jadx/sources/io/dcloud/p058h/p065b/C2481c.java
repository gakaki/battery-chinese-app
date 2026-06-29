package io.dcloud.p058h.p065b;

import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.Reader;
import java.io.StringWriter;
import java.nio.charset.Charset;

/* JADX INFO: renamed from: io.dcloud.h.b.c */
/* JADX INFO: loaded from: classes2.dex */
public final class C2481c {

    /* JADX INFO: renamed from: a */
    static final Charset f6392a = Charset.forName("US-ASCII");

    /* JADX INFO: renamed from: b */
    static final Charset f6393b = Charset.forName("UTF-8");

    /* JADX INFO: renamed from: a */
    static String m6613a(Reader reader) throws IOException {
        try {
            StringWriter stringWriter = new StringWriter();
            char[] cArr = new char[1024];
            while (true) {
                int i = reader.read(cArr);
                if (i == -1) {
                    return stringWriter.toString();
                }
                stringWriter.write(cArr, 0, i);
            }
        } finally {
            reader.close();
        }
    }

    /* JADX INFO: renamed from: a */
    static void m6615a(File file) throws IOException {
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                if (file2.isDirectory()) {
                    m6615a(file2);
                }
                if (!file2.delete()) {
                    throw new IOException("failed to delete file: " + file2);
                }
            }
            return;
        }
        throw new IOException("not a readable directory: " + file);
    }

    /* JADX INFO: renamed from: a */
    static void m6614a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (RuntimeException e) {
                throw e;
            } catch (Exception unused) {
            }
        }
    }
}
