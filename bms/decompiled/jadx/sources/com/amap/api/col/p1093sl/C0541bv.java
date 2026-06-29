package com.amap.api.col.p1093sl;

import android.text.TextUtils;
import io.dcloud.common.util.PdrUtil;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.zip.CRC32;
import java.util.zip.CheckedInputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bv */
/* JADX INFO: compiled from: UnZipFile.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0541bv {

    /* JADX INFO: renamed from: a */
    private b f472a;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.bv$a */
    /* JADX INFO: compiled from: UnZipFile.java */
    public static class a {

        /* JADX INFO: renamed from: a */
        public boolean f474a = false;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.bv$c */
    /* JADX INFO: compiled from: UnZipFile.java */
    public interface c {
        /* JADX INFO: renamed from: a */
        void mo1185a();

        /* JADX INFO: renamed from: a */
        void mo1186a(long j);
    }

    public C0541bv(InterfaceC0538bs interfaceC0538bs, InterfaceC0537br interfaceC0537br) {
        this.f472a = new b(interfaceC0538bs, interfaceC0537br);
    }

    /* JADX INFO: renamed from: a */
    public final void m1183a() {
        b bVar = this.f472a;
        if (bVar != null) {
            bVar.m1193f();
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1184b() {
        b bVar = this.f472a;
        if (bVar != null) {
            m1178a(bVar);
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1178a(b bVar) {
        if (bVar == null) {
            return;
        }
        final InterfaceC0537br interfaceC0537brM1191d = bVar.m1191d();
        if (interfaceC0537brM1191d != null) {
            interfaceC0537brM1191d.mo996p();
        }
        String strM1187a = bVar.m1187a();
        String strM1189b = bVar.m1189b();
        if (TextUtils.isEmpty(strM1187a) || TextUtils.isEmpty(strM1189b)) {
            if (bVar.m1192e().f474a) {
                if (interfaceC0537brM1191d != null) {
                    interfaceC0537brM1191d.mo998r();
                    return;
                }
                return;
            } else {
                if (interfaceC0537brM1191d != null) {
                    interfaceC0537brM1191d.mo997q();
                    return;
                }
                return;
            }
        }
        File file = new File(strM1187a);
        if (!file.exists()) {
            if (bVar.m1192e().f474a) {
                if (interfaceC0537brM1191d != null) {
                    interfaceC0537brM1191d.mo998r();
                    return;
                }
                return;
            } else {
                if (interfaceC0537brM1191d != null) {
                    interfaceC0537brM1191d.mo997q();
                    return;
                }
                return;
            }
        }
        File file2 = new File(strM1189b);
        if (!file2.exists()) {
            file2.mkdirs();
        }
        c cVar = new c() { // from class: com.amap.api.col.3sl.bv.1
            @Override // com.amap.api.col.p1093sl.C0541bv.c
            /* JADX INFO: renamed from: a */
            public final void mo1186a(long j) {
                try {
                    InterfaceC0537br interfaceC0537br = interfaceC0537brM1191d;
                    if (interfaceC0537br != null) {
                        interfaceC0537br.mo975a(j);
                    }
                } catch (Exception unused) {
                }
            }

            @Override // com.amap.api.col.p1093sl.C0541bv.c
            /* JADX INFO: renamed from: a */
            public final void mo1185a() {
                InterfaceC0537br interfaceC0537br = interfaceC0537brM1191d;
                if (interfaceC0537br != null) {
                    interfaceC0537br.mo997q();
                }
            }
        };
        try {
            if (bVar.m1192e().f474a && interfaceC0537brM1191d != null) {
                interfaceC0537brM1191d.mo998r();
            }
            m1180a(file, file2, cVar, bVar);
            if (bVar.m1192e().f474a) {
                if (interfaceC0537brM1191d != null) {
                    interfaceC0537brM1191d.mo998r();
                }
            } else if (interfaceC0537brM1191d != null) {
                interfaceC0537brM1191d.mo982b(bVar.m1190c());
            }
        } catch (Throwable unused) {
            if (bVar.m1192e().f474a) {
                if (interfaceC0537brM1191d != null) {
                    interfaceC0537brM1191d.mo998r();
                }
            } else if (interfaceC0537brM1191d != null) {
                interfaceC0537brM1191d.mo997q();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1180a(File file, File file2, c cVar, b bVar) throws Exception {
        StringBuffer stringBuffer = new StringBuffer();
        a aVarM1192e = bVar.m1192e();
        long size = 0;
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            CheckedInputStream checkedInputStream = new CheckedInputStream(fileInputStream, new CRC32());
            ZipInputStream zipInputStream = new ZipInputStream(checkedInputStream);
            while (true) {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry != null) {
                    if (aVarM1192e != null && aVarM1192e.f474a) {
                        zipInputStream.closeEntry();
                        zipInputStream.close();
                        checkedInputStream.close();
                        fileInputStream.close();
                        break;
                    }
                    if (!nextEntry.isDirectory()) {
                        if (!m1182a(nextEntry.getName())) {
                            cVar.mo1185a();
                            break;
                        }
                        stringBuffer.append(nextEntry.getName()).append(";");
                    }
                    size += nextEntry.getSize();
                    zipInputStream.closeEntry();
                } else {
                    break;
                }
            }
            bVar.m1188a(stringBuffer.toString());
            zipInputStream.close();
            checkedInputStream.close();
            fileInputStream.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        FileInputStream fileInputStream2 = new FileInputStream(file);
        CheckedInputStream checkedInputStream2 = new CheckedInputStream(fileInputStream2, new CRC32());
        ZipInputStream zipInputStream2 = new ZipInputStream(checkedInputStream2);
        m1181a(file2, zipInputStream2, size, cVar, aVarM1192e);
        zipInputStream2.close();
        checkedInputStream2.close();
        fileInputStream2.close();
    }

    /* JADX INFO: renamed from: a */
    private static void m1181a(File file, ZipInputStream zipInputStream, long j, c cVar, a aVar) throws Exception {
        int iM1177a = 0;
        while (true) {
            ZipEntry nextEntry = zipInputStream.getNextEntry();
            if (nextEntry == null) {
                return;
            }
            if (aVar != null && aVar.f474a) {
                zipInputStream.closeEntry();
                return;
            }
            String str = file.getPath() + File.separator + nextEntry.getName();
            if (!m1182a(nextEntry.getName())) {
                if (cVar != null) {
                    cVar.mo1185a();
                    return;
                }
                return;
            } else {
                File file2 = new File(str);
                m1179a(file2);
                if (nextEntry.isDirectory()) {
                    file2.mkdirs();
                } else {
                    iM1177a += m1177a(file2, zipInputStream, iM1177a, j, cVar, aVar);
                }
                zipInputStream.closeEntry();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1182a(String str) {
        return (str.contains(PdrUtil.FILE_PATH_ENTRY_BACK) || str.contains("/") || str.contains("\\") || str.contains("%")) ? false : true;
    }

    /* JADX INFO: renamed from: a */
    private static int m1177a(File file, ZipInputStream zipInputStream, long j, long j2, c cVar, a aVar) throws Exception {
        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file));
        byte[] bArr = new byte[1024];
        int i = 0;
        while (true) {
            int i2 = zipInputStream.read(bArr, 0, 1024);
            if (i2 != -1) {
                if (aVar != null && aVar.f474a) {
                    bufferedOutputStream.close();
                    return i;
                }
                bufferedOutputStream.write(bArr, 0, i2);
                i += i2;
                if (j2 > 0 && cVar != null) {
                    long j3 = ((((long) i) + j) * 100) / j2;
                    if (aVar == null || !aVar.f474a) {
                        cVar.mo1186a(j3);
                    }
                }
            } else {
                bufferedOutputStream.close();
                return i;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1179a(File file) {
        File parentFile = file.getParentFile();
        if (parentFile.exists()) {
            return;
        }
        m1179a(parentFile);
        parentFile.mkdir();
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.bv$b */
    /* JADX INFO: compiled from: UnZipFile.java */
    private static class b {

        /* JADX INFO: renamed from: a */
        private String f475a;

        /* JADX INFO: renamed from: b */
        private String f476b;

        /* JADX INFO: renamed from: c */
        private InterfaceC0537br f477c;

        /* JADX INFO: renamed from: d */
        private a f478d = new a();

        /* JADX INFO: renamed from: e */
        private String f479e;

        /* JADX INFO: renamed from: a */
        public final String m1187a() {
            return this.f475a;
        }

        /* JADX INFO: renamed from: b */
        public final String m1189b() {
            return this.f476b;
        }

        /* JADX INFO: renamed from: c */
        public final String m1190c() {
            return this.f479e;
        }

        /* JADX INFO: renamed from: d */
        public final InterfaceC0537br m1191d() {
            return this.f477c;
        }

        /* JADX INFO: renamed from: e */
        public final a m1192e() {
            return this.f478d;
        }

        public b(InterfaceC0538bs interfaceC0538bs, InterfaceC0537br interfaceC0537br) {
            this.f477c = null;
            this.f475a = interfaceC0538bs.mo1004x();
            this.f476b = interfaceC0538bs.mo1005y();
            this.f477c = interfaceC0537br;
        }

        /* JADX INFO: renamed from: a */
        public final void m1188a(String str) {
            if (str.length() > 1) {
                this.f479e = str;
            }
        }

        /* JADX INFO: renamed from: f */
        public final void m1193f() {
            this.f478d.f474a = true;
        }
    }
}
