package com.taobao.sophix.b.a.a;

import android.app.Application;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.text.TextUtils;
import com.mtxny.ibms.constant.URLConstant;
import com.taobao.sophix.c.c;
import com.taobao.sophix.core.dex.SophixNative;
import com.taobao.sophix.e.d;
import com.taobao.sophix.e.e;
import com.taobao.sophix.e.f;
import com.taobao.sophix.e.g;
import com.taobao.sophix.e.h;
import com.taobao.sophix.e.i;
import com.taobao.sophix.e.k;
import com.taobao.sophix.listener.PatchLoadStatusListener;
import dalvik.system.DexFile;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class b implements com.taobao.sophix.b.a.a {
    static boolean a = false;
    private static PatchLoadStatusListener c;
    private static String d;
    private c b;

    static {
        File filesDir = com.taobao.sophix.b.b.b.getFilesDir();
        boolean zExists = new File(filesDir.getParentFile(), ".jiagu").exists() | new File(filesDir.getParentFile(), "lib/libjiagu.so").exists();
        boolean zExists2 = new File(filesDir.getParentFile(), "lib/libSecShell.so").exists();
        boolean zExists3 = new File(filesDir.getParentFile(), "tx_shell").exists();
        boolean zExists4 = new File(filesDir, "libijmDataEncryption.so").exists();
        boolean zExists5 = new File(filesDir.getParentFile(), ".cache/d3d3Lm5hZ2Fpbi5jb20=").exists();
        boolean zExists6 = new File(filesDir.getParent(), ".TestinGuard").exists();
        boolean z = a | zExists | zExists2 | zExists3 | zExists4 | zExists5 | zExists6;
        a = z;
        if (z) {
            d.b("ColdDexManager", "init", "36", Boolean.valueOf(zExists), "bb", Boolean.valueOf(zExists2), "le", Boolean.valueOf(zExists3), "ae", Boolean.valueOf(zExists4), "nj", Boolean.valueOf(zExists5), "yc", Boolean.valueOf(zExists6));
        } else {
            d.a("ColdDexManager", "init", "plain app");
        }
    }

    public static void a() {
        d.c("ColdDexManager", "setUsingEnhance", "force to treat as enhanced app");
        a = true;
    }

    public b(PatchLoadStatusListener patchLoadStatusListener, c cVar) {
        c = patchLoadStatusListener;
        this.b = cVar;
    }

    @Override // com.taobao.sophix.b.a.a
    public boolean a(final File file) throws com.taobao.sophix.a.b {
        if (b(file)) {
            this.b.a();
            this.b.c = "181";
            com.taobao.sophix.c.b.a(this.b);
            k(file);
            return true;
        }
        k.a(new Runnable() { // from class: com.taobao.sophix.b.a.a.b.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    b.this.e(file);
                    long length = 0;
                    for (File file2 : file.getParentFile().listFiles()) {
                        if (file2.getName().endsWith(".dex") || file2.getName().equals("sophix-merged.zip")) {
                            length += file2.length();
                        }
                    }
                    b.this.b.a();
                    b.this.b.g = length;
                    b.this.b.e = System.currentTimeMillis() - jCurrentTimeMillis;
                    b.this.b.c = "181";
                    com.taobao.sophix.c.b.a(b.this.b);
                    b.c.onLoad(0, 100, "preload success", b.this.b.d);
                    b.c.onLoad(0, 12, "relaunch app", b.this.b.d);
                } catch (com.taobao.sophix.a.b e) {
                    b.this.b.a();
                    b.this.b.c = "182";
                    b.this.b.i = e.a();
                    com.taobao.sophix.c.b.a(b.this.b);
                    d.b("ColdDexManager", "patch", e, "code", Integer.valueOf(e.a()), "msg", e.getMessage());
                    b.c.onLoad(0, e.a(), e.getMessage(), b.this.b.d);
                } catch (Throwable th) {
                    b.this.b.a();
                    b.this.b.c = "182";
                    b.this.b.i = 101;
                    com.taobao.sophix.c.b.a(b.this.b);
                    d.b("ColdDexManager", "patch", th, new Object[0]);
                    b.c.onLoad(0, 101, th.getMessage(), b.this.b.d);
                }
            }
        });
        return false;
    }

    private boolean b(File file) throws com.taobao.sophix.a.b {
        String parent = file.getParent();
        if (a) {
            if (Build.VERSION.SDK_INT < 29) {
                return d(c(new File(parent, a(file.getName()))));
            }
            if (this.b.b == 3) {
                boolean zExists = file.exists();
                d.c("ColdDexManager", "android version >= 29, check patch file exists: ", Boolean.valueOf(zExists));
                return zExists;
            }
            d.c("ColdDexManager", "android version >= 29, preload, not apply patch under enhanced.", new Object[0]);
            return false;
        }
        if (Build.VERSION.SDK_INT >= 29) {
            boolean zExists2 = new File(parent, "sophix-merged.zip").exists();
            d.c("ColdDexManager", "android version >= 29, check zip exists: ", Boolean.valueOf(zExists2));
            return zExists2;
        }
        if (Build.VERSION.SDK_INT > 20) {
            return d(c(new File(parent, a("sophix-merged.zip"))));
        }
        boolean zD = d(new File(parent, a("classes.dex")));
        int iA = i.a(com.taobao.sophix.b.b.b, "SP_BASE_DEX_COUNT", 0);
        boolean z = iA != 0 && zD;
        while (iA != 0 && z) {
            String parent2 = file.getParent();
            StringBuilder sb = new StringBuilder();
            sb.append("classes");
            sb.append(String.valueOf(iA));
            sb.append(".dex");
            z = d(new File(parent2, a(sb.toString()))) && z;
            iA--;
        }
        return z;
    }

    private File c(File file) {
        if (Build.VERSION.SDK_INT < 26) {
            return file;
        }
        String name = file.getName();
        String str = name.substring(0, name.indexOf(".")) + ".odex";
        return new File(file.getParentFile(), "oat" + File.separator + g() + File.separator + str);
    }

    private boolean d(File file) throws com.taobao.sophix.a.b {
        d.b("ColdDexManager", "isOptFileValid", "file", file.getName());
        if (file.exists()) {
            if (h.b(file)) {
                d.a("ColdDexManager", "isOptFileValid", "odex is legal");
                return true;
            }
            if (!f.a(com.taobao.sophix.b.b.b)) {
                return false;
            }
            d.d("ColdDexManager", "isOptFileValid", "odex is illegal");
            if (file.delete()) {
                return false;
            }
            d.e("ColdDexManager", "isOptFileValid", "fail to delete illegal odex file.");
            throw new com.taobao.sophix.a.b(80, "fail to delete odex file.");
        }
        d.b("ColdDexManager", "isOptFileValid", "odex not exist");
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void e(File file) {
        d.c("ColdDexManager", "doOptPatch start", new Object[0]);
        if (!f.a(com.taobao.sophix.b.b.b)) {
            d.d("ColdDexManager", "doOptPatch", "skip in main process");
            return;
        }
        if (a) {
            if (Build.VERSION.SDK_INT < 29) {
                i(file);
            } else {
                d.c("ColdDexManager", "android version >=29, skip preload under enhanced.", new Object[0]);
            }
        } else {
            j(file);
            if (Build.VERSION.SDK_INT > 20) {
                h(file);
            } else {
                f(file);
            }
        }
        i.b(com.taobao.sophix.b.b.b, "sophix_system_fingerprint", Build.FINGERPRINT);
    }

    private void f(File file) throws Throwable {
        d.b("ColdDexManager", "optProcessedBaseDexFiles start", new Object[0]);
        i(new File(file.getParent(), "classes.dex"));
        for (int iA = i.a(com.taobao.sophix.b.b.b, "SP_BASE_DEX_COUNT", 0); iA != 0; iA--) {
            File file2 = new File(file.getParent(), "classes" + String.valueOf(iA) + ".dex");
            if (!g(file2)) {
                throw new com.taobao.sophix.a.b(105, "processBaseDexFiles fail");
            }
            i(file2);
        }
    }

    private boolean g(File file) {
        return SophixNative.removeClassesInBase(file.getPath(), new File(file.getParent(), "classes.dex").getPath(), a(b()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static List<Class> f() {
        Class<?> cls = com.taobao.sophix.b.b.b.getClass();
        ArrayList arrayList = new ArrayList();
        c(arrayList, cls);
        b(arrayList, cls);
        a(arrayList, cls);
        return arrayList;
    }

    public static List<Class> b() {
        return a.a;
    }

    private static void a(List<Class> list, Class cls) {
        for (Class<?> cls2 : cls.getInterfaces()) {
            c(list, cls2);
            a(list, cls2);
        }
    }

    private static void b(List<Class> list, Class cls) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(Application.class);
        for (Class superclass = cls.getSuperclass(); !arrayList.contains(superclass); superclass = superclass.getSuperclass()) {
            c(list, superclass);
        }
    }

    private static void c(List<Class> list, Class cls) {
        if (list.contains(cls)) {
            return;
        }
        list.add(cls);
    }

    private static String[] a(List<Class> list) {
        ArrayList arrayList = new ArrayList();
        Iterator<Class> it = list.iterator();
        while (it.hasNext()) {
            String str = "L" + it.next().getName().replace(".", URLConstant.sp) + ";";
            d.a("ColdDexManager", "exclude " + str, new Object[0]);
            arrayList.add(str);
        }
        String[] strArr = new String[arrayList.size()];
        arrayList.toArray(strArr);
        return strArr;
    }

    private void h(File file) throws Throwable {
        File fileCreateTempFile;
        ZipOutputStream zipOutputStream;
        d.b("ColdDexManager", "optMergedAllDexFiles start", new Object[0]);
        ZipOutputStream zipOutputStream2 = null;
        try {
            try {
                fileCreateTempFile = File.createTempFile("sophix-merged.zip", ".tmp", file.getParentFile());
                zipOutputStream = new ZipOutputStream(new FileOutputStream(fileCreateTempFile));
            } catch (Throwable th) {
                th = th;
            }
        } catch (IOException e) {
            e = e;
        }
        try {
            zipOutputStream.putNextEntry(new ZipEntry("classes.dex"));
            File file2 = new File(file.getParent(), "classes.dex");
            FileInputStream fileInputStream = new FileInputStream(file2);
            com.taobao.sophix.e.b.a(fileInputStream, zipOutputStream);
            fileInputStream.close();
            file2.delete();
            File file3 = new File(file.getParent(), "classes" + String.valueOf(1) + ".dex");
            if (Build.VERSION.SDK_INT < 27 && c() && !SophixNative.markKeptMethods(file3.getPath(), a(b()))) {
                d.e("ColdDexManager", "fail to mark kept methods", new Object[0]);
                throw new com.taobao.sophix.a.b(106, "fail to mark kept methods");
            }
            int i = 1;
            while (file3.exists()) {
                d.b("ColdDexManager", "append dex file " + file3.getName() + " to jar", new Object[0]);
                StringBuilder sb = new StringBuilder();
                sb.append("classes");
                i++;
                sb.append(String.valueOf(i));
                sb.append(".dex");
                zipOutputStream.putNextEntry(new ZipEntry(sb.toString()));
                FileInputStream fileInputStream2 = new FileInputStream(file3);
                com.taobao.sophix.e.b.a(fileInputStream2, zipOutputStream);
                fileInputStream2.close();
                file3.delete();
                file3 = new File(file.getParent(), "classes" + String.valueOf(i) + ".dex");
            }
            zipOutputStream.close();
            File file4 = new File(file.getParentFile(), "sophix-merged.zip");
            if (!fileCreateTempFile.renameTo(file4)) {
                throw new IOException("fail to rename");
            }
            if (Build.VERSION.SDK_INT < 29) {
                i(file4);
            } else {
                d.c("ColdDexManager", "android version >=29, skip preload.", new Object[0]);
            }
            com.taobao.sophix.e.b.a(zipOutputStream);
        } catch (IOException e2) {
            e = e2;
            throw new com.taobao.sophix.a.b(107, e);
        } catch (Throwable th2) {
            th = th2;
            zipOutputStream2 = zipOutputStream;
            com.taobao.sophix.e.b.a(zipOutputStream2);
            throw th;
        }
    }

    private void i(File file) throws Throwable {
        d.c("ColdDexManager", "preloadDex start", file.getName());
        long jCurrentTimeMillis = System.currentTimeMillis();
        File file2 = new File(a(file.getPath()));
        try {
            if (Build.VERSION.SDK_INT != 23 && Build.VERSION.SDK_INT >= 21 && Build.VERSION.SDK_INT < 26 && file.length() > 2000000) {
                if (!a(file.getAbsolutePath(), file2.getPath())) {
                    d.d("ColdDexManager", "preloadDex switch to traditional odex", new Object[0]);
                    DexFile.loadDex(file.getAbsolutePath(), file2.getPath(), 0);
                }
            } else {
                DexFile.loadDex(file.getAbsolutePath(), file2.getPath(), 0);
            }
            File fileC = c(file2);
            String strA = e.a(fileC);
            long j = 1000;
            while (true) {
                if (!TextUtils.isEmpty(strA) && strA.equals(e.a(fileC))) {
                    break;
                }
                strA = e.a(fileC);
                try {
                    d.b("ColdDexManager", "preloadDex wait dexopt " + String.valueOf(j) + "ms", new Object[0]);
                    Thread.sleep(j);
                } catch (InterruptedException unused) {
                }
                if (j < com.heytap.mcssdk.constant.a.r) {
                    j += 1000;
                } else if (TextUtils.isEmpty(strA)) {
                    d.d("ColdDexManager", "preloadDex signature is always empty, abandon.", new Object[0]);
                    break;
                }
            }
            d.c("ColdDexManager", "preloadDex end", "time consumed(ms)", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
            h.a(fileC, strA);
        } catch (IOException e) {
            throw new com.taobao.sophix.a.b(102, e);
        }
    }

    private boolean a(String str, String str2) {
        ArrayList arrayList = new ArrayList();
        arrayList.add("dex2oat");
        if (Build.VERSION.SDK_INT >= 24) {
            arrayList.add("--runtime-arg");
            arrayList.add("-classpath");
            arrayList.add("--runtime-arg");
            arrayList.add("&");
        }
        arrayList.add("--dex-file=" + str);
        arrayList.add("--oat-file=" + str2);
        arrayList.add("--instruction-set=" + g());
        arrayList.add("--compiler-filter=interpret-only");
        ProcessBuilder processBuilder = new ProcessBuilder(arrayList);
        processBuilder.redirectErrorStream(true);
        try {
            int iWaitFor = processBuilder.start().waitFor();
            if (iWaitFor == 0) {
                return true;
            }
            d.e("ColdDexManager", "dex2oat exit un-normally: " + iWaitFor, new Object[0]);
            return false;
        } catch (IOException e) {
            d.b("ColdDexManager", "dex2oat failed to start", e, new Object[0]);
            return false;
        } catch (InterruptedException e2) {
            d.b("ColdDexManager", "dex2oat was interrupted: ", e2, new Object[0]);
            return false;
        }
    }

    private static String g() {
        if (d == null) {
            try {
                d = (String) g.a(Class.forName("dalvik.system.VMRuntime"), "getInstructionSet", String.class).invoke(null, (String) g.a(ApplicationInfo.class, "primaryCpuAbi").get(com.taobao.sophix.b.b.b.getApplicationInfo()));
            } catch (Exception e) {
                d.b("ColdDexManager", "fail to get primary cpu abi", e, new Object[0]);
            }
        }
        return d;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0, types: [com.taobao.sophix.b.a.a.b] */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.util.zip.ZipFile] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r4v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v3, types: [java.util.zip.ZipFile] */
    private void j(File file) throws Throwable {
        ZipFile zipFile;
        int i = 0;
        ?? zipFile2 = "ColdDexManager";
        d.b("ColdDexManager", "extractAllBaseDexFiles start", new Object[0]);
        ?? r3 = 0;
        try {
            try {
                zipFile2 = new ZipFile(file);
                try {
                    zipFile = new ZipFile(com.taobao.sophix.b.b.b.getApplicationInfo().sourceDir);
                    try {
                        File parentFile = file.getParentFile();
                        ZipEntry entry = zipFile2.getEntry("classes.dex");
                        if (entry != null) {
                            a(zipFile2, entry, parentFile + File.separator + "classes.dex");
                        }
                        i.b(com.taobao.sophix.b.b.b, "SP_BASE_DEX_COUNT", 0);
                        Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
                        while (enumerationEntries.hasMoreElements()) {
                            ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                            String name = zipEntryNextElement.getName();
                            if (name.startsWith("classes") && name.endsWith(".dex")) {
                                if (name.equals("classes.dex")) {
                                    name = "classes1.dex";
                                }
                                a(zipFile, zipEntryNextElement, parentFile + File.separator + name);
                                i++;
                            }
                        }
                        i.b(com.taobao.sophix.b.b.b, "SP_BASE_DEX_COUNT", i);
                        com.taobao.sophix.e.b.a((ZipFile) zipFile2);
                        com.taobao.sophix.e.b.a(zipFile);
                    } catch (Throwable th) {
                        th = th;
                        r3 = zipFile2;
                        com.taobao.sophix.e.b.a((ZipFile) r3);
                        com.taobao.sophix.e.b.a(zipFile);
                        throw th;
                    }
                } catch (IOException e) {
                    e = e;
                    throw new com.taobao.sophix.a.b(103, e);
                }
            } catch (Throwable th2) {
                th = th2;
                zipFile = null;
            }
        } catch (IOException e2) {
            e = e2;
        } catch (Throwable th3) {
            th = th3;
            zipFile = null;
            com.taobao.sophix.e.b.a((ZipFile) r3);
            com.taobao.sophix.e.b.a(zipFile);
            throw th;
        }
    }

    private void a(ZipFile zipFile, ZipEntry zipEntry, String str) throws Throwable {
        FileOutputStream fileOutputStream;
        InputStream inputStream = null;
        try {
            InputStream inputStream2 = zipFile.getInputStream(zipEntry);
            try {
                fileOutputStream = new FileOutputStream(str);
                try {
                    com.taobao.sophix.e.b.a(inputStream2, fileOutputStream);
                    com.taobao.sophix.e.b.a(inputStream2);
                    com.taobao.sophix.e.b.a(fileOutputStream);
                } catch (IOException e) {
                    e = e;
                    inputStream = inputStream2;
                    try {
                        throw new com.taobao.sophix.a.b(104, e);
                    } catch (Throwable th) {
                        th = th;
                        com.taobao.sophix.e.b.a(inputStream);
                        com.taobao.sophix.e.b.a(fileOutputStream);
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    inputStream = inputStream2;
                    com.taobao.sophix.e.b.a(inputStream);
                    com.taobao.sophix.e.b.a(fileOutputStream);
                    throw th;
                }
            } catch (IOException e2) {
                e = e2;
                fileOutputStream = null;
            } catch (Throwable th3) {
                th = th3;
                fileOutputStream = null;
            }
        } catch (IOException e3) {
            e = e3;
            fileOutputStream = null;
        } catch (Throwable th4) {
            th = th4;
            fileOutputStream = null;
        }
    }

    private void k(File file) throws com.taobao.sophix.a.b {
        d.c("ColdDexManager", "doApplyPatch", new Object[0]);
        com.taobao.sophix.b.a.a.a aVar = new com.taobao.sophix.b.a.a.a(getClass().getClassLoader());
        if (a) {
            aVar.a(file);
            return;
        }
        if (Build.VERSION.SDK_INT >= 21) {
            aVar.a(new File(file.getParentFile(), "sophix-merged.zip"));
            return;
        }
        int iA = i.a(com.taobao.sophix.b.b.b, "SP_BASE_DEX_COUNT", 0);
        File file2 = new File(file.getParent(), "classes.dex");
        int i = 0;
        while (i <= iA) {
            if (!file2.exists()) {
                d.e("ColdDexManager", "doApplyPatch", "file not exist", file2.getName());
                throw new com.taobao.sophix.a.b(79, "file not exist:" + file2.getName());
            }
            aVar.a(file2);
            i++;
            file2 = new File(file.getParent(), "classes" + String.valueOf(i) + ".dex");
        }
    }

    static boolean c() {
        return Build.VERSION.SDK_INT >= 24 && !com.taobao.sophix.b.b.f;
    }

    public static void a(Class cls) {
        Object obj;
        if (Build.VERSION.SDK_INT > 20) {
            d.a("ColdDexManager", "setClearPreVerified", "ignore in art.");
            return;
        }
        d.b("ColdDexManager", "setClearPreVerified", "clz", cls.getName());
        Object[] declaredConstructors = cls.getDeclaredConstructors();
        if (declaredConstructors.length == 0) {
            d.b("ColdDexManager", "setClearPreVerified", "don't have any constructor", cls.getName());
            Object[] declaredMethods = cls.getDeclaredMethods();
            if (declaredMethods.length == 0) {
                d.d("ColdDexManager", "setClearPreVerified", "don't have any method", cls.getName());
                return;
            }
            obj = declaredMethods[0];
        } else {
            obj = declaredConstructors[0];
        }
        SophixNative.clearPreVerified(obj);
    }

    static String a(String str) {
        return str + ".odex";
    }

    public static void b(Class cls) {
        a.b(a.a, cls);
    }

    /* JADX INFO: compiled from: Sophix */
    private static class a {
        private static final List<Class> a = b();

        private static List<Class> b() {
            List<Class> listF = b.f();
            PatchLoadStatusListener patchLoadStatusListener = com.taobao.sophix.b.b.g;
            if (patchLoadStatusListener != null && !(patchLoadStatusListener instanceof com.taobao.sophix.listener.a)) {
                b(listF, patchLoadStatusListener.getClass());
            }
            return listF;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static void b(List<Class> list, Class cls) {
            if (cls == null || list.contains(cls)) {
                return;
            }
            list.add(cls);
        }
    }
}
