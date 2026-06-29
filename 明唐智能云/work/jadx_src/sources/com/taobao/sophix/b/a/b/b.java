package com.taobao.sophix.b.a.b;

import android.os.Build;
import com.taobao.sophix.core.dex.SophixNative;
import com.taobao.sophix.core.dex.hot.MethodReplace;
import com.taobao.sophix.e.d;
import com.taobao.sophix.e.h;
import dalvik.system.DexFile;
import java.io.File;
import java.io.IOException;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.Enumeration;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class b implements com.taobao.sophix.b.a.a {
    private static boolean a = true;
    private a b = new a(com.taobao.sophix.b.b.b.getClassLoader());

    static {
        if (Build.VERSION.SDK_INT >= 21 && (Build.VERSION.SDK_INT == 21 || Build.VERSION.SDK_INT == 22)) {
            for (String str : Build.SUPPORTED_64_BIT_ABIS) {
                if (str.equals("arm64-v8a")) {
                    a = false;
                }
            }
        }
        a = SophixNative.initHotNative();
    }

    public static boolean a() {
        d.c("HotDexManager", "isSupport", Boolean.valueOf(a));
        return a;
    }

    @Override // com.taobao.sophix.b.a.a
    public boolean a(File file) throws com.taobao.sophix.a.b {
        boolean z;
        Class<?> cls;
        d.c("HotDexManager", "patch", "sdk", Integer.valueOf(Build.VERSION.SDK_INT));
        File file2 = new File(file.getParentFile(), "hotfix-patch.odex");
        if (!file2.exists()) {
            z = true;
        } else if (h.b(file2)) {
            d.b("HotDexManager", "patch", "verifyOpt odex is legal");
            z = false;
        } else {
            d.d("HotDexManager", "patch", "verifyOpt fail, try to delete opt file.");
            if (!file2.delete()) {
                d.e("HotDexManager", "patch", "verifyOpt fail to delete opt file.");
                throw new com.taobao.sophix.a.b(80, "verifyOpt fail to delete opt file");
            }
            z = true;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        try {
            DexFile dexFileLoadDex = DexFile.loadDex(file.getPath(), file2.getAbsolutePath(), 0);
            this.b.a(dexFileLoadDex);
            d.c("HotDexManager", "patch", "loadDex time consumed(ms)", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
            if (z) {
                h.c(file2);
            }
            Enumeration<String> enumerationEntries = dexFileLoadDex.entries();
            while (enumerationEntries.hasMoreElements()) {
                String strNextElement = enumerationEntries.nextElement();
                try {
                    cls = Class.forName(strNextElement, true, com.taobao.sophix.b.b.b.getClassLoader());
                } catch (Throwable unused) {
                }
                try {
                    Class<?> cls2 = Class.forName(strNextElement, true, this.b);
                    for (Constructor<?> constructor : cls2.getDeclaredConstructors()) {
                        if (constructor.getAnnotation(MethodReplace.class) != null) {
                            try {
                                Constructor<?> declaredConstructor = cls.getDeclaredConstructor(a(constructor.getParameterTypes()));
                                d.c("HotDexManager", "patch replaceMethod", "oldConstructor", declaredConstructor, "newConstructor", constructor);
                                SophixNative.replaceMethod(declaredConstructor, constructor);
                            } catch (NoSuchMethodException e) {
                                throw new com.taobao.sophix.a.b(83, e);
                            }
                        }
                    }
                    for (Method method : cls2.getDeclaredMethods()) {
                        if (method.getAnnotation(MethodReplace.class) != null) {
                            try {
                                Method declaredMethod = cls.getDeclaredMethod(method.getName(), a(method.getParameterTypes()));
                                d.c("HotDexManager", "patch replaceMethod", "oldMethod", declaredMethod, "newMethod", method);
                                SophixNative.replaceMethod(declaredMethod, method);
                            } catch (NoSuchMethodException e2) {
                                throw new com.taobao.sophix.a.b(84, e2);
                            }
                        }
                    }
                } catch (ClassNotFoundException e3) {
                    throw new com.taobao.sophix.a.b(82, e3);
                }
            }
            return true;
        } catch (IOException e4) {
            throw new com.taobao.sophix.a.b(81, e4);
        }
    }

    private Class<?>[] a(Class<?>[] clsArr) {
        Class<?>[] clsArr2 = new Class[clsArr.length];
        for (int i = 0; i != clsArr.length; i++) {
            Class<?> cls = clsArr[i];
            try {
                cls = Class.forName(cls.getName());
            } catch (ClassNotFoundException unused) {
            }
            clsArr2[i] = cls;
        }
        return clsArr2;
    }
}
