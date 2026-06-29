package c.t.m.g;

import java.io.Closeable;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class p4 {
    public static void a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (Throwable unused) {
            }
        }
    }
}
