package com.amap.api.col.p0003l;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import java.lang.annotation.Annotation;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: DBOperation.java */
/* JADX INFO: loaded from: classes.dex */
public final class hh {
    private static Map<Class<? extends hg>, hg> d = new HashMap();
    private hk a;
    private SQLiteDatabase b;
    private hg c;

    public static synchronized hg a(Class<? extends hg> cls) throws IllegalAccessException, InstantiationException {
        if (d.get(cls) == null) {
            d.put(cls, cls.newInstance());
        }
        return d.get(cls);
    }

    public hh(Context context, hg hgVar) {
        try {
            this.a = new hk(context.getApplicationContext(), hgVar.b(), hgVar.c(), hgVar);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        this.c = hgVar;
    }

    public final <T> void a(String str, Class<T> cls) {
        synchronized (this.c) {
            String strA = a(b((Class) cls));
            if (TextUtils.isEmpty(strA)) {
                return;
            }
            SQLiteDatabase sQLiteDatabaseB = b();
            this.b = sQLiteDatabaseB;
            if (sQLiteDatabaseB == null) {
                return;
            }
            try {
                sQLiteDatabaseB.delete(strA, str, null);
            } catch (Throwable th) {
                try {
                    gv.a(th, "dbs", "dld");
                    if (this.b != null) {
                        this.b.close();
                    }
                } catch (Throwable th2) {
                    if (this.b != null) {
                        this.b.close();
                        this.b = null;
                    }
                    throw th2;
                }
            }
            if (this.b != null) {
                this.b.close();
                this.b = null;
            }
        }
    }

    private <T> void a(String str, Object obj) {
        synchronized (this.c) {
            if (obj == null) {
                return;
            }
            hi hiVarB = b((Class) obj.getClass());
            String strA = a(hiVarB);
            if (TextUtils.isEmpty(strA)) {
                return;
            }
            ContentValues contentValuesA = a(obj, hiVarB);
            SQLiteDatabase sQLiteDatabaseB = b();
            this.b = sQLiteDatabaseB;
            if (sQLiteDatabaseB == null) {
                return;
            }
            try {
                sQLiteDatabaseB.update(strA, contentValuesA, str, null);
            } catch (Throwable th) {
                try {
                    gv.a(th, "dbs", "udd");
                    if (this.b != null) {
                        this.b.close();
                    }
                } catch (Throwable th2) {
                    if (this.b != null) {
                        this.b.close();
                        this.b = null;
                    }
                    throw th2;
                }
            }
            if (this.b != null) {
                this.b.close();
                this.b = null;
            }
        }
    }

    private <T> void b(String str, Object obj) {
        a(str, obj);
    }

    public final void a(Object obj, String str) {
        synchronized (this.c) {
            List listB = b(str, (Class) obj.getClass());
            if (listB == null || listB.size() == 0) {
                a(obj);
            } else {
                b(str, obj);
            }
        }
    }

    private <T> void a(T t) {
        b(t);
    }

    private <T> void b(T t) {
        synchronized (this.c) {
            SQLiteDatabase sQLiteDatabaseB = b();
            this.b = sQLiteDatabaseB;
            if (sQLiteDatabaseB == null) {
                return;
            }
            try {
                a(sQLiteDatabaseB, t);
            } catch (Throwable th) {
                try {
                    gv.a(th, "dbs", "itd");
                    if (this.b != null) {
                        this.b.close();
                    }
                } catch (Throwable th2) {
                    if (this.b != null) {
                        this.b.close();
                        this.b = null;
                    }
                    throw th2;
                }
            }
            if (this.b != null) {
                this.b.close();
                this.b = null;
            }
        }
    }

    private static <T> void a(SQLiteDatabase sQLiteDatabase, T t) {
        hi hiVarB = b((Class) t.getClass());
        String strA = a(hiVarB);
        if (TextUtils.isEmpty(strA) || t == null || sQLiteDatabase == null) {
            return;
        }
        sQLiteDatabase.insert(strA, null, a(t, hiVarB));
    }

    public final <T> void a(List<T> list) {
        String str;
        String str2;
        synchronized (this.c) {
            if (list.size() == 0) {
                return;
            }
            SQLiteDatabase sQLiteDatabaseB = b();
            this.b = sQLiteDatabaseB;
            if (sQLiteDatabaseB == null) {
                return;
            }
            try {
                sQLiteDatabaseB.beginTransaction();
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    a(this.b, it.next());
                }
                this.b.setTransactionSuccessful();
                try {
                    this.b.close();
                    this.b = null;
                } catch (Throwable th) {
                    th = th;
                    str = "dbs";
                    str2 = "ild";
                    gv.a(th, str, str2);
                }
            } catch (Throwable th2) {
                try {
                    gv.a(th2, "dbs", "ild");
                    try {
                        if (this.b.inTransaction()) {
                            this.b.endTransaction();
                        }
                    } catch (Throwable th3) {
                        gv.a(th3, "dbs", "ild");
                    }
                    try {
                        this.b.close();
                        this.b = null;
                    } catch (Throwable th4) {
                        th = th4;
                        str = "dbs";
                        str2 = "ild";
                        gv.a(th, str, str2);
                    }
                } finally {
                    try {
                    } catch (Throwable th5) {
                        gv.a(th5, "dbs", "ild");
                    }
                    if (this.b.inTransaction()) {
                        this.b.endTransaction();
                        try {
                            this.b.close();
                            this.b = null;
                            throw th;
                        } catch (Throwable th6) {
                            gv.a(th6, "dbs", "ild");
                        }
                    }
                    this.b.close();
                    this.b = null;
                    throw th;
                }
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:106:? A[Catch: all -> 0x00e6, SYNTHETIC, TryCatch #6 {, blocks: (B:4:0x0003, B:6:0x0014, B:7:0x001a, B:9:0x001e, B:28:0x0060, B:27:0x0059, B:21:0x0045, B:63:0x00be, B:45:0x008f, B:38:0x0077, B:56:0x00a5, B:77:0x00e3, B:76:0x00dc, B:70:0x00c8, B:78:0x00e4, B:51:0x0097, B:53:0x00a0, B:18:0x0040, B:35:0x0072, B:67:0x00c3, B:22:0x004c, B:24:0x0050, B:71:0x00cf, B:73:0x00d3), top: B:94:0x0003, inners: #0, #2, #3, #5, #7, #9, #11 }] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0050 A[Catch: all -> 0x0058, TRY_LEAVE, TryCatch #9 {all -> 0x0058, blocks: (B:22:0x004c, B:24:0x0050), top: B:99:0x004c, outer: #6 }] */
    /* JADX WARN: Removed duplicated region for block: B:73:0x00d3 A[Catch: all -> 0x00db, TRY_LEAVE, TryCatch #11 {all -> 0x00db, blocks: (B:71:0x00cf, B:73:0x00d3), top: B:103:0x00cf, outer: #6 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private <T> java.util.List<T> c(java.lang.String r13, java.lang.Class<T> r14) {
        /*
            Method dump skipped, instruction units count: 233
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.p0003l.hh.c(java.lang.String, java.lang.Class):java.util.List");
    }

    public final <T> List<T> b(String str, Class<T> cls) {
        return c(str, cls);
    }

    private static <T> T a(Cursor cursor, Class<T> cls, hi hiVar) throws IllegalAccessException, NoSuchMethodException, InstantiationException, InvocationTargetException {
        Field[] fieldArrA = a((Class<?>) cls, hiVar.b());
        Constructor<T> declaredConstructor = cls.getDeclaredConstructor(new Class[0]);
        declaredConstructor.setAccessible(true);
        T tNewInstance = declaredConstructor.newInstance(new Object[0]);
        for (Field field : fieldArrA) {
            field.setAccessible(true);
            Annotation annotation = field.getAnnotation(hj.class);
            if (annotation != null) {
                hj hjVar = (hj) annotation;
                int iB = hjVar.b();
                int columnIndex = cursor.getColumnIndex(hjVar.a());
                switch (iB) {
                    case 1:
                        field.set(tNewInstance, Short.valueOf(cursor.getShort(columnIndex)));
                        break;
                    case 2:
                        field.set(tNewInstance, Integer.valueOf(cursor.getInt(columnIndex)));
                        break;
                    case 3:
                        field.set(tNewInstance, Float.valueOf(cursor.getFloat(columnIndex)));
                        break;
                    case 4:
                        field.set(tNewInstance, Double.valueOf(cursor.getDouble(columnIndex)));
                        break;
                    case 5:
                        field.set(tNewInstance, Long.valueOf(cursor.getLong(columnIndex)));
                        break;
                    case 6:
                        field.set(tNewInstance, cursor.getString(columnIndex));
                        break;
                    case 7:
                        field.set(tNewInstance, cursor.getBlob(columnIndex));
                        break;
                }
            }
        }
        return tNewInstance;
    }

    private static void a(Object obj, Field field, ContentValues contentValues) {
        Annotation annotation = field.getAnnotation(hj.class);
        if (annotation == null) {
        }
        hj hjVar = (hj) annotation;
        try {
            switch (hjVar.b()) {
                case 1:
                    contentValues.put(hjVar.a(), Short.valueOf(field.getShort(obj)));
                    break;
                case 2:
                    contentValues.put(hjVar.a(), Integer.valueOf(field.getInt(obj)));
                    break;
                case 3:
                    contentValues.put(hjVar.a(), Float.valueOf(field.getFloat(obj)));
                    break;
                case 4:
                    contentValues.put(hjVar.a(), Double.valueOf(field.getDouble(obj)));
                    break;
                case 5:
                    contentValues.put(hjVar.a(), Long.valueOf(field.getLong(obj)));
                    break;
                case 6:
                    contentValues.put(hjVar.a(), (String) field.get(obj));
                    break;
                case 7:
                    contentValues.put(hjVar.a(), (byte[]) field.get(obj));
                    break;
            }
        } catch (IllegalAccessException e) {
            e.printStackTrace();
        }
    }

    private static ContentValues a(Object obj, hi hiVar) {
        ContentValues contentValues = new ContentValues();
        for (Field field : a(obj.getClass(), hiVar.b())) {
            field.setAccessible(true);
            a(obj, field, contentValues);
        }
        return contentValues;
    }

    private static Field[] a(Class<?> cls, boolean z) {
        if (cls == null) {
            return null;
        }
        if (z) {
            return cls.getSuperclass().getDeclaredFields();
        }
        return cls.getDeclaredFields();
    }

    private SQLiteDatabase a() {
        try {
            if (this.b == null) {
                this.b = this.a.getReadableDatabase();
            }
        } catch (Throwable th) {
            gv.a(th, "dbs", "grd");
        }
        return this.b;
    }

    private SQLiteDatabase b() {
        try {
            if (this.b == null || this.b.isReadOnly()) {
                if (this.b != null) {
                    this.b.close();
                }
                this.b = this.a.getWritableDatabase();
            }
        } catch (Throwable th) {
            gv.a(th, "dbs", "gwd");
        }
        return this.b;
    }

    private static <T> String a(hi hiVar) {
        if (hiVar == null) {
            return null;
        }
        return hiVar.a();
    }

    private static <T> hi b(Class<T> cls) {
        Annotation annotation = cls.getAnnotation(hi.class);
        if (annotation != null) {
            return (hi) annotation;
        }
        return null;
    }
}
