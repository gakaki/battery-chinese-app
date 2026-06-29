package com.xiaomi.push;

import android.content.Context;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.channels.FileLock;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public final class x {
    private static final Set<String> a = Collections.synchronizedSet(new HashSet());

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f1475a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private RandomAccessFile f1476a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f1477a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private FileLock f1478a;

    private x(Context context) {
        this.f1475a = context;
    }

    public static x a(Context context, File file) throws IOException {
        com.xiaomi.channel.commonutils.logger.b.c("Locking: " + file.getAbsolutePath());
        String str = file.getAbsolutePath() + ".LOCK";
        File file2 = new File(str);
        if (!file2.exists()) {
            file2.getParentFile().mkdirs();
            file2.createNewFile();
        }
        if (!a.add(str)) {
            throw new IOException("abtain lock failure");
        }
        x xVar = new x(context);
        xVar.f1477a = str;
        try {
            RandomAccessFile randomAccessFile = new RandomAccessFile(file2, "rw");
            xVar.f1476a = randomAccessFile;
            xVar.f1478a = randomAccessFile.getChannel().lock();
            com.xiaomi.channel.commonutils.logger.b.c("Locked: " + str + " :" + xVar.f1478a);
            return xVar;
        } finally {
            if (xVar.f1478a == null) {
                RandomAccessFile randomAccessFile2 = xVar.f1476a;
                if (randomAccessFile2 != null) {
                    ab.a(randomAccessFile2);
                }
                a.remove(xVar.f1477a);
            }
        }
    }

    public void a() {
        com.xiaomi.channel.commonutils.logger.b.c("unLock: " + this.f1478a);
        FileLock fileLock = this.f1478a;
        if (fileLock != null && fileLock.isValid()) {
            try {
                this.f1478a.release();
            } catch (IOException unused) {
            }
            this.f1478a = null;
        }
        RandomAccessFile randomAccessFile = this.f1476a;
        if (randomAccessFile != null) {
            ab.a(randomAccessFile);
        }
        a.remove(this.f1477a);
    }
}
