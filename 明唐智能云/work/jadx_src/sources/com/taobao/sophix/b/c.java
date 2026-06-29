package com.taobao.sophix.b;

import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.text.TextUtils;
import com.taobao.sophix.PatchStatus;
import com.taobao.sophix.e.g;
import dalvik.system.BaseDexClassLoader;
import dalvik.system.DexFile;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.lang.reflect.Array;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Parameter;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class c {
    private static String[] a;

    public c() {
        ApplicationInfo applicationInfo;
        if (a != null) {
            return;
        }
        try {
            PackageManager packageManager = b.b.getPackageManager();
            if (packageManager != null && (applicationInfo = packageManager.getApplicationInfo(b.b.getBaseContext().getPackageName(), 0)) != null) {
                a = Build.VERSION.SDK_INT >= 21 ? new String[]{(String) g.a(ApplicationInfo.class, "primaryCpuAbi").get(applicationInfo)} : new String[]{Build.CPU_ABI, Build.CPU_ABI2};
            }
            com.taobao.sophix.e.d.b("NativeLibManager", "init", "primaryCpuAbis", Arrays.toString(a));
        } catch (Throwable th) {
            com.taobao.sophix.e.d.b("NativeLibManager", "init", th, new Object[0]);
        }
    }

    public void a(String str, ZipFile zipFile, File file) throws com.taobao.sophix.a.b {
        BufferedInputStream bufferedInputStream;
        BufferedOutputStream bufferedOutputStream;
        File file2 = file;
        int i = 4;
        int i2 = 1;
        char c = 2;
        int i3 = 3;
        com.taobao.sophix.e.d.b("NativeLibManager", "unZipLibFile", "libPath", str, "libDir", file2);
        try {
            Map<String, String> mapA = a(str);
            Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
            while (enumerationEntries.hasMoreElements()) {
                ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                String name = zipEntryNextElement.getName();
                if (a(name, file2, mapA)) {
                    String strSubstring = name.substring(name.lastIndexOf(File.separator) + i2);
                    Object[] objArr = new Object[i];
                    objArr[0] = "entryName";
                    objArr[i2] = name;
                    objArr[c] = "soName";
                    objArr[i3] = strSubstring;
                    com.taobao.sophix.e.d.a("NativeLibManager", "unZipLibFile", objArr);
                    int i4 = 0;
                    boolean z = false;
                    while (i4 < i3 && !z) {
                        int i5 = i4 + 1;
                        BufferedOutputStream bufferedOutputStream2 = null;
                        try {
                            bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(new File(file2, strSubstring)));
                            try {
                                try {
                                } catch (IOException e) {
                                    e = e;
                                }
                                try {
                                    bufferedInputStream = new BufferedInputStream(zipFile.getInputStream(zipEntryNextElement));
                                } catch (IOException e2) {
                                    e = e2;
                                    bufferedInputStream = null;
                                    bufferedOutputStream2 = bufferedOutputStream;
                                    try {
                                        com.taobao.sophix.e.d.a("NativeLibManager", "unZipLibFile", e, "entryName", name, "libName", strSubstring, "numAttempts", Integer.valueOf(i5));
                                        com.taobao.sophix.e.b.a(bufferedOutputStream2);
                                        com.taobao.sophix.e.b.a(bufferedInputStream);
                                        file2 = file;
                                        i4 = i5;
                                        i3 = 3;
                                    } catch (Throwable th) {
                                        th = th;
                                        com.taobao.sophix.e.b.a(bufferedOutputStream2);
                                        com.taobao.sophix.e.b.a(bufferedInputStream);
                                        throw th;
                                    }
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                bufferedInputStream = null;
                            }
                        } catch (IOException e3) {
                            e = e3;
                            bufferedInputStream = null;
                        } catch (Throwable th3) {
                            th = th3;
                            bufferedInputStream = null;
                        }
                        try {
                            byte[] bArr = new byte[1024];
                            for (int i6 = bufferedInputStream.read(bArr); i6 != -1; i6 = bufferedInputStream.read(bArr)) {
                                bufferedOutputStream.write(bArr, 0, i6);
                            }
                            com.taobao.sophix.e.b.a(bufferedOutputStream);
                            com.taobao.sophix.e.b.a(bufferedInputStream);
                            z = true;
                        } catch (IOException e4) {
                            e = e4;
                            bufferedOutputStream2 = bufferedOutputStream;
                            com.taobao.sophix.e.d.a("NativeLibManager", "unZipLibFile", e, "entryName", name, "libName", strSubstring, "numAttempts", Integer.valueOf(i5));
                            com.taobao.sophix.e.b.a(bufferedOutputStream2);
                            com.taobao.sophix.e.b.a(bufferedInputStream);
                        } catch (Throwable th4) {
                            th = th4;
                            bufferedOutputStream2 = bufferedOutputStream;
                            com.taobao.sophix.e.b.a(bufferedOutputStream2);
                            com.taobao.sophix.e.b.a(bufferedInputStream);
                            throw th;
                        }
                        file2 = file;
                        i4 = i5;
                        i3 = 3;
                    }
                    if (!z) {
                        throw new com.taobao.sophix.a.b(PatchStatus.CODE_LOAD_LIB_UNZIP, "unZipLibFile entryName:" + name);
                    }
                }
                file2 = file;
                i = 4;
                i2 = 1;
                i3 = 3;
                c = 2;
            }
        } catch (com.taobao.sophix.a.b e5) {
            throw e5;
        } catch (Throwable th5) {
            throw new com.taobao.sophix.a.b(PatchStatus.CODE_LOAD_LIB_UNDEFINED, th5);
        }
    }

    private static Map<String, String> a(String str) throws com.taobao.sophix.a.b {
        String[] strArr = a;
        if (strArr == null || strArr.length == 0) {
            com.taobao.sophix.e.d.d("NativeLibManager", "getLibPatchMap", "primaryCpuAbis is null");
            throw new com.taobao.sophix.a.b(PatchStatus.CODE_LOAD_LIB_CPUABIS, "primaryCpuAbis is null");
        }
        try {
            HashMap map = new HashMap();
            JSONObject jSONObject = new JSONObject(str);
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray(next);
                String[] strArr2 = a;
                int length = strArr2.length;
                int i = 0;
                while (true) {
                    if (i < length) {
                        String str2 = strArr2[i];
                        for (int i2 = 0; i2 < jSONArrayOptJSONArray.length(); i2++) {
                            String strOptString = jSONArrayOptJSONArray.optString(i2);
                            if (str2.equals(strOptString)) {
                                map.put(next, strOptString);
                                break;
                            }
                        }
                        i++;
                    }
                }
            }
            com.taobao.sophix.e.d.a("NativeLibManager", "getLibPatchMap", "libPatchMap", map);
            return map;
        } catch (JSONException e) {
            throw new com.taobao.sophix.a.b(PatchStatus.CODE_LOAD_LIB_JSON, e);
        }
    }

    private static boolean a(String str, File file, Map<String, String> map) {
        if (!TextUtils.isEmpty(str)) {
            for (Map.Entry<String, String> entry : map.entrySet()) {
                String str2 = entry.getValue() + File.separator + System.mapLibraryName(entry.getKey());
                if (new File(file, str2).exists()) {
                    return false;
                }
                if (str.endsWith(str2)) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0063  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean a(java.lang.String r12, java.io.File r13) throws com.taobao.sophix.a.b {
        /*
            Method dump skipped, instruction units count: 219
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.sophix.b.c.a(java.lang.String, java.io.File):boolean");
    }

    public static void a() throws com.taobao.sophix.a.b {
        try {
            ClassLoader classLoader = c.class.getClassLoader();
            ClassLoader classLoader2 = b.b.getClassLoader();
            if ((classLoader instanceof BaseDexClassLoader) && classLoader2.getClass().getName().startsWith("com.taobao.sophix")) {
                String str = (String) g.a(BaseDexClassLoader.class, "getLdLibraryPath", new Class[0]).invoke(classLoader, new Object[0]);
                if (Build.VERSION.SDK_INT >= 29) {
                    try {
                        Class<?> cls = Class.forName("com.android.internal.os.ClassLoaderFactory");
                        com.taobao.sophix.e.d.c("NativeLibManager", "com.android.internal.os.ClassLoaderFactory exits", new Object[0]);
                        for (Method method : cls.getDeclaredMethods()) {
                            com.taobao.sophix.e.d.c("NativeLibManager", "method name: ", method.getName());
                            Class<?>[] parameterTypes = method.getParameterTypes();
                            Parameter[] parameters = method.getParameters();
                            for (int i = 0; i < method.getParameterCount(); i++) {
                                com.taobao.sophix.e.d.c("NativeLibManager", "param[" + i + "]: ", parameterTypes[i], " ", parameters[i]);
                            }
                        }
                    } catch (Throwable unused) {
                        com.taobao.sophix.e.d.d("NativeLibManager", "com.android.internal.os.ClassLoaderFactory not exits", new Object[0]);
                    }
                    g.a(Class.forName("com.android.internal.os.ClassLoaderFactory"), "createClassloaderNamespace", ClassLoader.class, Integer.TYPE, String.class, String.class, Boolean.TYPE, String.class).invoke(null, classLoader2, 14, str, null, false, null);
                    return;
                }
                if (Build.VERSION.SDK_INT >= 27) {
                    g.a(Class.forName("com.android.internal.os.ClassLoaderFactory"), "createClassloaderNamespace", ClassLoader.class, Integer.TYPE, String.class, String.class, Boolean.TYPE, Boolean.TYPE).invoke(null, classLoader2, 14, str, null, false, false);
                    return;
                } else if (Build.VERSION.SDK_INT >= 24) {
                    g.a(Class.forName("com.android.internal.os.PathClassLoaderFactory"), "createClassloaderNamespace", ClassLoader.class, Integer.TYPE, String.class, String.class, Boolean.TYPE).invoke(null, classLoader2, 14, str, null, false);
                    return;
                } else {
                    com.taobao.sophix.e.d.a("NativeLibManager", "classloader has processed it", new Object[0]);
                    return;
                }
            }
            com.taobao.sophix.e.d.a("NativeLibManager", "no need to process ld path", new Object[0]);
        } catch (Throwable th) {
            throw new com.taobao.sophix.a.b(PatchStatus.CODE_LOAD_LIB_NS, th);
        }
    }

    private void a(Object obj, String str, Object obj2) throws Exception {
        Field fieldA = a(obj, str);
        Object[] objArr = (Object[]) fieldA.get(obj);
        Object[] objArr2 = (Object[]) Array.newInstance(objArr.getClass().getComponentType(), objArr.length + 1);
        objArr2[0] = obj2;
        System.arraycopy(objArr, 0, objArr2, 1, objArr.length);
        fieldA.set(obj, objArr2);
    }

    private void b(Object obj, String str, Object obj2) {
        ((List) a(obj, str).get(obj)).add(0, obj2);
    }

    private Object a(File file) throws Exception {
        Constructor constructorA = g.a(Class.forName("dalvik.system.DexPathList$Element"), File.class, Boolean.TYPE, File.class, DexFile.class);
        if (constructorA != null) {
            return constructorA.newInstance(file, true, null, null);
        }
        throw new Exception("make nativeElement fail no such constructor");
    }

    private Object b(File file) throws Exception {
        Constructor constructorA = g.a(Class.forName("dalvik.system.DexPathList$NativeLibraryElement"), File.class);
        if (constructorA != null) {
            constructorA.setAccessible(true);
            return constructorA.newInstance(file);
        }
        throw new Exception("make nativeElement fail no such constructor");
    }

    private Field a(Object obj, String str) throws Exception {
        for (Class<?> superclass = obj.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
            try {
                return g.a(superclass, str);
            } catch (NoSuchFieldException unused) {
            }
        }
        throw new Exception("Field " + str + " not found in " + obj.getClass());
    }
}
