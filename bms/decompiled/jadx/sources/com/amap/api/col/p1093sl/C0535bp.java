package com.amap.api.col.p1093sl;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bp */
/* JADX INFO: compiled from: FileAccessI.java */
/* JADX INFO: loaded from: classes.dex */
final class C0535bp {

    /* JADX INFO: renamed from: a */
    RandomAccessFile f451a;

    public C0535bp() throws IOException {
        this("", 0L);
    }

    public C0535bp(String str, long j) throws IOException {
        File file = new File(str);
        if (!file.exists()) {
            if (!file.getParentFile().exists()) {
                file.getParentFile().mkdirs();
            }
            try {
                if (!file.exists()) {
                    file.createNewFile();
                }
            } catch (IOException e) {
                C0759jx.m2895c(e, "FileAccessI", "create");
                e.printStackTrace();
            }
        }
        RandomAccessFile randomAccessFile = new RandomAccessFile(str, "rw");
        this.f451a = randomAccessFile;
        randomAccessFile.seek(j);
    }

    /* JADX INFO: renamed from: a */
    public final synchronized int m1157a(byte[] bArr) throws IOException {
        this.f451a.write(bArr);
        return bArr.length;
    }

    /* JADX INFO: renamed from: a */
    public final void m1158a() {
        RandomAccessFile randomAccessFile = this.f451a;
        if (randomAccessFile != null) {
            try {
                randomAccessFile.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
            this.f451a = null;
        }
    }
}
