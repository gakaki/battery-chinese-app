package c.t.m.g;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.BufferOverflowException;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;
import java.util.Date;
import java.util.Objects;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public final class o7 {
    public static boolean f = false;
    public static boolean g = true;
    public static int h = 52428800;
    public static int i = 314572800;
    public Context a;
    public boolean b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final File f154c;
    public Handler d;
    public HandlerThread e;

    /* JADX INFO: compiled from: TML */
    public class a implements Runnable {
    }

    /* JADX INFO: compiled from: TML */
    public final class b extends Handler {
        public File a;
        public c b;

        public /* synthetic */ b(o7 o7Var, Looper looper, a aVar) {
            this(looper);
        }

        public final void a(boolean z) {
            File file = o7.this.f154c;
            File file2 = this.a;
            if (file == null || file2 == null) {
                boolean unused = o7.f;
                return;
            }
            if (file2.length() > o7.h || z) {
                y3.a(this.a, new File(file, "txwatchdog_" + c4.a("yyyyMMdd_HHmmss")), true);
                k4.a(this.a.getParent(), (long) o7.i);
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            int i = message.what;
            if (i != 1001) {
                if (i != 1002) {
                    return;
                }
                c cVar = this.b;
                if (cVar != null) {
                    cVar.b();
                }
                a(true);
                return;
            }
            if (o7.this.e == null || !o7.this.e.isAlive()) {
                return;
            }
            boolean unused = o7.f;
            File file = this.a;
            if (file == null) {
                boolean unused2 = o7.f;
                return;
            }
            if (!file.exists() || !"txwatchdog".equals(this.a.getName())) {
                boolean unused3 = o7.f;
                this.a = a();
                if (o7.f) {
                    this.a.getName();
                }
            }
            try {
                a(message.obj.toString());
                boolean unused4 = o7.f;
                if (o7.f) {
                    this.a.getAbsolutePath();
                }
                a(false);
            } catch (IOException e) {
                this.a = null;
                if (o7.f) {
                    e.getMessage();
                }
            }
        }

        public b(Looper looper) {
            super(looper);
            this.a = a();
            this.b = new c(o7.this, this.a.getAbsolutePath(), k4.a(o7.this.a, (String) null).getAbsolutePath() + File.separator + "txwatchdog.tmp");
        }

        public final File a() {
            File file = o7.this.f154c;
            if (!file.exists()) {
                file.mkdirs();
                boolean unused = o7.f;
            }
            File file2 = new File(file, "txwatchdog");
            try {
                file2.createNewFile();
                return file2;
            } catch (IOException e) {
                e.printStackTrace();
                return file2;
            }
        }

        public final void a(String str) throws IOException {
            byte[] bytes;
            if (str == null) {
                return;
            }
            if (o7.g) {
                bytes = a(str.getBytes("GBK"));
            } else {
                bytes = str.getBytes("GBK");
            }
            c cVar = this.b;
            if (cVar != null) {
                cVar.a(bytes);
            }
        }

        public final byte[] a(byte[] bArr) {
            if (bArr == null) {
                return null;
            }
            int length = bArr.length;
            for (int i = 0; i < length; i++) {
                bArr[i] = (byte) (bArr[i] ^ 52);
            }
            return bArr;
        }
    }

    public o7(Context context, File file) {
        if (file != null && f) {
            file.getAbsolutePath();
        }
        this.a = context;
        this.f154c = file;
        boolean z = file != null && (file.exists() || file.mkdirs());
        this.b = z;
        if (z) {
            HandlerThread handlerThread = new HandlerThread("log_worker", 10);
            this.e = handlerThread;
            handlerThread.start();
            this.d = new b(this, this.e.getLooper(), null);
        }
        if (f) {
            Objects.toString(file);
        }
    }

    public static boolean f() {
        return f;
    }

    public void e() {
        Handler handler = this.d;
        if (handler != null) {
            handler.obtainMessage(1002).sendToTarget();
        }
    }

    public final boolean a() {
        return this.b && this.d != null;
    }

    public void a(String str, int i2, String str2) {
        if (a()) {
            this.d.obtainMessage(1001, c4.b("yyyy-MM-dd HH:mm:ss.SSS").format(new Date()) + ":" + str + ":" + str2 + "\n").sendToTarget();
        }
    }

    /* JADX INFO: compiled from: TML */
    public class c {
        public String a;
        public String b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public File f156c;
        public MappedByteBuffer d;

        public c(o7 o7Var, String str, String str2) {
            this.b = str;
            this.a = str2;
            this.f156c = new File(str2);
        }

        public void a(byte[] bArr) {
            if (bArr == null) {
                return;
            }
            if (!this.f156c.exists()) {
                this.d = null;
            }
            try {
                MappedByteBuffer mappedByteBufferC = c();
                if (mappedByteBufferC != null) {
                    long length = bArr.length;
                    if (((long) mappedByteBufferC.position()) + length <= 16384) {
                        mappedByteBufferC.put(bArr);
                        if (mappedByteBufferC.position() == 16384) {
                            b();
                            return;
                        }
                        return;
                    }
                    if (length > 16384) {
                        b();
                        b(bArr);
                        return;
                    }
                    b();
                    c().put(bArr);
                    if (mappedByteBufferC.position() == 16384) {
                        b();
                    }
                }
            } catch (BufferOverflowException unused) {
                System.out.println("log cache overflow, impossible");
            }
        }

        public void b() {
            FileChannel fileChannel;
            File file = new File(this.a);
            if (!file.exists()) {
                return;
            }
            File fileA = a();
            try {
                RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rw");
                try {
                    RandomAccessFile randomAccessFile2 = new RandomAccessFile(fileA, "rw");
                    try {
                        FileChannel channel = randomAccessFile.getChannel();
                        try {
                            FileChannel channel2 = randomAccessFile2.getChannel();
                            try {
                                long jPosition = this.d.position();
                                MappedByteBuffer map = channel.map(FileChannel.MapMode.READ_ONLY, 0L, jPosition);
                                fileChannel = channel2;
                                try {
                                    MappedByteBuffer map2 = fileChannel.map(FileChannel.MapMode.READ_WRITE, channel2.size(), jPosition);
                                    for (int i = 0; i < jPosition; i++) {
                                        map2.put(map.get(i));
                                    }
                                    FileWriter fileWriter = new FileWriter(file);
                                    fileWriter.write("");
                                    fileWriter.flush();
                                    fileWriter.close();
                                    this.d = null;
                                    if (fileChannel != null) {
                                        fileChannel.close();
                                    }
                                    if (channel != null) {
                                        channel.close();
                                    }
                                    randomAccessFile2.close();
                                    randomAccessFile.close();
                                } catch (Throwable th) {
                                    th = th;
                                    Throwable th2 = th;
                                    if (fileChannel == null) {
                                        throw th2;
                                    }
                                    try {
                                        fileChannel.close();
                                        throw th2;
                                    } catch (Throwable th3) {
                                        th2.addSuppressed(th3);
                                        throw th2;
                                    }
                                }
                            } catch (Throwable th4) {
                                th = th4;
                                fileChannel = channel2;
                            }
                        } finally {
                        }
                    } finally {
                    }
                } finally {
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
        }

        public MappedByteBuffer c() {
            if (this.d == null) {
                try {
                    File file = this.f156c;
                    if (!file.exists()) {
                        file.getParentFile().mkdirs();
                        file.createNewFile();
                    }
                    try {
                        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rw");
                        try {
                            this.d = randomAccessFile.getChannel().map(FileChannel.MapMode.READ_WRITE, 0L, 16384L);
                            randomAccessFile.close();
                        } finally {
                        }
                    } catch (IOException e) {
                        e.printStackTrace();
                        this.d = null;
                    }
                } catch (IOException e2) {
                    e2.printStackTrace();
                    this.d = null;
                }
            }
            return this.d;
        }

        public File a() {
            File file = new File(this.b);
            if (file.exists()) {
                return file;
            }
            file.getParentFile().mkdirs();
            try {
                file.createNewFile();
                return file;
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        }

        public void b(byte[] bArr) {
            if (bArr == null || bArr.length == 0) {
                return;
            }
            try {
                RandomAccessFile randomAccessFile = new RandomAccessFile(a(), "rw");
                try {
                    FileChannel channel = randomAccessFile.getChannel();
                    try {
                        MappedByteBuffer map = channel.map(FileChannel.MapMode.READ_WRITE, channel.size(), bArr.length);
                        for (byte b : bArr) {
                            map.put(b);
                        }
                        if (channel != null) {
                            channel.close();
                        }
                        randomAccessFile.close();
                    } finally {
                        e.printStackTrace();
                    }
                } finally {
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }
}
