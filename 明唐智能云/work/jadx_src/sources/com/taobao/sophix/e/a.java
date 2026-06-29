package com.taobao.sophix.e;

import android.util.Base64;
import android.util.Pair;
import com.taobao.android.tlog.protocol.utils.RSAUtils;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.UnsupportedEncodingException;
import java.security.KeyFactory;
import java.security.PrivateKey;
import java.security.spec.PKCS8EncodedKeySpec;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import javax.crypto.Cipher;
import javax.crypto.CipherInputStream;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    public static boolean a(String str, String str2, String str3, String str4) throws Throwable {
        File fileA;
        File file = new File(str);
        File file2 = new File(str2);
        Pair<String, String> pairB = b(str3, str4);
        if (pairB == null) {
            return false;
        }
        String str5 = (String) pairB.first;
        String str6 = (String) pairB.second;
        File fileC = c(file.getAbsolutePath(), file.getParent());
        if (fileC == null || (fileA = a(fileC, str5, str6)) == null) {
            return false;
        }
        return fileA.renameTo(file2);
    }

    private static Pair<String, String> b(String str, String str2) {
        byte[] bArrDoFinal;
        try {
            byte[] bArrDecode = Base64.decode(str, 0);
            PrivateKey privateKeyGeneratePrivate = KeyFactory.getInstance(RSAUtils.KEY_ALGORITHM).generatePrivate(new PKCS8EncodedKeySpec(Base64.decode(str2, 0)));
            Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
            cipher.init(2, privateKeyGeneratePrivate);
            bArrDoFinal = cipher.doFinal(bArrDecode);
        } catch (Exception e) {
            d.b("DecryptUtils", "decryptFileToken", e, new Object[0]);
            bArrDoFinal = null;
        }
        if (bArrDoFinal != null) {
            try {
                String[] strArrSplit = new String(bArrDoFinal, "utf-8").split("\\|");
                if (strArrSplit != null && strArrSplit.length == 2) {
                    return new Pair<>(strArrSplit[0], strArrSplit[1]);
                }
            } catch (UnsupportedEncodingException e2) {
                e2.printStackTrace();
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r3v3 */
    private static File c(String str, String str2) throws Throwable {
        File file;
        ZipInputStream zipInputStream;
        FileOutputStream fileOutputStream;
        ?? r3 = 0;
        r3 = 0;
        try {
            try {
                file = new File(str);
            } catch (Throwable th) {
                th = th;
                r3 = str2;
            }
            try {
                if (!file.exists()) {
                    d.e("DecryptUtils", "unZipSingleFile file don't exist", new Object[0]);
                    b.a((Closeable) null);
                    file.delete();
                    return null;
                }
                String str3 = str2 + File.separator + "unzip";
                File file2 = new File(str3);
                b.a(file2);
                if (!file2.exists()) {
                    file2.mkdirs();
                }
                zipInputStream = new ZipInputStream(new FileInputStream(file));
                while (true) {
                    try {
                        ZipEntry nextEntry = zipInputStream.getNextEntry();
                        if (nextEntry == null) {
                            break;
                        }
                        String name = nextEntry.getName();
                        if (nextEntry.isDirectory()) {
                            new File(str3 + File.separator + name.substring(0, name.length() - 1)).mkdirs();
                        } else {
                            File file3 = new File(str3 + File.separator + name);
                            file3.createNewFile();
                            try {
                                fileOutputStream = new FileOutputStream(file3);
                                try {
                                    byte[] bArr = new byte[1024];
                                    while (true) {
                                        int i = zipInputStream.read(bArr);
                                        if (i == -1) {
                                            b.a(fileOutputStream);
                                            b.a(zipInputStream);
                                            file.delete();
                                            return file3;
                                        }
                                        fileOutputStream.write(bArr, 0, i);
                                        fileOutputStream.flush();
                                    }
                                } catch (Exception e) {
                                    e = e;
                                    try {
                                        d.a("DecryptUtils", "unZipSingleFile unZip hotfix patch file error", e, new Object[0]);
                                        b.a(fileOutputStream);
                                    } catch (Throwable th2) {
                                        th = th2;
                                        b.a(fileOutputStream);
                                        throw th;
                                    }
                                }
                            } catch (Exception e2) {
                                e = e2;
                                fileOutputStream = null;
                            } catch (Throwable th3) {
                                th = th3;
                                fileOutputStream = null;
                                b.a(fileOutputStream);
                                throw th;
                            }
                        }
                    } catch (Exception e3) {
                        e = e3;
                        d.a("DecryptUtils", "unZipSingleFile unZip hotfix patch file error", e, new Object[0]);
                        b.a(zipInputStream);
                        file.delete();
                        return null;
                    }
                }
            } catch (Exception e4) {
                e = e4;
                zipInputStream = null;
            } catch (Throwable th4) {
                th = th4;
                b.a((Closeable) r3);
                file.delete();
                throw th;
            }
        } catch (Exception e5) {
            e = e5;
            zipInputStream = null;
            file = null;
        } catch (Throwable th5) {
            th = th5;
            file = null;
        }
    }

    private static File a(File file, String str, String str2) throws Throwable {
        FileOutputStream fileOutputStream;
        FileInputStream fileInputStream;
        CipherInputStream cipherInputStream;
        File fileCreateTempFile;
        boolean z = false;
        FileInputStream fileInputStream2 = null;
        try {
            try {
                fileCreateTempFile = File.createTempFile(file.getName(), ".decrypt", file.getParentFile());
                try {
                    IvParameterSpec ivParameterSpec = new IvParameterSpec(str2.getBytes("UTF-8"));
                    SecretKeySpec secretKeySpec = new SecretKeySpec(str.getBytes("UTF-8"), "AES");
                    Cipher cipher = Cipher.getInstance("AES/CBC/PKCS7PADDING");
                    cipher.init(2, secretKeySpec, ivParameterSpec);
                    fileInputStream = new FileInputStream(file);
                    try {
                        cipherInputStream = new CipherInputStream(fileInputStream, cipher);
                        try {
                            fileOutputStream = new FileOutputStream(fileCreateTempFile);
                            try {
                                try {
                                    byte[] bArr = new byte[1024];
                                    while (true) {
                                        int i = cipherInputStream.read(bArr);
                                        if (i == -1) {
                                            break;
                                        }
                                        fileOutputStream.write(bArr, 0, i);
                                    }
                                    z = true;
                                } catch (Exception e) {
                                    e = e;
                                    d.a("DecryptUtils", "decryptByPair decrypt hotfix patch file error", e, new Object[0]);
                                    if (fileCreateTempFile != null) {
                                        fileCreateTempFile.delete();
                                    }
                                }
                            } catch (Throwable th) {
                                th = th;
                                fileInputStream2 = fileInputStream;
                                b.a(fileInputStream2);
                                b.a(cipherInputStream);
                                b.a(fileOutputStream);
                                throw th;
                            }
                        } catch (Exception e2) {
                            e = e2;
                            fileOutputStream = null;
                        } catch (Throwable th2) {
                            th = th2;
                            fileOutputStream = null;
                            fileInputStream2 = fileInputStream;
                            b.a(fileInputStream2);
                            b.a(cipherInputStream);
                            b.a(fileOutputStream);
                            throw th;
                        }
                    } catch (Exception e3) {
                        e = e3;
                        fileOutputStream = null;
                        cipherInputStream = null;
                    } catch (Throwable th3) {
                        th = th3;
                        fileOutputStream = null;
                        cipherInputStream = null;
                    }
                } catch (Exception e4) {
                    e = e4;
                    fileOutputStream = null;
                    fileInputStream = null;
                    cipherInputStream = null;
                }
            } catch (Throwable th4) {
                th = th4;
                fileOutputStream = null;
                cipherInputStream = null;
                b.a(fileInputStream2);
                b.a(cipherInputStream);
                b.a(fileOutputStream);
                throw th;
            }
        } catch (Exception e5) {
            e = e5;
            fileOutputStream = null;
            fileInputStream = null;
            cipherInputStream = null;
            fileCreateTempFile = null;
        }
        b.a(fileInputStream);
        b.a(cipherInputStream);
        b.a(fileOutputStream);
        if (!z) {
            return null;
        }
        file.delete();
        return fileCreateTempFile;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:34:0x007c A[Catch: all -> 0x0092, TRY_ENTER, TryCatch #0 {all -> 0x0092, blocks: (B:8:0x0042, B:9:0x0044, B:11:0x004b, B:12:0x004f, B:34:0x007c, B:35:0x007f), top: B:42:0x0007 }] */
    /* JADX WARN: Type inference failed for: r1v1, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v10, types: [java.io.Closeable, javax.crypto.CipherInputStream] */
    /* JADX WARN: Type inference failed for: r4v11 */
    /* JADX WARN: Type inference failed for: r4v12 */
    /* JADX WARN: Type inference failed for: r4v13 */
    /* JADX WARN: Type inference failed for: r4v2, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r4v6 */
    /* JADX WARN: Type inference failed for: r4v7 */
    /* JADX WARN: Type inference failed for: r4v9 */
    /* JADX WARN: Type inference failed for: r8v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r8v1 */
    /* JADX WARN: Type inference failed for: r8v10 */
    /* JADX WARN: Type inference failed for: r8v11 */
    /* JADX WARN: Type inference failed for: r8v2 */
    /* JADX WARN: Type inference failed for: r8v3, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r8v4 */
    /* JADX WARN: Type inference failed for: r8v5 */
    /* JADX WARN: Type inference failed for: r8v6 */
    /* JADX WARN: Type inference failed for: r8v9, types: [java.io.Closeable, java.io.FileInputStream, java.io.InputStream] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean a(java.lang.String r7, java.lang.String r8) throws java.lang.Throwable {
        /*
            java.io.File r0 = new java.io.File
            r0.<init>(r7)
            r7 = 0
            r1 = 0
            java.lang.String r2 = r0.getName()     // Catch: java.lang.Throwable -> L72 java.lang.Exception -> L76
            java.lang.String r3 = ".ldecrypt"
            java.io.File r4 = r0.getParentFile()     // Catch: java.lang.Throwable -> L72 java.lang.Exception -> L76
            java.io.File r2 = java.io.File.createTempFile(r2, r3, r4)     // Catch: java.lang.Throwable -> L72 java.lang.Exception -> L76
            java.lang.String r3 = "AES/ECB/PKCS5Padding"
            javax.crypto.Cipher r3 = javax.crypto.Cipher.getInstance(r3)     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L72
            javax.crypto.spec.SecretKeySpec r4 = new javax.crypto.spec.SecretKeySpec     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L72
            java.lang.String r5 = "UTF-8"
            byte[] r8 = r8.getBytes(r5)     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L72
            java.lang.String r5 = "AES"
            r4.<init>(r8, r5)     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L72
            r8 = 2
            java.security.SecureRandom r5 = new java.security.SecureRandom     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L72
            r5.<init>()     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L72
            r3.init(r8, r4, r5)     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L72
            java.io.FileInputStream r8 = new java.io.FileInputStream     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L72
            r8.<init>(r0)     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L72
            javax.crypto.CipherInputStream r4 = new javax.crypto.CipherInputStream     // Catch: java.lang.Throwable -> L65 java.lang.Exception -> L69
            r4.<init>(r8, r3)     // Catch: java.lang.Throwable -> L65 java.lang.Exception -> L69
            java.io.FileOutputStream r3 = new java.io.FileOutputStream     // Catch: java.lang.Throwable -> L5f java.lang.Exception -> L62
            r3.<init>(r2)     // Catch: java.lang.Throwable -> L5f java.lang.Exception -> L62
            r1 = 1024(0x400, float:1.435E-42)
            byte[] r1 = new byte[r1]     // Catch: java.lang.Exception -> L5d java.lang.Throwable -> L92
        L44:
            int r5 = r4.read(r1)     // Catch: java.lang.Exception -> L5d java.lang.Throwable -> L92
            r6 = -1
            if (r5 == r6) goto L4f
            r3.write(r1, r7, r5)     // Catch: java.lang.Exception -> L5d java.lang.Throwable -> L92
            goto L44
        L4f:
            boolean r7 = r2.renameTo(r0)     // Catch: java.lang.Exception -> L5d java.lang.Throwable -> L92
            com.taobao.sophix.e.b.a(r8)
            com.taobao.sophix.e.b.a(r4)
            com.taobao.sophix.e.b.a(r3)
            return r7
        L5d:
            r0 = move-exception
            goto L70
        L5f:
            r7 = move-exception
            r3 = r1
            goto L93
        L62:
            r0 = move-exception
            r3 = r1
            goto L70
        L65:
            r7 = move-exception
            r3 = r1
            r4 = r3
            goto L93
        L69:
            r0 = move-exception
            r3 = r1
            goto L6f
        L6c:
            r0 = move-exception
            r8 = r1
            r3 = r8
        L6f:
            r4 = r3
        L70:
            r1 = r2
            goto L7a
        L72:
            r7 = move-exception
            r3 = r1
            r4 = r3
            goto L94
        L76:
            r0 = move-exception
            r8 = r1
            r3 = r8
            r4 = r3
        L7a:
            if (r1 == 0) goto L7f
            r1.delete()     // Catch: java.lang.Throwable -> L92
        L7f:
            java.lang.String r1 = "DecryptUtils"
            java.lang.String r2 = "aesDecrypt"
            java.lang.Object[] r5 = new java.lang.Object[r7]     // Catch: java.lang.Throwable -> L92
            com.taobao.sophix.e.d.b(r1, r2, r0, r5)     // Catch: java.lang.Throwable -> L92
            com.taobao.sophix.e.b.a(r8)
            com.taobao.sophix.e.b.a(r4)
            com.taobao.sophix.e.b.a(r3)
            return r7
        L92:
            r7 = move-exception
        L93:
            r1 = r8
        L94:
            com.taobao.sophix.e.b.a(r1)
            com.taobao.sophix.e.b.a(r4)
            com.taobao.sophix.e.b.a(r3)
            throw r7
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.sophix.e.a.a(java.lang.String, java.lang.String):boolean");
    }
}
