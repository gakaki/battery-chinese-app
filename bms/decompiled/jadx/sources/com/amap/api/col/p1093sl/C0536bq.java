package com.amap.api.col.p1093sl;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bq */
/* JADX INFO: compiled from: FileCopy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0536bq {

    /* JADX INFO: renamed from: com.amap.api.col.3sl.bq$a */
    /* JADX INFO: compiled from: FileCopy.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo1006a();

        /* JADX INFO: renamed from: a */
        void mo1007a(float f);

        /* JADX INFO: renamed from: b */
        void mo1008b();
    }

    /* JADX INFO: renamed from: a */
    private static float m1159a(long j, long j2) {
        return (j / j2) * 100.0f;
    }

    /* JADX INFO: renamed from: a */
    public final long m1160a(File file, File file2, long j, long j2, a aVar) {
        long jM1160a;
        if (j == 0) {
            if (aVar != null) {
                aVar.mo1008b();
            }
            return 0L;
        }
        file.getAbsolutePath();
        file2.getAbsolutePath();
        try {
            if (file.isDirectory()) {
                if (!file2.exists() && !file2.mkdirs()) {
                    throw new IOException("Cannot create dir " + file2.getAbsolutePath());
                }
                String[] list = file.list();
                jM1160a = j;
                if (list == null) {
                    return jM1160a;
                }
                int i = 0;
                while (i < list.length) {
                    try {
                        int i2 = i;
                        jM1160a = m1160a(new File(file, list[i]), new File(new File(file2, file.getName()), list[i]), jM1160a, j2, aVar);
                        i = i2 + 1;
                    } catch (Exception e) {
                        e = e;
                    }
                }
                return jM1160a;
            }
            File parentFile = file2.getParentFile();
            if (parentFile != null && !parentFile.exists() && !parentFile.mkdirs()) {
                throw new IOException("Cannot create dir " + parentFile.getAbsolutePath());
            }
            FileInputStream fileInputStream = new FileInputStream(file);
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            byte[] bArr = new byte[1024];
            long j3 = j;
            while (true) {
                try {
                    int i3 = fileInputStream.read(bArr);
                    if (i3 <= 0) {
                        break;
                    }
                    fileOutputStream.write(bArr, 0, i3);
                    j3 += (long) i3;
                    if (aVar != null) {
                        aVar.mo1007a(m1159a(j3, j2));
                    }
                } catch (Exception e2) {
                    e = e2;
                    jM1160a = j3;
                }
            }
            fileInputStream.close();
            fileOutputStream.flush();
            fileOutputStream.close();
            if (aVar != null && j3 >= j2 - 1) {
                aVar.mo1006a();
            }
            return j3;
        } catch (Exception e3) {
            e = e3;
            jM1160a = j;
        }
        e.printStackTrace();
        if (aVar == null) {
            return jM1160a;
        }
        aVar.mo1008b();
        return jM1160a;
    }
}
