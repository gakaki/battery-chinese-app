package c.t.m.g;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.text.format.DateFormat;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.util.Objects;
import java.util.zip.DeflaterOutputStream;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class k0 {
    public static boolean f = false;
    public static k0 g;
    public boolean a;
    public final File b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Handler f133c;
    public HandlerThread d;
    public boolean e = false;

    /* JADX INFO: compiled from: TML */
    public class a implements Runnable {
    }

    /* JADX INFO: compiled from: TML */
    public final class b extends Handler {
        public File a;

        public /* synthetic */ b(k0 k0Var, Looper looper, a aVar) {
            this(looper);
        }

        public final File a() {
            File file = k0.this.b;
            if (!file.exists()) {
                file.mkdirs();
            }
            return new File(file, "dexlog");
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Removed duplicated region for block: B:45:0x009a A[EXC_TOP_SPLITTER, SYNTHETIC] */
        @Override // android.os.Handler
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void handleMessage(android.os.Message r9) throws java.lang.Throwable {
            /*
                r8 = this;
                super.handleMessage(r9)
                java.io.File r0 = r8.a
                if (r0 == 0) goto L13
                java.lang.String r0 = r0.getName()
                java.lang.String r1 = "dexlog"
                boolean r0 = r1.equals(r0)
                if (r0 != 0) goto L19
            L13:
                java.io.File r0 = r8.a()
                r8.a = r0
            L19:
                r0 = 0
                java.io.BufferedOutputStream r1 = new java.io.BufferedOutputStream     // Catch: java.lang.Throwable -> L8b java.io.IOException -> L8d
                java.io.FileOutputStream r2 = new java.io.FileOutputStream     // Catch: java.lang.Throwable -> L8b java.io.IOException -> L8d
                java.io.File r3 = r8.a     // Catch: java.lang.Throwable -> L8b java.io.IOException -> L8d
                r4 = 1
                r2.<init>(r3, r4)     // Catch: java.lang.Throwable -> L8b java.io.IOException -> L8d
                r1.<init>(r2)     // Catch: java.lang.Throwable -> L8b java.io.IOException -> L8d
                c.t.m.g.k0 r2 = c.t.m.g.k0.this     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                boolean r2 = c.t.m.g.k0.a(r2)     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                java.lang.String r3 = "GBK"
                if (r2 == 0) goto L43
                java.lang.Object r9 = r9.obj     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                java.lang.String r9 = r9.toString()     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                byte[] r9 = r9.getBytes(r3)     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                byte[] r9 = c.t.m.g.k0.b(r9)     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                r1.write(r9)     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                goto L50
            L43:
                java.lang.Object r9 = r9.obj     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                java.lang.String r9 = r9.toString()     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                byte[] r9 = r9.getBytes(r3)     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                r1.write(r9)     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
            L50:
                r1.flush()     // Catch: java.io.IOException -> L8e java.lang.Throwable -> L96
                r1.close()     // Catch: java.io.IOException -> L57
                goto L58
            L57:
            L58:
                c.t.m.g.k0 r9 = c.t.m.g.k0.this
                java.io.File r9 = c.t.m.g.k0.b(r9)
                java.io.File r0 = r8.a
                if (r9 == 0) goto L95
                if (r0 != 0) goto L65
                goto L95
            L65:
                long r1 = java.lang.System.currentTimeMillis()
                long r3 = r0.length()
                r5 = 409600(0x64000, double:2.023693E-318)
                int r7 = (r3 > r5 ? 1 : (r3 == r5 ? 0 : -1))
                if (r7 <= 0) goto L95
                java.io.File r3 = new java.io.File
                java.lang.StringBuilder r4 = new java.lang.StringBuilder
                java.lang.String r5 = "dexlog_"
                r4.<init>(r5)
                r4.append(r1)
                java.lang.String r1 = r4.toString()
                r3.<init>(r9, r1)
                r0.renameTo(r3)
                goto L95
            L8b:
                r9 = move-exception
                goto L98
            L8d:
                r1 = r0
            L8e:
                r8.a = r0     // Catch: java.lang.Throwable -> L96
                if (r1 == 0) goto L95
                r1.close()     // Catch: java.io.IOException -> L95
            L95:
                return
            L96:
                r9 = move-exception
                r0 = r1
            L98:
                if (r0 == 0) goto L9d
                r0.close()     // Catch: java.io.IOException -> L9d
            L9d:
                throw r9
            */
            throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.k0.b.handleMessage(android.os.Message):void");
        }

        public b(Looper looper) {
            super(looper);
            this.a = a();
        }
    }

    public k0(Context context, File file) {
        boolean z = false;
        this.b = file;
        if (file != null && (file.exists() || file.mkdirs())) {
            z = true;
        }
        this.a = z;
        if (z) {
            HandlerThread handlerThread = new HandlerThread("log_worker", 10);
            this.d = handlerThread;
            handlerThread.start();
            this.f133c = new b(this, this.d.getLooper(), null);
        }
        if (f) {
            Objects.toString(file);
        }
    }

    public static byte[] c(byte[] bArr) {
        int length = bArr.length;
        byte[] bArr2 = new byte[length];
        System.arraycopy(bArr, 0, bArr2, 0, length);
        int i = (length % 5) + 7;
        int i2 = 0;
        while (true) {
            int i3 = (i << 1) + i2;
            if (i3 >= length) {
                return bArr2;
            }
            byte bByteValue = Integer.valueOf(i2).byteValue();
            for (int i4 = 0; i4 < i; i4++) {
                int i5 = i2 + i4;
                byte b2 = bArr2[i5];
                int i6 = i2 + i + i4;
                bArr2[i5] = (byte) (bArr2[i6] ^ bByteValue);
                bArr2[i6] = (byte) (b2 ^ bByteValue);
            }
            i2 = i3;
        }
    }

    public static k0 a(Context context, File file) {
        if (g == null) {
            synchronized (k0.class) {
                if (g == null) {
                    g = new k0(context, file);
                }
            }
        }
        return g;
    }

    public static k0 b() {
        return g;
    }

    public static byte[] b(byte[] bArr) {
        byte[] bArrC = c(a(bArr));
        byte[] bArr2 = new byte[bArrC.length + 4];
        int length = bArrC.length;
        bArr2[0] = Integer.valueOf(length >> 8).byteValue();
        bArr2[1] = Integer.valueOf(length >> 24).byteValue();
        bArr2[2] = Integer.valueOf(length >> 16).byteValue();
        bArr2[3] = Integer.valueOf(length).byteValue();
        System.arraycopy(bArrC, 0, bArr2, 4, length);
        return bArr2;
    }

    public final boolean a() {
        return this.a && this.f133c != null;
    }

    public void a(String str, int i, String str2) {
        if (a()) {
            n4.b(this.f133c, 1, 0, 0, DateFormat.format("yyyy-MM-dd kk:mm:ss", System.currentTimeMillis()) + ":" + str + ":" + str2 + "\n");
        }
    }

    public static byte[] a(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DeflaterOutputStream deflaterOutputStream = new DeflaterOutputStream(byteArrayOutputStream);
        try {
            deflaterOutputStream.write(bArr, 0, bArr.length);
            deflaterOutputStream.finish();
            deflaterOutputStream.flush();
            deflaterOutputStream.close();
            return byteArrayOutputStream.toByteArray();
        } catch (Exception unused) {
            return null;
        }
    }
}
