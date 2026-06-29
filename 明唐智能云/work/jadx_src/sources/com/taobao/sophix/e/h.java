package com.taobao.sophix.e;

import android.app.Application;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import android.util.Log;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.security.PublicKey;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.Enumeration;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.jar.Manifest;
import java.util.zip.ZipFile;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class h {
    public static boolean a(File file) throws Throwable {
        JarFile jarFile;
        JarFile jarFile2 = null;
        try {
            try {
                jarFile = new JarFile(file);
            } catch (Throwable th) {
                th = th;
            }
        } catch (IOException e) {
            e = e;
        }
        try {
            Manifest manifest = jarFile.getManifest();
            if (manifest != null && manifest.getEntries() != null) {
                Enumeration<JarEntry> enumerationEntries = jarFile.entries();
                while (enumerationEntries.hasMoreElements()) {
                    JarEntry jarEntryNextElement = enumerationEntries.nextElement();
                    if (!jarEntryNextElement.isDirectory()) {
                        String name = jarEntryNextElement.getName();
                        if (!name.startsWith("META-INF") && (!name.endsWith(".dex") || name.equals("classes.dex"))) {
                            JarEntry jarEntry = jarFile.getJarEntry(name);
                            if (jarEntry == null) {
                                d.b("SecurityUtils", "verifyPatchLegal", "jarEntry not exist in patch", name);
                                b.a((ZipFile) jarFile);
                                return false;
                            }
                            a(jarFile, jarEntry);
                            Certificate[] certificates = jarEntry.getCertificates();
                            if (certificates == null) {
                                d.b("SecurityUtils", "verifyPatchLegal", "no certs in META-INF", name);
                                b.a((ZipFile) jarFile);
                                return false;
                            }
                            if (!a(file, certificates)) {
                                d.b("SecurityUtils", "verifyPatchLegal", "certs no match in META-INF", name);
                                b.a((ZipFile) jarFile);
                                return false;
                            }
                        }
                    }
                }
                b.a((ZipFile) jarFile);
                return true;
            }
            d.b("SecurityUtils", "verifyPatchLegal", "no META-INF");
            b.a((ZipFile) jarFile);
            return false;
        } catch (IOException e2) {
            e = e2;
            jarFile2 = jarFile;
            d.b("SecurityUtils", "verifyPatchLegal", e, new Object[0]);
            b.a((ZipFile) jarFile2);
            return false;
        } catch (Throwable th2) {
            th = th2;
            jarFile2 = jarFile;
            b.a((ZipFile) jarFile2);
            throw th;
        }
    }

    private static void a(JarFile jarFile, JarEntry jarEntry) throws Throwable {
        InputStream inputStream;
        try {
            inputStream = jarFile.getInputStream(jarEntry);
            try {
                do {
                } while (inputStream.read(new byte[8192]) > 0);
                b.a(inputStream);
            } catch (Throwable th) {
                th = th;
                b.a(inputStream);
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            inputStream = null;
        }
    }

    private static boolean a(File file, Certificate[] certificateArr) {
        PublicKey publicKeyA = a();
        if (certificateArr.length > 0) {
            for (int length = certificateArr.length - 1; length >= 0; length--) {
                try {
                    certificateArr[length].verify(publicKeyA);
                    return true;
                } catch (Exception e) {
                    d.b("SecurityUtils", file.getAbsolutePath(), e, new Object[0]);
                }
            }
        }
        return false;
    }

    private static PublicKey a() {
        try {
            return ((X509Certificate) CertificateFactory.getInstance("X.509").generateCertificate(new ByteArrayInputStream(com.taobao.sophix.b.b.b.getPackageManager().getPackageInfo(com.taobao.sophix.b.b.b.getBaseContext().getPackageName(), 64).signatures[0].toByteArray()))).getPublicKey();
        } catch (PackageManager.NameNotFoundException e) {
            Log.e("SecurityUtils", "getPublicKey", e);
            return null;
        } catch (CertificateException e2) {
            Log.e("SecurityUtils", "getPublicKey", e2);
            return null;
        }
    }

    public static boolean b(File file) throws Throwable {
        String strA = e.a(file);
        Application application = com.taobao.sophix.b.b.b;
        StringBuilder sb = new StringBuilder();
        sb.append(file.getName());
        sb.append("-md5");
        return strA != null && TextUtils.equals(strA, i.a(application, sb.toString(), (String) null));
    }

    public static void c(File file) {
        i.b(com.taobao.sophix.b.b.b, file.getName() + "-md5", e.a(file));
    }

    public static void a(File file, String str) {
        i.b(com.taobao.sophix.b.b.b, file.getName() + "-md5", str);
    }
}
