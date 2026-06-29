package io.dcloud.sdk.base.dcloud;

import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.h */
/* JADX INFO: loaded from: classes.dex */
public class C2630h {
    /* JADX INFO: renamed from: a */
    public static boolean m7323a(Object obj) {
        boolean zDelete;
        if (obj == null) {
            return false;
        }
        try {
            File fileM7328c = m7328c(obj);
            if (!fileM7328c.exists()) {
                return false;
            }
            if (fileM7328c.isFile()) {
                return fileM7328c.delete();
            }
            File[] fileArrListFiles = fileM7328c.listFiles();
            if (fileArrListFiles != null && fileArrListFiles.length > 0) {
                for (int i = 0; i < fileArrListFiles.length; i++) {
                    C2668e.m7492a("delete:" + fileArrListFiles[i].getPath());
                    if (fileArrListFiles[i].isDirectory()) {
                        zDelete = m7323a((Object) (fileM7328c.getPath() + "/" + fileArrListFiles[i].getName()));
                    } else {
                        zDelete = fileArrListFiles[i].delete();
                        Thread.sleep(2L);
                    }
                    if (!zDelete) {
                        return false;
                    }
                }
            }
            boolean zDelete2 = fileM7328c.delete();
            C2668e.m7492a("delete " + obj + ":" + String.valueOf(zDelete2));
            return zDelete2;
        } catch (Exception e) {
            C2668e.m7498d("DHFile.delete" + e);
            return false;
        }
    }

    /* JADX INFO: renamed from: b */
    public static boolean m7327b(Object obj) {
        boolean zExists;
        try {
            if (obj instanceof String) {
                String strSubstring = (String) obj;
                if (strSubstring.endsWith("/")) {
                    strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
                }
                zExists = new File(strSubstring).exists();
            } else {
                if (!(obj instanceof File)) {
                    return false;
                }
                zExists = ((File) obj).exists();
            }
            return zExists;
        } catch (Exception unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: c */
    private static File m7328c(Object obj) {
        if (!(obj instanceof String)) {
            if (obj instanceof File) {
                return (File) obj;
            }
            return null;
        }
        String strSubstring = (String) obj;
        if (strSubstring.endsWith("/")) {
            strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
        }
        return new File(strSubstring);
    }

    /* JADX INFO: renamed from: d */
    public static InputStream m7329d(Object obj) throws IOException {
        File file;
        if (obj instanceof String) {
            String strSubstring = (String) obj;
            if (strSubstring.startsWith(DeviceInfo.FILE_PROTOCOL)) {
                strSubstring = strSubstring.substring(7);
            }
            file = new File(strSubstring);
        } else {
            file = obj instanceof File ? (File) obj : null;
        }
        if (file == null || !file.exists() || file.isDirectory()) {
            return null;
        }
        try {
            return new FileInputStream(file);
        } catch (FileNotFoundException unused) {
            C2668e.m7495b("uniAD", "DHFile getInputStream not found file: " + file.getPath());
            return null;
        } catch (SecurityException e) {
            C2668e.m7498d("getInputStream2" + e);
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.io.InputStream] */
    /* JADX INFO: renamed from: e */
    public static byte[] m7330e(Object obj) throws Throwable {
        InputStream inputStreamM7329d;
        ?? r3 = 0;
        try {
        } catch (Throwable th) {
            th = th;
            r3 = obj;
        }
        try {
            try {
                inputStreamM7329d = m7329d(obj);
            } catch (IOException e) {
                e.printStackTrace();
            }
        } catch (FileNotFoundException e2) {
            e = e2;
            inputStreamM7329d = null;
        } catch (IOException e3) {
            e = e3;
            inputStreamM7329d = null;
        } catch (SecurityException e4) {
            e = e4;
            inputStreamM7329d = null;
        } catch (Throwable th2) {
            th = th2;
            if (r3 != 0) {
                try {
                    r3.close();
                } catch (IOException e5) {
                    e5.printStackTrace();
                }
            }
            throw th;
        }
        if (inputStreamM7329d == null) {
            if (inputStreamM7329d != null) {
                inputStreamM7329d.close();
            }
            return null;
        }
        try {
            byte[] bArrM7326a = m7326a(inputStreamM7329d);
            try {
                inputStreamM7329d.close();
            } catch (IOException e6) {
                e6.printStackTrace();
            }
            return bArrM7326a;
        } catch (FileNotFoundException e7) {
            e = e7;
            C2668e.m7492a("readAll 0:" + e.getLocalizedMessage());
            if (inputStreamM7329d != null) {
                inputStreamM7329d.close();
            }
            return null;
        } catch (IOException e8) {
            e = e8;
            C2668e.m7498d("readAll 2:" + e);
            if (inputStreamM7329d != null) {
                inputStreamM7329d.close();
            }
            return null;
        } catch (SecurityException e9) {
            e = e9;
            C2668e.m7498d("readAll 1:" + e);
            if (inputStreamM7329d != null) {
                inputStreamM7329d.close();
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m7326a(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[DHFile.BUF_SIZE];
        while (true) {
            int i = inputStream.read(bArr);
            if (i == -1) {
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                m7321a((OutputStream) byteArrayOutputStream);
                return byteArray;
            }
            byteArrayOutputStream.write(bArr, 0, i);
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m7321a(OutputStream outputStream) {
        if (outputStream != null) {
            try {
                outputStream.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m7324a(String str) throws IOException {
        return m7327b(m7328c(str));
    }

    /* JADX INFO: renamed from: a */
    public static void m7322a(byte[] bArr, int i, String str) {
        FileOutputStream fileOutputStream;
        File file = new File(str);
        File parentFile = file.getParentFile();
        if (!parentFile.exists() && !parentFile.mkdirs()) {
            C2668e.m7492a(str + "cannot create!");
            return;
        }
        if (file.exists()) {
            try {
                RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rws");
                randomAccessFile.setLength(bArr.length + i);
                randomAccessFile.seek(i);
                randomAccessFile.write(bArr);
                randomAccessFile.close();
                return;
            } catch (FileNotFoundException e) {
                e.printStackTrace();
                return;
            } catch (IOException e2) {
                e2.printStackTrace();
                return;
            }
        }
        try {
            file.createNewFile();
        } catch (IOException e3) {
            e3.printStackTrace();
        }
        try {
            fileOutputStream = new FileOutputStream(file);
        } catch (FileNotFoundException e4) {
            e4.printStackTrace();
            fileOutputStream = null;
        }
        if (fileOutputStream != null) {
            try {
                try {
                    if (bArr != null) {
                        try {
                            fileOutputStream.write(bArr, 0, bArr.length);
                            fileOutputStream.flush();
                        } catch (IOException e5) {
                            e5.printStackTrace();
                            fileOutputStream.close();
                            return;
                        }
                    }
                    fileOutputStream.close();
                } catch (IOException e6) {
                    e6.printStackTrace();
                }
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (IOException e7) {
                    e7.printStackTrace();
                }
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m7320a(InputStream inputStream, String str) {
        FileOutputStream fileOutputStream;
        File file = new File(str);
        File parentFile = file.getParentFile();
        if (!parentFile.exists() && !parentFile.mkdirs()) {
            C2668e.m7492a(str + "cannot create!");
            return;
        }
        if (file.exists()) {
            try {
                RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rws");
                randomAccessFile.seek(file.length());
                byte[] bArr = new byte[8192];
                while (true) {
                    int i = inputStream.read(bArr, 0, 8192);
                    if (i != -1) {
                        randomAccessFile.write(bArr, 0, i);
                    } else {
                        randomAccessFile.close();
                        return;
                    }
                }
            } catch (FileNotFoundException e) {
                e.printStackTrace();
            } catch (IOException e2) {
                e2.printStackTrace();
            }
        } else {
            try {
                file.createNewFile();
            } catch (IOException e3) {
                e3.printStackTrace();
            }
            try {
                fileOutputStream = new FileOutputStream(file);
            } catch (FileNotFoundException e4) {
                e4.printStackTrace();
                fileOutputStream = null;
            }
            try {
                try {
                    if (fileOutputStream != null) {
                        try {
                            byte[] bArr2 = new byte[8192];
                            while (true) {
                                int i2 = inputStream.read(bArr2, 0, 8192);
                                if (i2 == -1) {
                                    break;
                                } else {
                                    fileOutputStream.write(bArr2, 0, i2);
                                }
                            }
                            fileOutputStream.close();
                        } catch (IOException e5) {
                            e5.printStackTrace();
                            fileOutputStream.close();
                        }
                    }
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                    } catch (IOException e6) {
                        e6.printStackTrace();
                    }
                    throw th;
                }
            } catch (IOException e7) {
                e7.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m7325a(String str, String str2) {
        try {
            File file = new File(str);
            if (!file.exists() || !file.isFile() || !file.canRead()) {
                return false;
            }
            FileInputStream fileInputStream = new FileInputStream(str);
            FileOutputStream fileOutputStream = new FileOutputStream(str2);
            byte[] bArr = new byte[1024];
            while (true) {
                int i = fileInputStream.read(bArr);
                if (-1 != i) {
                    fileOutputStream.write(bArr, 0, i);
                } else {
                    fileInputStream.close();
                    fileOutputStream.flush();
                    fileOutputStream.close();
                    return true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
