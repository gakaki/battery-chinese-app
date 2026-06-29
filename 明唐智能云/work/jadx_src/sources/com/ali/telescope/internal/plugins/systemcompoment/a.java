package com.ali.telescope.internal.plugins.systemcompoment;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ServiceInfo;
import android.os.IBinder;
import com.ali.telescope.util.StrictRuntime;
import java.lang.reflect.Field;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: ActivityThreadData.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private static Class e;

    static {
        try {
            e = Class.forName("android.app.ActivityThread");
        } catch (ClassNotFoundException e2) {
            e2.printStackTrace();
        }
    }

    /* JADX INFO: compiled from: ActivityThreadData.java */
    public static final class d {
        private static Field b;
        private static Field f;
        public ActivityInfo a;
        public Intent intent;

        public static d a(Object obj) {
            if (obj == null) {
                return null;
            }
            d dVar = new d();
            if (b == null) {
                try {
                    Class<?> cls = Class.forName("android.app.ActivityThread$ReceiverData");
                    Field declaredField = cls.getDeclaredField("intent");
                    b = declaredField;
                    declaredField.setAccessible(true);
                    Field declaredField2 = cls.getDeclaredField("info");
                    f = declaredField2;
                    declaredField2.setAccessible(true);
                } catch (ClassNotFoundException e) {
                    e.printStackTrace();
                    StrictRuntime.onHandle(e);
                } catch (NoSuchFieldException e2) {
                    e2.printStackTrace();
                    StrictRuntime.onHandle(e2);
                }
            }
            Field field = b;
            if (field != null) {
                try {
                    dVar.intent = (Intent) field.get(obj);
                    dVar.a = (ActivityInfo) f.get(obj);
                } catch (IllegalAccessException e3) {
                    e3.printStackTrace();
                }
            }
            return dVar;
        }
    }

    /* JADX INFO: renamed from: com.ali.telescope.internal.plugins.systemcompoment.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ActivityThreadData.java */
    public static final class C0016a {
        private static Field b;
        private static Field c;
        private static Field d;
        public ActivityInfo activityInfo;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        public Activity f98b;
        public Intent intent;

        public static C0016a a(Object obj) {
            if (obj == null) {
                return null;
            }
            C0016a c0016a = new C0016a();
            if (b == null) {
                try {
                    Class<?> cls = Class.forName("android.app.ActivityThread$ActivityClientRecord");
                    Field declaredField = cls.getDeclaredField("intent");
                    b = declaredField;
                    declaredField.setAccessible(true);
                    Field declaredField2 = cls.getDeclaredField(AgooConstants.OPEN_ACTIIVTY_NAME);
                    c = declaredField2;
                    declaredField2.setAccessible(true);
                    Field declaredField3 = cls.getDeclaredField("activityInfo");
                    d = declaredField3;
                    declaredField3.setAccessible(true);
                } catch (ClassNotFoundException e) {
                    e.printStackTrace();
                    StrictRuntime.onHandle(e);
                } catch (NoSuchFieldException e2) {
                    e2.printStackTrace();
                    StrictRuntime.onHandle(e2);
                }
            }
            Field field = b;
            if (field != null) {
                try {
                    c0016a.intent = (Intent) field.get(obj);
                    c0016a.f98b = (Activity) c.get(obj);
                    c0016a.activityInfo = (ActivityInfo) d.get(obj);
                } catch (IllegalAccessException e3) {
                    e3.printStackTrace();
                }
            }
            return c0016a;
        }
    }

    /* JADX INFO: compiled from: ActivityThreadData.java */
    public static final class c {
        private static Field b;
        private static Field e;
        private static Field f;
        public ServiceInfo a;
        public Intent intent;
        public IBinder token;

        public static c a(Object obj) {
            if (obj == null) {
                return null;
            }
            c cVar = new c();
            if (b == null) {
                try {
                    Class<?> cls = Class.forName("android.app.ActivityThread$CreateServiceData");
                    Field declaredField = cls.getDeclaredField("intent");
                    b = declaredField;
                    declaredField.setAccessible(true);
                    Field declaredField2 = cls.getDeclaredField("token");
                    e = declaredField2;
                    declaredField2.setAccessible(true);
                    Field declaredField3 = cls.getDeclaredField("info");
                    f = declaredField3;
                    declaredField3.setAccessible(true);
                } catch (ClassNotFoundException e2) {
                    e2.printStackTrace();
                    StrictRuntime.onHandle(e2);
                } catch (NoSuchFieldException e3) {
                    e3.printStackTrace();
                    StrictRuntime.onHandle(e3);
                }
            }
            if (b != null) {
                try {
                    cVar.token = (IBinder) e.get(obj);
                    cVar.a = (ServiceInfo) f.get(obj);
                    cVar.intent = (Intent) b.get(obj);
                } catch (IllegalAccessException e4) {
                    e4.printStackTrace();
                }
            }
            return cVar;
        }
    }

    /* JADX INFO: compiled from: ActivityThreadData.java */
    public static final class b {
        private static Field b;
        private static Field e;
        public Intent intent;
        public IBinder token;

        public static b a(Object obj) {
            if (obj == null) {
                return null;
            }
            b bVar = new b();
            if (b == null) {
                try {
                    Class<?> cls = Class.forName("android.app.ActivityThread$BindServiceData");
                    Field declaredField = cls.getDeclaredField("intent");
                    b = declaredField;
                    declaredField.setAccessible(true);
                    Field declaredField2 = cls.getDeclaredField("token");
                    e = declaredField2;
                    declaredField2.setAccessible(true);
                } catch (ClassNotFoundException e2) {
                    e2.printStackTrace();
                    StrictRuntime.onHandle(e2);
                } catch (NoSuchFieldException e3) {
                    e3.printStackTrace();
                    StrictRuntime.onHandle(e3);
                }
            }
            if (b != null) {
                try {
                    bVar.token = (IBinder) e.get(obj);
                    bVar.intent = (Intent) b.get(obj);
                } catch (IllegalAccessException e4) {
                    e4.printStackTrace();
                }
            }
            return bVar;
        }
    }

    /* JADX INFO: compiled from: ActivityThreadData.java */
    public static final class e {
        private static Field e;
        private static Field g;
        public Intent a;
        public IBinder token;

        public static e a(Object obj) {
            if (obj == null) {
                return null;
            }
            e eVar = new e();
            if (e == null) {
                try {
                    Class<?> cls = Class.forName("android.app.ActivityThread$ServiceArgsData");
                    Field declaredField = cls.getDeclaredField("token");
                    e = declaredField;
                    declaredField.setAccessible(true);
                    Field declaredField2 = cls.getDeclaredField("args");
                    g = declaredField2;
                    declaredField2.setAccessible(true);
                } catch (ClassNotFoundException e2) {
                    e2.printStackTrace();
                    StrictRuntime.onHandle(e2);
                } catch (NoSuchFieldException e3) {
                    e3.printStackTrace();
                    StrictRuntime.onHandle(e3);
                }
            }
            Field field = e;
            if (field != null) {
                try {
                    eVar.token = (IBinder) field.get(obj);
                    eVar.a = (Intent) g.get(obj);
                } catch (IllegalAccessException e4) {
                    e4.printStackTrace();
                }
            }
            return eVar;
        }
    }
}
