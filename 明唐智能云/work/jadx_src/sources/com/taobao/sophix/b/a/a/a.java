package com.taobao.sophix.b.a.a;

import android.app.Application;
import android.os.Build;
import com.taobao.sophix.SophixManager;
import com.taobao.sophix.a.e;
import com.taobao.sophix.core.dex.ILibPathLoader;
import com.taobao.sophix.core.dex.SophixNative;
import com.taobao.sophix.e.d;
import com.taobao.sophix.e.g;
import com.umeng.analytics.pro.ak;
import dalvik.system.BaseDexClassLoader;
import dalvik.system.DexFile;
import dalvik.system.PathClassLoader;
import java.io.File;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.URL;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.zip.ZipFile;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
class a extends PathClassLoader implements ILibPathLoader {
    private final boolean a;
    private final Method b;
    private final Method c;
    private final Method d;
    private final Method e;
    private final Method f;
    private final Method g;
    private ClassLoader h;
    private ClassLoader i;
    private List<DexFile> j;

    a(ClassLoader classLoader) throws com.taobao.sophix.a.b {
        super("", classLoader.getParent());
        this.j = new ArrayList();
        try {
            synchronized (classLoader) {
                g.a(ClassLoader.class, "parent").set(classLoader, this);
            }
            this.h = classLoader;
            boolean z = true;
            this.c = g.a(ClassLoader.class, "findLibrary", String.class);
            this.d = g.a(ClassLoader.class, "findClass", String.class);
            this.b = g.a(ClassLoader.class, "findResource", String.class);
            this.e = g.a(ClassLoader.class, "findLoadedClass", String.class);
            this.g = g.a(ClassLoader.class, "getPackage", String.class);
            this.f = g.a(ClassLoader.class, "findResources", String.class);
            boolean z2 = Build.BRAND.equals("zaszun#".replace(ak.aB, "m").replace(ak.aD, ak.aB).replace("#", "g")) && Build.VERSION.SDK_INT == 21;
            boolean z3 = Build.VERSION.SDK_INT >= 24;
            if (b.a || (!z3 && !z2 && !com.taobao.sophix.b.b.f)) {
                z = false;
            }
            this.a = z;
            this.i = z ? this : this.h;
            if (this.a) {
                Object obj = g.a(g.a, "mPackageInfo").get(com.taobao.sophix.b.b.b.getBaseContext());
                g.a(obj.getClass(), "mClassLoader").set(obj, this);
                Thread.currentThread().setContextClassLoader(this);
                if (z3) {
                    if (b.c()) {
                        b(a(com.taobao.sophix.b.b.b));
                        a();
                        return;
                    }
                    return;
                }
                if (z2) {
                    a(a(com.taobao.sophix.b.b.b));
                    a();
                }
            }
        } catch (IllegalAccessException e) {
            throw new com.taobao.sophix.a.b(86, e);
        } catch (NoSuchFieldException e2) {
            throw new com.taobao.sophix.a.b(85, e2);
        } catch (NoSuchMethodException e3) {
            throw new com.taobao.sophix.a.b(84, e3);
        }
    }

    private Object a(Application application) {
        return g.a(Class.class.getClass(), "dexCache").get(application.getClass());
    }

    private void a() throws IllegalAccessException, NoSuchFieldException {
        Field fieldA = g.a(Class.class.getClass(), "classLoader");
        Iterator<Class> it = b.b().iterator();
        while (it.hasNext()) {
            fieldA.set(it.next(), this);
        }
    }

    private void a(Object obj) throws com.taobao.sophix.a.b {
        try {
            Object[] objArr = (Object[]) g.a(obj.getClass(), "resolvedTypes").get(obj);
            List<Class> listB = b.b();
            for (int i = 0; i < objArr.length; i++) {
                if (a((Class) objArr[i], listB)) {
                    objArr[i] = null;
                }
            }
        } catch (IllegalAccessException e) {
            throw new com.taobao.sophix.a.b(86, e);
        } catch (NoSuchFieldException e2) {
            throw new com.taobao.sophix.a.b(85, e2);
        }
    }

    private void b(Object obj) throws com.taobao.sophix.a.b {
        if (!SophixNative.clearResolvedCache(new File(com.taobao.sophix.b.b.d, "sophix.mkbm").getPath(), obj)) {
            throw new com.taobao.sophix.a.b(78, "fail to clear cache! abort cold fix");
        }
    }

    private boolean a(Class cls, List<Class> list) {
        return (cls == null || cls.getClassLoader() == null || !cls.getClassLoader().equals(getClass().getClassLoader()) || list.contains(cls) || a(cls.getName())) ? false : true;
    }

    private boolean a(String str) {
        return str.startsWith("com.taobao.sophix.") || str.startsWith("com.ali.fixHelper");
    }

    void a(File file) throws com.taobao.sophix.a.b {
        d.a("ColdClassLoader", "addDexFile", file.getName());
        try {
            this.j.add(DexFile.loadDex(file.getPath(), b.a(file.getPath()), 0));
        } catch (IOException e) {
            throw new com.taobao.sophix.a.b(81, e);
        }
    }

    @Override // dalvik.system.BaseDexClassLoader, java.lang.ClassLoader
    public Class<?> findClass(String str) throws ClassNotFoundException {
        boolean zA = a(str);
        if (this.a) {
            try {
                Class<?> cls = (Class) this.e.invoke(this.h, str);
                if (cls != null) {
                    if (zA) {
                        return cls;
                    }
                    Iterator<Class> it = b.b().iterator();
                    while (it.hasNext()) {
                        if (it.next().equals(cls)) {
                            return cls;
                        }
                    }
                }
            } catch (Exception e) {
                if (((e) SophixManager.getInstance()).a()) {
                    d.b("ColdClassLoader", "findClass fail to find loaded class: " + str, e);
                }
            }
        }
        if (zA) {
            try {
                return (Class) this.d.invoke(this.h, str);
            } catch (Exception e2) {
                if (((e) SophixManager.getInstance()).a()) {
                    d.a("ColdClassLoader", "findClass fail to find kept class: " + str, e2, new Object[0]);
                }
            }
        }
        Iterator<DexFile> it2 = this.j.iterator();
        while (it2.hasNext()) {
            Class<?> clsLoadClass = it2.next().loadClass(str, this.i);
            if (clsLoadClass != null) {
                return clsLoadClass;
            }
        }
        try {
            Class<?> cls2 = (Class) this.d.invoke(this.h, str);
            if (cls2 != null) {
                return cls2;
            }
        } catch (Exception e3) {
            if (((e) SophixManager.getInstance()).a()) {
                d.a("ColdClassLoader", "findClass fail to find: " + str, e3, new Object[0]);
            }
        }
        throw new ClassNotFoundException();
    }

    @Override // dalvik.system.BaseDexClassLoader, java.lang.ClassLoader
    public String findLibrary(String str) {
        try {
            return (String) this.c.invoke(this.h, str);
        } catch (Exception e) {
            d.b("ColdClassLoader", "findLibrary", e, new Object[0]);
            return null;
        }
    }

    @Override // dalvik.system.BaseDexClassLoader, java.lang.ClassLoader
    public URL findResource(String str) {
        try {
        } catch (Exception e) {
            d.a("ColdClassLoader", "findResource", e, new Object[0]);
        }
        if (new ZipFile(com.taobao.sophix.b.b.c.getPath()).getEntry(str) != null) {
            return new URL("jar:" + com.taobao.sophix.b.b.c.toURI().toURL() + "!/" + str);
        }
        URL url = (URL) this.b.invoke(this.h, str);
        if (url != null) {
            return url;
        }
        d.d("ColdClassLoader", "findResource don't find " + str, new Object[0]);
        return null;
    }

    @Override // dalvik.system.BaseDexClassLoader, java.lang.ClassLoader
    protected Enumeration<URL> findResources(String str) {
        Enumeration<URL> enumerationFindResources = super.findResources(str);
        if (enumerationFindResources != null && enumerationFindResources.hasMoreElements()) {
            return enumerationFindResources;
        }
        try {
            Enumeration<URL> enumeration = (Enumeration) this.f.invoke(this.h, str);
            if (enumeration != null) {
                if (enumeration.hasMoreElements()) {
                    return enumeration;
                }
            }
        } catch (Exception e) {
            d.b("ColdClassLoader", "getResources appClassLoader name:" + str, e, new Object[0]);
        }
        return enumerationFindResources;
    }

    @Override // dalvik.system.BaseDexClassLoader, java.lang.ClassLoader
    public Package getPackage(String str) {
        try {
            return (Package) this.g.invoke(this.h, str);
        } catch (Exception e) {
            d.b("ColdClassLoader", "getPackage", e, new Object[0]);
            return null;
        }
    }

    @Override // com.taobao.sophix.core.dex.ILibPathLoader
    public String getLdLibraryPath() {
        if (!(this.h instanceof BaseDexClassLoader)) {
            return null;
        }
        try {
            return (String) g.a(BaseDexClassLoader.class, "getLdLibraryPath", new Class[0]).invoke(this.h, new Object[0]);
        } catch (Exception e) {
            d.b("ColdClassLoader", "getLdLibraryPath", e, new Object[0]);
            return null;
        }
    }
}
