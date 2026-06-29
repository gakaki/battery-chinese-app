package com.taobao.sophix.b.a.b;

import com.taobao.sophix.e.d;
import com.taobao.sophix.e.g;
import dalvik.system.DexFile;
import java.io.File;
import java.lang.reflect.Method;
import java.net.URL;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
class a extends ClassLoader {
    private Method a;
    private Method b;
    private ClassLoader c;
    private DexFile d;

    public a(ClassLoader classLoader) throws com.taobao.sophix.a.b {
        super(classLoader);
        this.c = classLoader;
        try {
            this.b = g.a(ClassLoader.class, "findLibrary", String.class);
            this.a = g.a(ClassLoader.class, "findResource", String.class);
        } catch (NoSuchMethodException e) {
            throw new com.taobao.sophix.a.b(84, e);
        }
    }

    public void a(DexFile dexFile) {
        this.d = dexFile;
    }

    @Override // java.lang.ClassLoader
    public Class<?> loadClass(String str) {
        Class<?> clsFindLoadedClass = findLoadedClass(str);
        if (clsFindLoadedClass != null && clsFindLoadedClass.getClassLoader() == this) {
            return clsFindLoadedClass;
        }
        Class<?> clsLoadClass = this.d.loadClass(str, this);
        if (clsLoadClass != null) {
            d.b("HotClassLoader", "loadClass", "clazzPatch", str);
            return clsLoadClass;
        }
        return getParent().loadClass(str);
    }

    @Override // java.lang.ClassLoader
    protected String findLibrary(String str) {
        try {
            File file = new File(com.taobao.sophix.b.b.e, "lib" + str + ".so");
            if (!file.exists()) {
                com.taobao.sophix.e.b.a(new File((String) this.b.invoke(getParent(), str)), file);
            }
            return file.getAbsolutePath();
        } catch (Throwable th) {
            d.b("HotClassLoader", "findLibrary", th, new Object[0]);
            return null;
        }
    }

    @Override // java.lang.ClassLoader
    public URL findResource(String str) {
        try {
            return (URL) this.a.invoke(this.c, str);
        } catch (Exception e) {
            d.b("HotClassLoader", "findResource", e, new Object[0]);
            return null;
        }
    }

    @Override // java.lang.ClassLoader
    public Package getPackage(String str) {
        Package packageDefinePackage;
        if (str == null || str.isEmpty()) {
            return null;
        }
        synchronized (this) {
            packageDefinePackage = super.getPackage(str);
            if (packageDefinePackage == null) {
                packageDefinePackage = definePackage(str, "Unknown", "0.0", "Unknown", "Unknown", "0.0", "Unknown", null);
            }
        }
        return packageDefinePackage;
    }
}
