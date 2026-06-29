package com.taobao.sophix.b;

import android.app.Application;
import android.content.res.AssetManager;
import android.content.res.Resources;
import android.os.Build;
import android.util.ArrayMap;
import com.taobao.sophix.e.g;
import java.io.File;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class d {
    private Class a;

    public d() throws com.taobao.sophix.a.b {
        try {
            this.a = Class.forName("android.content.res.AssetManager");
        } catch (ClassNotFoundException e) {
            throw new com.taobao.sophix.a.b(82, e);
        }
    }

    public boolean a(File file) throws com.taobao.sophix.a.b {
        String path = file.getPath();
        if (Build.VERSION.SDK_INT >= 21) {
            try {
                a(path);
            } catch (Exception e) {
                throw new com.taobao.sophix.a.b(121, e);
            }
        }
        AssetManager assets = b.b.getAssets();
        synchronized (assets) {
            Method methodA = a("addAssetPath", String.class);
            try {
                if (Build.VERSION.SDK_INT <= 20) {
                    a(assets, methodA, path);
                    methodA.invoke(assets, path);
                    a("ensureStringBlocks", new Class[0]).invoke(assets, new Object[0]);
                } else {
                    methodA.invoke(assets, path);
                }
                try {
                    a();
                } catch (Exception e2) {
                    throw new com.taobao.sophix.a.b(122, e2);
                }
            } catch (Exception e3) {
                throw new com.taobao.sophix.a.b(123, e3);
            }
        }
        return true;
    }

    private void a(String str) throws IllegalAccessException, NoSuchFieldException {
        Object obj = g.a(g.a, "mPackageInfo").get(b.b.getBaseContext());
        Field fieldA = g.a(obj.getClass(), "mSplitResDirs");
        fieldA.set(obj, a((String[]) fieldA.get(obj), str));
    }

    private String[] a(String[] strArr, String str) {
        int length = (strArr != null ? strArr.length : 0) + 1;
        String[] strArr2 = new String[length];
        if (strArr != null) {
            System.arraycopy(strArr, 0, strArr2, 0, strArr.length);
        }
        strArr2[length - 1] = str;
        return strArr2;
    }

    private void a() throws IllegalAccessException, ClassNotFoundException, InvocationTargetException {
        Collection collectionValues;
        if (Build.VERSION.SDK_INT >= 19) {
            Class<?> cls = Class.forName("android.app.ResourcesManager");
            Object objInvoke = g.a(cls, "getInstance", new Class[0]).invoke(null, new Object[0]);
            try {
                collectionValues = ((ArrayMap) g.a(cls, "mActiveResources").get(objInvoke)).values();
            } catch (NoSuchFieldException unused) {
                collectionValues = (Collection) g.a(cls, "mResourceReferences").get(objInvoke);
            }
        } else {
            Class cls2 = g.b;
            Object objInvoke2 = g.a(cls2, "currentActivityThread", new Class[0]).invoke(null, new Object[0]);
            if (objInvoke2 == null) {
                Object obj = g.a(Application.class, "mLoadedApk").get(b.b);
                objInvoke2 = g.a(obj.getClass(), "mActivityThread").get(obj);
            }
            collectionValues = ((HashMap) g.a(cls2, "mActiveResources").get(objInvoke2)).values();
        }
        Iterator it = collectionValues.iterator();
        while (it.hasNext()) {
            Resources resources = (Resources) ((WeakReference) it.next()).get();
            if (resources != null) {
                resources.updateConfiguration(resources.getConfiguration(), resources.getDisplayMetrics());
                com.taobao.sophix.e.d.a("ResourceManager", "update successfully", new Object[0]);
            }
        }
    }

    private void a(AssetManager assetManager, Method method, String str) throws IllegalAccessException, com.taobao.sophix.a.b, InvocationTargetException {
        Method methodA = a("destroy", new Class[0]);
        Method methodA2 = a("getStringBlockCount", new Class[0]);
        Method methodA3 = a("getCookieName", Integer.TYPE);
        Field fieldB = b("mStringBlocks");
        ArrayList<String> arrayList = new ArrayList();
        int iIntValue = ((Integer) methodA2.invoke(assetManager, new Object[0])).intValue();
        int i = 0;
        while (i < iIntValue) {
            i++;
            String str2 = (String) methodA3.invoke(assetManager, Integer.valueOf(i));
            if (!str2.equals(str)) {
                arrayList.add(str2);
            }
        }
        methodA.invoke(assetManager, new Object[0]);
        fieldB.set(assetManager, null);
        try {
            a("init", new Class[0]).invoke(assetManager, new Object[0]);
        } catch (Exception unused) {
            a("init", Boolean.TYPE).invoke(assetManager, false);
        }
        for (String str3 : arrayList) {
            com.taobao.sophix.e.d.a("ResourceManager", "add asset " + str3, new Object[0]);
            method.invoke(assetManager, str3);
        }
    }

    private Method a(String str, Class<?>... clsArr) throws com.taobao.sophix.a.b {
        try {
            return g.a(this.a, str, clsArr);
        } catch (NoSuchMethodException e) {
            throw new com.taobao.sophix.a.b(84, e);
        }
    }

    private Field b(String str) throws com.taobao.sophix.a.b {
        try {
            return g.a(this.a, str);
        } catch (Exception e) {
            throw new com.taobao.sophix.a.b(85, e);
        }
    }
}
