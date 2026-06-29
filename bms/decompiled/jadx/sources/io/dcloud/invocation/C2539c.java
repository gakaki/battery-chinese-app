package io.dcloud.invocation;

import android.util.Log;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.AbsoluteConst;
import java.lang.reflect.Array;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.invocation.c */
/* JADX INFO: loaded from: classes2.dex */
class C2539c {

    /* JADX INFO: renamed from: a */
    C2537a f6684a;

    /* JADX INFO: renamed from: b */
    Class f6685b;

    /* JADX INFO: renamed from: c */
    Object f6686c;

    /* JADX INFO: renamed from: d */
    String f6687d;

    public C2539c(IWebview iWebview, C2537a c2537a, Class cls, String str, JSONArray jSONArray) throws Exception {
        this.f6686c = null;
        this.f6684a = c2537a;
        this.f6685b = cls;
        this.f6687d = str;
        this.f6686c = m7072a(iWebview, c2537a, cls, jSONArray);
    }

    /* JADX INFO: renamed from: a */
    public static Object m7072a(IWebview iWebview, C2537a c2537a, Class cls, JSONArray jSONArray) throws Exception {
        Constructor<?> constructor;
        if (jSONArray == null) {
            return cls.newInstance();
        }
        Object[] objArrM7083a = m7083a(iWebview, c2537a, jSONArray);
        int i = 0;
        Class<?>[] clsArr = (Class[]) objArrM7083a[0];
        Object[] objArr = (Object[]) objArrM7083a[1];
        try {
            constructor = cls.getConstructor(clsArr);
        } catch (NoSuchMethodException unused) {
            Constructor<?>[] constructors = cls.getConstructors();
            while (true) {
                if (i >= constructors.length) {
                    constructor = null;
                    break;
                }
                Class<?>[] parameterTypes = constructors[i].getParameterTypes();
                if (parameterTypes.length == clsArr.length && m7081a(parameterTypes, clsArr, objArr)) {
                    constructor = constructors[i];
                    break;
                }
                i++;
            }
        }
        if (constructor != null) {
            return constructor.newInstance(objArr);
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    public static void m7085b(IWebview iWebview, C2537a c2537a, Class cls, Object obj, String str, JSONArray jSONArray) {
        Object[] objArrM7083a = m7083a(iWebview, c2537a, jSONArray);
        try {
            Field field = cls.getField(str);
            if (field != null) {
                field.setAccessible(true);
                field.set(obj, ((Object[]) objArrM7083a[1])[0]);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: c */
    static boolean m7091c(Class cls, Class[] clsArr, int i) {
        boolean zM7090c = m7090c(cls, clsArr[i]);
        if (zM7090c) {
            clsArr[i] = cls;
        }
        return zM7090c;
    }

    /* JADX INFO: renamed from: d */
    static boolean m7092d(Class cls) {
        return Character.TYPE.equals(cls) || Character.class.equals(cls);
    }

    /* JADX INFO: renamed from: e */
    static boolean m7093e(Class cls) {
        return cls.equals(Byte.TYPE) || cls.equals(Byte.class) || cls.equals(Integer.TYPE) || cls.equals(Integer.class) || cls.equals(Short.TYPE) || cls.equals(Short.class) || cls.equals(Float.TYPE) || cls.equals(Float.class) || cls.equals(Long.TYPE) || cls.equals(Long.class) || cls.equals(Double.TYPE) || cls.equals(Double.class);
    }

    /* JADX INFO: renamed from: a */
    public void m7096a() {
        this.f6684a = null;
        this.f6685b = null;
        this.f6686c = null;
        this.f6687d = null;
    }

    public boolean equals(Object obj) {
        return super.equals(obj) || this.f6686c.equals(obj);
    }

    /* JADX INFO: renamed from: io.dcloud.invocation.c$a */
    static class a {

        /* JADX INFO: renamed from: a */
        private int[] f6688a;

        a(int i) {
            this.f6688a = null;
            this.f6688a = new int[i];
        }

        /* JADX INFO: renamed from: a */
        int[] m7098a(int i) {
            int[] iArr = this.f6688a;
            if (i > iArr.length) {
                return null;
            }
            return Arrays.copyOfRange(iArr, iArr.length - i, iArr.length);
        }

        /* JADX INFO: renamed from: a */
        void m7097a(int i, int i2) {
            int[] iArr = this.f6688a;
            if (i > iArr.length) {
                return;
            }
            iArr[iArr.length - i] = i2;
        }
    }

    /* JADX INFO: renamed from: c */
    static boolean m7090c(Class cls, Class cls2) {
        return (Number.class.isAssignableFrom(cls) && Number.class.isAssignableFrom(cls2)) || (m7093e(cls) && m7093e(cls2));
    }

    /* JADX INFO: renamed from: c */
    static boolean m7089c(Class cls) {
        return Boolean.TYPE.equals(cls) || Boolean.class.equals(cls);
    }

    /* JADX INFO: renamed from: b */
    private static Method m7084b(Class cls, String str, Class[] clsArr, Object[] objArr) {
        int length;
        try {
            Method[] declaredMethods = cls.getDeclaredMethods();
            for (int i = 0; i < declaredMethods.length; i++) {
                Method method = declaredMethods[i];
                if (method.getName().equals(str) && (length = method.getParameterTypes().length) == clsArr.length && (length == 0 || m7081a(method.getParameterTypes(), clsArr, objArr))) {
                    return method;
                }
            }
            if (cls != Object.class) {
                return m7084b(cls.getSuperclass(), str, clsArr, objArr);
            }
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public C2539c(C2537a c2537a, Class cls, String str, Object obj) {
        this.f6684a = c2537a;
        this.f6685b = cls;
        this.f6687d = str;
        this.f6686c = obj;
    }

    /* JADX INFO: renamed from: a */
    public static Object m7073a(Class cls, Object obj, String str) {
        try {
            Field field = cls.getField(str);
            if (field != null) {
                field.setAccessible(true);
                return field.get(obj);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    static Object[] m7088b(Class cls) {
        Class<?> cls2;
        String name = cls.getName();
        Object[] objArr = new Object[2];
        Class<?> cls3 = null;
        int i = 0;
        int i2 = 0;
        while (true) {
            if (i >= name.length()) {
                break;
            }
            char cCharAt = name.charAt(i);
            if (cCharAt == '[') {
                i2++;
            } else if (cCharAt == 'B') {
                cls3 = Byte.TYPE;
            } else if (cCharAt == 'I') {
                cls3 = Integer.TYPE;
            } else if (cCharAt == 'F') {
                cls3 = Float.TYPE;
            } else if (cCharAt == 'D') {
                cls3 = Double.TYPE;
            } else if (cCharAt == 'Z') {
                cls3 = Boolean.TYPE;
            } else if (cCharAt == 'J') {
                cls3 = Long.TYPE;
            } else if (cCharAt == 'S') {
                cls3 = Short.TYPE;
            } else if (cCharAt == 'L') {
                try {
                    cls2 = Class.forName(name.substring(i + 1));
                    cls3 = cls2;
                } catch (ClassNotFoundException e) {
                    e.printStackTrace();
                }
            } else {
                try {
                    cls2 = Class.forName(name);
                    cls3 = cls2;
                } catch (ClassNotFoundException e2) {
                    e2.printStackTrace();
                }
            }
            i++;
        }
        objArr[0] = Integer.valueOf(i2);
        objArr[1] = cls3;
        return objArr;
    }

    /* JADX INFO: renamed from: a */
    String m7095a(IWebview iWebview, C2537a c2537a) {
        StringBuffer stringBuffer = new StringBuffer();
        StringBuffer stringBuffer2 = new StringBuffer();
        for (Field field : this.f6685b.getFields()) {
            C2540d.m7105a(iWebview, c2537a, this.f6686c, field, false, stringBuffer, stringBuffer2);
        }
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: a */
    Object m7094a(IWebview iWebview, String str, JSONArray jSONArray) throws Exception {
        return m7071a(iWebview, this.f6684a, this.f6685b, this.f6686c, str, jSONArray);
    }

    /* JADX INFO: renamed from: a */
    public static final Object m7071a(IWebview iWebview, C2537a c2537a, Class cls, Object obj, String str, JSONArray jSONArray) throws Exception {
        Object[] objArrM7083a = m7083a(iWebview, c2537a, jSONArray);
        Class[] clsArr = (Class[]) objArrM7083a[0];
        Object[] objArr = (Object[]) objArrM7083a[1];
        return m7076a(obj, m7077a(cls, str, clsArr, objArr), objArr, true);
    }

    /* JADX INFO: renamed from: a */
    private static final Object m7076a(Object obj, Method method, Object[] objArr, boolean z) throws Exception {
        try {
        } catch (IllegalArgumentException e) {
            if (!z) {
                throw e;
            }
            Class<?>[] parameterTypes = method.getParameterTypes();
            if (parameterTypes != null && objArr != null && parameterTypes.length == objArr.length) {
                for (int i = 0; i < parameterTypes.length; i++) {
                    Object obj2 = objArr[i];
                    if (obj2 != null) {
                        Class<?> cls = obj2.getClass();
                        Class<?> cls2 = parameterTypes[i];
                        if (cls.isAssignableFrom(cls2)) {
                            continue;
                        } else if (m7093e(cls) && m7093e(cls2)) {
                            objArr[i] = m7074a(objArr[i], cls2);
                        } else {
                            throw e;
                        }
                    }
                }
                return m7076a(obj, method, objArr, false);
            }
        }
        if (method.getReturnType().equals(Void.class)) {
            method.invoke(obj, objArr);
            return null;
        }
        return method.invoke(obj, objArr);
    }

    /* JADX INFO: renamed from: a */
    static Method m7077a(Class cls, String str, Class[] clsArr, Object[] objArr) {
        boolean zEquals = "getClass".equals(str);
        Class superclass = cls;
        while (true) {
            if (!zEquals && superclass == Object.class) {
                return m7084b(cls, str, clsArr, objArr);
            }
            try {
                Method method = cls.getMethod(str, clsArr);
                if (method != null) {
                    method.setAccessible(true);
                    return method;
                }
                continue;
            } catch (NoSuchMethodException unused) {
            }
            superclass = superclass.getSuperclass();
        }
    }

    /* JADX INFO: renamed from: b */
    static boolean m7086b(Class cls, Class cls2) {
        return m7092d(cls) && m7092d(cls2);
    }

    /* JADX INFO: renamed from: b */
    static boolean m7087b(Class cls, Class[] clsArr, int i) {
        boolean zM7086b = m7086b(cls, clsArr[i]);
        if (zM7086b) {
            clsArr[i] = cls;
        }
        return zM7086b;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: a */
    public static boolean m7081a(Class[] clsArr, Class[] clsArr2, Object[] objArr) {
        boolean z = false;
        for (int i = 0; i < clsArr.length; i++) {
            Class cls = clsArr2[i];
            Class cls2 = clsArr[i];
            z = cls == null ? !(m7093e(cls2) || Boolean.TYPE.equals(cls2) || Boolean.class.equals(cls2) || Character.TYPE.equals(cls2) || Character.class.equals(cls2)) : cls2.isAssignableFrom(cls) || m7091c(cls2, clsArr2, i) || m7079a(cls2, clsArr2, i) || m7087b(cls2, clsArr2, i) || (cls2.isArray() && cls2.isArray() && m7080a(cls2, clsArr2, objArr, i));
            if (!z) {
                return z;
            }
        }
        return z;
    }

    /* JADX INFO: renamed from: a */
    static boolean m7080a(Class cls, Class[] clsArr, Object[] objArr, int i) {
        if (cls == clsArr[i]) {
            return true;
        }
        Object[] objArrM7088b = m7088b(cls);
        Object[] objArrM7088b2 = m7088b(clsArr[i]);
        int i2 = Integer.parseInt(String.valueOf(objArrM7088b[0]));
        Class<?> cls2 = (Class) objArrM7088b[1];
        int i3 = Integer.parseInt(String.valueOf(objArrM7088b2[0]));
        Class cls3 = (Class) objArrM7088b2[1];
        if (i2 == i3 && (m7078a((Class) cls2, cls3) || m7086b(cls2, cls3) || m7090c(cls2, cls3) || cls3.isAssignableFrom(cls2))) {
            try {
                Object objM7075a = m7075a(objArr[i], cls2, i2, new a(i2));
                if (objM7075a != null) {
                    clsArr[i] = cls;
                    objArr[i] = objM7075a;
                    return true;
                }
            } catch (Exception unused) {
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    static Object m7075a(Object obj, Class cls, int i, a aVar) throws Exception {
        if (obj.getClass().isArray()) {
            int length = Array.getLength(obj);
            Object objNewInstance = null;
            for (int i2 = 0; i2 < length; i2++) {
                try {
                    Object objM7075a = m7075a(Array.get(obj, i2), cls, i - 1, aVar);
                    if (objNewInstance == null) {
                        aVar.m7097a(i, length);
                        if (i == 1) {
                            objNewInstance = Array.newInstance((Class<?>) cls, length);
                        } else {
                            objNewInstance = Array.newInstance((Class<?>) cls, aVar.m7098a(i));
                        }
                    }
                    Array.set(objNewInstance, i2, objM7075a);
                } catch (Exception e) {
                    e.printStackTrace();
                    Log.w("test", "i=" + i2 + ";mAw=" + i);
                }
            }
            return objNewInstance;
        }
        return m7074a(obj, cls);
    }

    /* JADX INFO: renamed from: a */
    static boolean m7078a(Class cls, Class cls2) {
        return m7089c(cls) && m7089c(cls2);
    }

    /* JADX INFO: renamed from: a */
    static boolean m7079a(Class cls, Class[] clsArr, int i) {
        boolean zM7078a = m7078a(cls, clsArr[i]);
        if (zM7078a) {
            clsArr[i] = cls;
        }
        return zM7078a;
    }

    /* JADX INFO: renamed from: a */
    static Object m7074a(Object obj, Class cls) {
        if (cls == obj.getClass()) {
            return obj;
        }
        if (cls != Byte.TYPE && cls != Byte.class) {
            if (cls != Integer.TYPE && cls != Integer.class) {
                if (cls != Boolean.TYPE && cls != Boolean.class) {
                    if (cls != Short.TYPE && cls != Short.class) {
                        if (cls != Long.TYPE && cls != Long.class) {
                            if (cls != Double.TYPE && cls != Double.class) {
                                if (cls != Float.TYPE && cls != Float.class) {
                                    if (cls != Character.TYPE && cls != Character.class) {
                                        return cls.cast(obj);
                                    }
                                    return String.valueOf(obj);
                                }
                                return Float.valueOf(Float.parseFloat(String.valueOf(obj)));
                            }
                            return Double.valueOf(Double.parseDouble(String.valueOf(obj)));
                        }
                        return Long.valueOf(Long.parseLong(String.valueOf(obj)));
                    }
                    return Short.valueOf(Short.parseShort(String.valueOf(obj)));
                }
                return Boolean.valueOf(Boolean.parseBoolean(String.valueOf(obj)));
            }
            return Integer.valueOf(Integer.parseInt(String.valueOf(obj)));
        }
        return Byte.valueOf(Byte.parseByte(String.valueOf(obj)));
    }

    /* JADX INFO: renamed from: a */
    static Class m7070a(Class cls) {
        if (cls == Integer.class) {
            return Integer.TYPE;
        }
        return cls == Boolean.class ? Boolean.TYPE : cls;
    }

    /* JADX INFO: renamed from: a */
    static Object[] m7082a(IWebview iWebview, C2537a c2537a, Object obj) {
        Object[] objArr = new Object[2];
        if (obj instanceof JSONArray) {
            JSONArray jSONArray = (JSONArray) obj;
            int length = jSONArray.length();
            Object objNewInstance = null;
            for (int i = 0; i < length; i++) {
                Object[] objArrM7082a = m7082a(iWebview, c2537a, jSONArray.opt(i));
                Class<?> cls = objArrM7082a[1].getClass();
                if (i == 0) {
                    objNewInstance = Array.newInstance((Class<?>) m7070a(objArrM7082a[1].getClass()), length);
                }
                if (cls == Boolean.class) {
                    Array.setBoolean(objNewInstance, i, ((Boolean) objArrM7082a[1]).booleanValue());
                } else if (cls == Byte.class) {
                    Array.setByte(objNewInstance, i, ((Byte) objArrM7082a[1]).byteValue());
                } else if (cls == Double.class) {
                    Array.setDouble(objNewInstance, i, ((Double) objArrM7082a[1]).doubleValue());
                } else if (cls == Float.class) {
                    Array.setFloat(objNewInstance, i, ((Float) objArrM7082a[1]).floatValue());
                } else if (cls == Integer.class) {
                    Array.setInt(objNewInstance, i, ((Integer) objArrM7082a[1]).intValue());
                } else if (cls == Long.class) {
                    Array.setLong(objNewInstance, i, ((Long) objArrM7082a[1]).longValue());
                } else if (cls instanceof Object) {
                    Array.set(objNewInstance, i, objArrM7082a[1]);
                }
            }
            if (objNewInstance != null) {
                objArr[0] = objNewInstance.getClass();
                objArr[1] = objNewInstance;
            }
        } else if (obj instanceof JSONObject) {
            JSONObject jSONObject = (JSONObject) obj;
            String strOptString = jSONObject.optString("type");
            Object objOpt = jSONObject.opt("value");
            if (strOptString.equals("object")) {
                C2539c c2539cM7065a = c2537a.m7065a(iWebview, String.valueOf(objOpt));
                objArr[0] = c2539cM7065a.f6685b;
                objArr[1] = c2539cM7065a.f6686c;
            } else if (strOptString.equals("string")) {
                objArr[0] = String.class;
                objArr[1] = objOpt;
            } else if (strOptString.equals("number")) {
                if (objOpt instanceof Integer) {
                    objArr[0] = Integer.TYPE;
                    objArr[1] = Integer.valueOf(((Integer) objOpt).intValue());
                } else if (objOpt instanceof Double) {
                    objArr[0] = Double.class;
                    objArr[1] = (Double) objOpt;
                } else if (objOpt instanceof Float) {
                    objArr[0] = Float.class;
                    objArr[1] = (Float) objOpt;
                } else if (objOpt instanceof Long) {
                    objArr[0] = Long.class;
                    objArr[1] = (Long) objOpt;
                }
            } else if (strOptString.equals("boolean")) {
                objArr[0] = Boolean.class;
                objArr[1] = (Boolean) objOpt;
            } else if ("JSBObject".equals(jSONObject.optString("__TYPE__"))) {
                C2539c c2539cM7065a2 = c2537a.m7065a(iWebview, jSONObject.optString(AbsoluteConst.JSON_KEY_UUID));
                objArr[0] = c2539cM7065a2.f6685b;
                objArr[1] = c2539cM7065a2.f6686c;
            }
        } else {
            objArr[0] = obj.getClass();
            objArr[1] = obj;
        }
        return objArr;
    }

    /* JADX INFO: renamed from: a */
    protected static Object[] m7083a(IWebview iWebview, C2537a c2537a, JSONArray jSONArray) {
        int length;
        Object[] objArr = new Object[2];
        if (jSONArray != null) {
            try {
                length = jSONArray.length();
            } catch (JSONException e) {
                e.printStackTrace();
            }
        } else {
            length = 0;
        }
        Class[] clsArr = new Class[length];
        Object[] objArr2 = new Object[length];
        for (int i = 0; i < length; i++) {
            Object[] objArrM7082a = m7082a(iWebview, c2537a, jSONArray.get(i));
            clsArr[i] = (Class) objArrM7082a[0];
            objArr2[i] = objArrM7082a[1];
        }
        objArr[0] = clsArr;
        objArr[1] = objArr2;
        return objArr;
    }
}
