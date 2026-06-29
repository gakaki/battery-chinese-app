package com.amap.api.col.p1093sl;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import java.lang.annotation.Annotation;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kg */
/* JADX INFO: compiled from: DBOperation.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0769kg {

    /* JADX INFO: renamed from: d */
    private static Map<Class<? extends InterfaceC0768kf>, InterfaceC0768kf> f1970d = new HashMap();

    /* JADX INFO: renamed from: a */
    private C0772kj f1971a;

    /* JADX INFO: renamed from: b */
    private SQLiteDatabase f1972b;

    /* JADX INFO: renamed from: c */
    private InterfaceC0768kf f1973c;

    /* JADX INFO: renamed from: a */
    public static synchronized InterfaceC0768kf m2956a(Class<? extends InterfaceC0768kf> cls) throws IllegalAccessException, InstantiationException {
        if (f1970d.get(cls) == null) {
            f1970d.put(cls, cls.newInstance());
        }
        return f1970d.get(cls);
    }

    public C0769kg(Context context, InterfaceC0768kf interfaceC0768kf) {
        try {
            this.f1971a = new C0772kj(context.getApplicationContext(), interfaceC0768kf.mo1141b(), interfaceC0768kf.mo1142c(), interfaceC0768kf);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        this.f1973c = interfaceC0768kf;
    }

    /* JADX INFO: renamed from: a */
    public final <T> void m2970a(String str, Class<T> cls) {
        SQLiteDatabase sQLiteDatabase;
        synchronized (this.f1973c) {
            String strM2958a = m2958a(m2965b((Class) cls));
            if (TextUtils.isEmpty(strM2958a)) {
                return;
            }
            SQLiteDatabase sQLiteDatabaseM2964b = m2964b();
            this.f1972b = sQLiteDatabaseM2964b;
            if (sQLiteDatabaseM2964b == null) {
                return;
            }
            try {
                sQLiteDatabaseM2964b.delete(strM2958a, str, null);
                sQLiteDatabase = this.f1972b;
            } catch (Throwable th) {
                try {
                    C0756ju.m2870a(th, "dbs", "dld");
                    SQLiteDatabase sQLiteDatabase2 = this.f1972b;
                    if (sQLiteDatabase2 != null) {
                        sQLiteDatabase2.close();
                    }
                } catch (Throwable th2) {
                    SQLiteDatabase sQLiteDatabase3 = this.f1972b;
                    if (sQLiteDatabase3 != null) {
                        sQLiteDatabase3.close();
                        this.f1972b = null;
                    }
                    throw th2;
                }
            }
            if (sQLiteDatabase != null) {
                sQLiteDatabase.close();
                this.f1972b = null;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private <T> void m2962a(String str, Object obj) {
        SQLiteDatabase sQLiteDatabase;
        synchronized (this.f1973c) {
            if (obj == null) {
                return;
            }
            InterfaceC0770kh interfaceC0770khM2965b = m2965b((Class) obj.getClass());
            String strM2958a = m2958a(interfaceC0770khM2965b);
            if (TextUtils.isEmpty(strM2958a)) {
                return;
            }
            ContentValues contentValuesM2954a = m2954a(obj, interfaceC0770khM2965b);
            SQLiteDatabase sQLiteDatabaseM2964b = m2964b();
            this.f1972b = sQLiteDatabaseM2964b;
            if (sQLiteDatabaseM2964b == null) {
                return;
            }
            try {
                sQLiteDatabaseM2964b.update(strM2958a, contentValuesM2954a, str, null);
                sQLiteDatabase = this.f1972b;
            } catch (Throwable th) {
                try {
                    C0756ju.m2870a(th, "dbs", "udd");
                    SQLiteDatabase sQLiteDatabase2 = this.f1972b;
                    if (sQLiteDatabase2 != null) {
                        sQLiteDatabase2.close();
                    }
                } catch (Throwable th2) {
                    SQLiteDatabase sQLiteDatabase3 = this.f1972b;
                    if (sQLiteDatabase3 != null) {
                        sQLiteDatabase3.close();
                        this.f1972b = null;
                    }
                    throw th2;
                }
            }
            if (sQLiteDatabase != null) {
                sQLiteDatabase.close();
                this.f1972b = null;
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private <T> void m2967b(String str, Object obj) {
        m2962a(str, obj);
    }

    /* JADX INFO: renamed from: a */
    public final void m2969a(Object obj, String str) {
        synchronized (this.f1973c) {
            List listM2972b = m2972b(str, (Class) obj.getClass());
            if (listM2972b == null || listM2972b.size() == 0) {
                m2960a(obj);
            } else {
                m2967b(str, obj);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private <T> void m2960a(T t) {
        m2966b(t);
    }

    /* JADX INFO: renamed from: b */
    private <T> void m2966b(T t) {
        SQLiteDatabase sQLiteDatabase;
        synchronized (this.f1973c) {
            SQLiteDatabase sQLiteDatabaseM2964b = m2964b();
            this.f1972b = sQLiteDatabaseM2964b;
            if (sQLiteDatabaseM2964b == null) {
                return;
            }
            try {
                m2959a(sQLiteDatabaseM2964b, t);
                sQLiteDatabase = this.f1972b;
            } catch (Throwable th) {
                try {
                    C0756ju.m2870a(th, "dbs", "itd");
                    SQLiteDatabase sQLiteDatabase2 = this.f1972b;
                    if (sQLiteDatabase2 != null) {
                        sQLiteDatabase2.close();
                    }
                } catch (Throwable th2) {
                    SQLiteDatabase sQLiteDatabase3 = this.f1972b;
                    if (sQLiteDatabase3 != null) {
                        sQLiteDatabase3.close();
                        this.f1972b = null;
                    }
                    throw th2;
                }
            }
            if (sQLiteDatabase != null) {
                sQLiteDatabase.close();
                this.f1972b = null;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static <T> void m2959a(SQLiteDatabase sQLiteDatabase, T t) {
        InterfaceC0770kh interfaceC0770khM2965b = m2965b((Class) t.getClass());
        String strM2958a = m2958a(interfaceC0770khM2965b);
        if (TextUtils.isEmpty(strM2958a) || t == null || sQLiteDatabase == null) {
            return;
        }
        sQLiteDatabase.insert(strM2958a, null, m2954a(t, interfaceC0770khM2965b));
    }

    /* JADX INFO: renamed from: a */
    public final <T> void m2971a(List<T> list) {
        String str;
        String str2;
        synchronized (this.f1973c) {
            if (list.size() == 0) {
                return;
            }
            SQLiteDatabase sQLiteDatabaseM2964b = m2964b();
            this.f1972b = sQLiteDatabaseM2964b;
            if (sQLiteDatabaseM2964b == null) {
                return;
            }
            try {
                sQLiteDatabaseM2964b.beginTransaction();
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    m2959a(this.f1972b, it.next());
                }
                this.f1972b.setTransactionSuccessful();
                try {
                    this.f1972b.close();
                    this.f1972b = null;
                } catch (Throwable th) {
                    th = th;
                    str = "dbs";
                    str2 = "ild";
                    C0756ju.m2870a(th, str, str2);
                }
            } catch (Throwable th2) {
                try {
                    C0756ju.m2870a(th2, "dbs", "ild");
                    try {
                        if (this.f1972b.inTransaction()) {
                            this.f1972b.endTransaction();
                        }
                    } catch (Throwable th3) {
                        C0756ju.m2870a(th3, "dbs", "ild");
                    }
                    try {
                        this.f1972b.close();
                        this.f1972b = null;
                    } catch (Throwable th4) {
                        th = th4;
                        str = "dbs";
                        str2 = "ild";
                        C0756ju.m2870a(th, str, str2);
                    }
                } finally {
                    try {
                    } catch (Throwable th5) {
                        C0756ju.m2870a(th5, "dbs", "ild");
                    }
                    if (this.f1972b.inTransaction()) {
                        this.f1972b.endTransaction();
                        try {
                            this.f1972b.close();
                            this.f1972b = null;
                            throw th;
                        } catch (Throwable th6) {
                            C0756ju.m2870a(th6, "dbs", "ild");
                        }
                    }
                    this.f1972b.close();
                    this.f1972b = null;
                    throw th;
                }
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:108:? A[Catch: all -> 0x00de, SYNTHETIC, TryCatch #10 {, blocks: (B:4:0x0003, B:6:0x0014, B:7:0x001a, B:9:0x001e, B:28:0x005e, B:27:0x0057, B:21:0x0045, B:63:0x00b8, B:45:0x008b, B:38:0x0075, B:56:0x00a1, B:77:0x00db, B:76:0x00d4, B:70:0x00c2, B:78:0x00dc, B:53:0x009c, B:67:0x00bd, B:71:0x00c9, B:73:0x00cd, B:35:0x0070, B:18:0x0040, B:22:0x004c, B:24:0x0050, B:51:0x0093), top: B:105:0x0003, inners: #0, #1, #4, #5, #6, #8, #9 }] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0050 A[Catch: all -> 0x0056, TRY_LEAVE, TryCatch #8 {all -> 0x0056, blocks: (B:22:0x004c, B:24:0x0050), top: B:101:0x004c, outer: #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:73:0x00cd A[Catch: all -> 0x00d3, TRY_LEAVE, TryCatch #4 {all -> 0x00d3, blocks: (B:71:0x00c9, B:73:0x00cd), top: B:93:0x00c9, outer: #10 }] */
    /* JADX INFO: renamed from: c */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private <T> List<T> m2968c(String str, Class<T> cls) {
        Cursor cursorQuery;
        SQLiteDatabase sQLiteDatabase;
        String str2;
        String str3;
        SQLiteDatabase sQLiteDatabase2;
        synchronized (this.f1973c) {
            ArrayList arrayList = new ArrayList();
            InterfaceC0770kh interfaceC0770khM2965b = m2965b((Class) cls);
            String strM2958a = m2958a(interfaceC0770khM2965b);
            if (this.f1972b == null) {
                this.f1972b = m2955a();
            }
            if (this.f1972b == null || TextUtils.isEmpty(strM2958a) || str == null) {
                return arrayList;
            }
            try {
                cursorQuery = this.f1972b.query(strM2958a, null, str, null, null, null, null);
            } catch (Throwable th) {
                th = th;
                cursorQuery = null;
            }
            try {
            } catch (Throwable th2) {
                th = th2;
                try {
                    C0756ju.m2870a(th, "dbs", "sld");
                    if (cursorQuery != null) {
                        try {
                            cursorQuery.close();
                        } catch (Throwable th3) {
                            C0756ju.m2870a(th3, "dbs", "sld");
                        }
                    }
                    try {
                        SQLiteDatabase sQLiteDatabase3 = this.f1972b;
                        if (sQLiteDatabase3 != null) {
                            sQLiteDatabase3.close();
                            this.f1972b = null;
                        }
                    } catch (Throwable th4) {
                        th = th4;
                        str2 = "dbs";
                        str3 = "sld";
                        C0756ju.m2870a(th, str2, str3);
                    }
                } finally {
                    if (cursorQuery != null) {
                        try {
                            cursorQuery.close();
                        } catch (Throwable th5) {
                            C0756ju.m2870a(th5, "dbs", "sld");
                        }
                        try {
                            sQLiteDatabase = this.f1972b;
                            if (sQLiteDatabase != null) {
                                throw th;
                            }
                            sQLiteDatabase.close();
                            this.f1972b = null;
                            throw th;
                        } catch (Throwable th6) {
                            C0756ju.m2870a(th6, "dbs", "sld");
                        }
                    }
                    sQLiteDatabase = this.f1972b;
                    if (sQLiteDatabase != null) {
                    }
                }
            }
            if (cursorQuery != null) {
                while (cursorQuery.moveToNext()) {
                    arrayList.add(m2957a(cursorQuery, cls, interfaceC0770khM2965b));
                }
                try {
                    SQLiteDatabase sQLiteDatabase4 = this.f1972b;
                    if (sQLiteDatabase4 != null) {
                        sQLiteDatabase4.close();
                        this.f1972b = null;
                    }
                } catch (Throwable th7) {
                    th = th7;
                    str2 = "dbs";
                    str3 = "sld";
                    C0756ju.m2870a(th, str2, str3);
                }
                return arrayList;
            }
            this.f1972b.close();
            this.f1972b = null;
            if (cursorQuery == null) {
                sQLiteDatabase2 = this.f1972b;
                if (sQLiteDatabase2 != null) {
                }
                return arrayList;
            }
            try {
                cursorQuery.close();
            } catch (Throwable th8) {
                C0756ju.m2870a(th8, "dbs", "sld");
            }
            try {
                sQLiteDatabase2 = this.f1972b;
                if (sQLiteDatabase2 != null) {
                    sQLiteDatabase2.close();
                    this.f1972b = null;
                }
            } catch (Throwable th9) {
                C0756ju.m2870a(th9, "dbs", "sld");
            }
            return arrayList;
        }
    }

    /* JADX INFO: renamed from: b */
    public final <T> List<T> m2972b(String str, Class<T> cls) {
        return m2968c(str, cls);
    }

    /* JADX INFO: renamed from: a */
    private static <T> T m2957a(Cursor cursor, Class<T> cls, InterfaceC0770kh interfaceC0770kh) throws IllegalAccessException, NoSuchMethodException, InstantiationException, InvocationTargetException {
        Field[] fieldArrM2963a = m2963a((Class<?>) cls, interfaceC0770kh.m2974b());
        Constructor<T> declaredConstructor = cls.getDeclaredConstructor(new Class[0]);
        declaredConstructor.setAccessible(true);
        T tNewInstance = declaredConstructor.newInstance(new Object[0]);
        for (Field field : fieldArrM2963a) {
            field.setAccessible(true);
            Annotation annotation = field.getAnnotation(InterfaceC0771ki.class);
            if (annotation != null) {
                InterfaceC0771ki interfaceC0771ki = (InterfaceC0771ki) annotation;
                int iM2976b = interfaceC0771ki.m2976b();
                int columnIndex = cursor.getColumnIndex(interfaceC0771ki.m2975a());
                switch (iM2976b) {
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

    /* JADX INFO: renamed from: a */
    private static void m2961a(Object obj, Field field, ContentValues contentValues) {
        Annotation annotation = field.getAnnotation(InterfaceC0771ki.class);
        if (annotation == null) {
        }
        InterfaceC0771ki interfaceC0771ki = (InterfaceC0771ki) annotation;
        try {
            switch (interfaceC0771ki.m2976b()) {
                case 1:
                    contentValues.put(interfaceC0771ki.m2975a(), Short.valueOf(field.getShort(obj)));
                    break;
                case 2:
                    contentValues.put(interfaceC0771ki.m2975a(), Integer.valueOf(field.getInt(obj)));
                    break;
                case 3:
                    contentValues.put(interfaceC0771ki.m2975a(), Float.valueOf(field.getFloat(obj)));
                    break;
                case 4:
                    contentValues.put(interfaceC0771ki.m2975a(), Double.valueOf(field.getDouble(obj)));
                    break;
                case 5:
                    contentValues.put(interfaceC0771ki.m2975a(), Long.valueOf(field.getLong(obj)));
                    break;
                case 6:
                    contentValues.put(interfaceC0771ki.m2975a(), (String) field.get(obj));
                    break;
                case 7:
                    contentValues.put(interfaceC0771ki.m2975a(), (byte[]) field.get(obj));
                    break;
            }
        } catch (IllegalAccessException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private static ContentValues m2954a(Object obj, InterfaceC0770kh interfaceC0770kh) {
        ContentValues contentValues = new ContentValues();
        for (Field field : m2963a(obj.getClass(), interfaceC0770kh.m2974b())) {
            field.setAccessible(true);
            m2961a(obj, field, contentValues);
        }
        return contentValues;
    }

    /* JADX INFO: renamed from: a */
    private static Field[] m2963a(Class<?> cls, boolean z) {
        if (cls == null) {
            return null;
        }
        if (z) {
            return cls.getSuperclass().getDeclaredFields();
        }
        return cls.getDeclaredFields();
    }

    /* JADX INFO: renamed from: a */
    private SQLiteDatabase m2955a() {
        try {
            if (this.f1972b == null) {
                this.f1972b = this.f1971a.getReadableDatabase();
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "dbs", "grd");
        }
        return this.f1972b;
    }

    /* JADX INFO: renamed from: b */
    private SQLiteDatabase m2964b() {
        try {
            SQLiteDatabase sQLiteDatabase = this.f1972b;
            if (sQLiteDatabase == null || sQLiteDatabase.isReadOnly()) {
                SQLiteDatabase sQLiteDatabase2 = this.f1972b;
                if (sQLiteDatabase2 != null) {
                    sQLiteDatabase2.close();
                }
                this.f1972b = this.f1971a.getWritableDatabase();
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "dbs", "gwd");
        }
        return this.f1972b;
    }

    /* JADX INFO: renamed from: a */
    private static <T> String m2958a(InterfaceC0770kh interfaceC0770kh) {
        if (interfaceC0770kh == null) {
            return null;
        }
        return interfaceC0770kh.m2973a();
    }

    /* JADX INFO: renamed from: b */
    private static <T> InterfaceC0770kh m2965b(Class<T> cls) {
        Annotation annotation = cls.getAnnotation(InterfaceC0770kh.class);
        if (annotation != null) {
            return (InterfaceC0770kh) annotation;
        }
        return null;
    }
}
