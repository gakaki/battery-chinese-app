package io.dcloud.invocation;

import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.StringUtil;
import java.lang.reflect.Array;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: renamed from: io.dcloud.invocation.d */
/* JADX INFO: loaded from: classes2.dex */
public class C2540d {

    /* JADX INFO: renamed from: a */
    static HashMap<String, Class> f6689a = new HashMap<>(2);

    /* JADX INFO: renamed from: b */
    static HashMap<Class, String> f6690b = new HashMap<>(2);

    /* JADX INFO: renamed from: c */
    private static String f6691c = "cache/invCache/";

    /* JADX INFO: renamed from: d */
    private static String f6692d = "cache/invCache_temp/";

    /* JADX INFO: renamed from: a */
    public static Class m7100a(String str) {
        Class<?> cls = f6689a.get(str);
        if (cls != null) {
            return cls;
        }
        try {
            cls = Class.forName(str);
            f6689a.put(str, cls);
            return cls;
        } catch (ClassNotFoundException unused) {
            return cls;
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m7111b(String str) {
        return m7112c(m7100a(str));
    }

    /* JADX INFO: renamed from: c */
    public static String m7112c(Class cls) {
        String str = f6690b.get(cls);
        if (str != null) {
            return str;
        }
        StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        stringBuffer.append(JSUtil.QUOTE).append(cls.getName()).append("\",");
        for (Class superclass = cls.getSuperclass(); superclass != null; superclass = superclass.getSuperclass()) {
            stringBuffer.append(JSUtil.QUOTE).append(superclass.getName()).append("\",");
            if (superclass == Object.class) {
                break;
            }
        }
        m7107a(stringBuffer);
        stringBuffer.append(Operators.ARRAY_END_STR);
        String string = stringBuffer.toString();
        f6690b.put(cls, string);
        return Deprecated_JSUtil.wrapJsVar(string, false);
    }

    /* JADX INFO: renamed from: b */
    public static String m7110b(Class cls) {
        return cls.getName();
    }

    /* JADX INFO: renamed from: a */
    public static void m7108a(StringBuffer stringBuffer, ArrayList arrayList, StringBuffer stringBuffer2, ArrayList arrayList2, Class cls) {
        for (Method method : cls.getMethods()) {
            String name = method.getName();
            int modifiers = method.getModifiers();
            if (Modifier.isPublic(modifiers)) {
                if (Modifier.isStatic(modifiers) && !arrayList2.contains(name) && !name.contains(Operators.SUB) && !"toString".equals(name) && !"valueOf".equals(name) && !"propertyIsEnumerable".equals(name) && !"hasOwnProperty".equals(name) && !"isPrototypeOf".equals(name) && !"constructor".equals(name) && !"toLocaleString".equals(name)) {
                    arrayList2.add(name);
                    stringBuffer2.append(JSUtil.QUOTE + name + JSUtil.QUOTE);
                    stringBuffer2.append(",");
                }
                if (!arrayList.contains(name) && !name.contains(Operators.SUB)) {
                    arrayList.add(name);
                    stringBuffer.append(JSUtil.QUOTE + name + JSUtil.QUOTE);
                    stringBuffer.append(",");
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m7105a(IWebview iWebview, C2537a c2537a, Object obj, Field field, boolean z, StringBuffer stringBuffer, StringBuffer stringBuffer2) {
        String name = field.getName();
        int modifiers = field.getModifiers();
        if (!(z && Modifier.isStatic(modifiers) && Modifier.isFinal(modifiers)) && (z || Modifier.isStatic(modifiers) || !Modifier.isPublic(modifiers))) {
            return;
        }
        try {
            m7103a(iWebview, c2537a, field.getType(), field.get(obj), name, z, stringBuffer, stringBuffer2);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    static void m7103a(IWebview iWebview, C2537a c2537a, Class cls, Object obj, String str, boolean z, StringBuffer stringBuffer, StringBuffer stringBuffer2) {
        if (z) {
            stringBuffer.append(JSUtil.QUOTE + str + JSUtil.QUOTE);
            m7104a(iWebview, c2537a, obj, cls, stringBuffer2);
            stringBuffer.append(",");
            stringBuffer2.append(",");
            return;
        }
        stringBuffer.append("self.").append(str).append("=");
        m7104a(iWebview, c2537a, obj, cls, stringBuffer2);
        stringBuffer.append(stringBuffer2.toString()).append(";");
        stringBuffer2.delete(0, stringBuffer2.length());
    }

    /* JADX INFO: renamed from: a */
    public static void m7104a(IWebview iWebview, C2537a c2537a, Object obj, Class cls, StringBuffer stringBuffer) {
        if (obj == null) {
            stringBuffer.append("null");
            return;
        }
        if (m7109a(cls)) {
            stringBuffer.append(String.valueOf(obj));
            return;
        }
        if (!cls.equals(String.class) && !cls.equals(Character.class)) {
            int iM7099a = m7099a(obj);
            if (iM7099a > -1) {
                StringBuffer stringBuffer2 = new StringBuffer();
                stringBuffer2.append(Operators.ARRAY_START_STR);
                for (int i = 0; i < iM7099a; i++) {
                    Object objM7101a = m7101a(Array.get(obj, i), obj.getClass());
                    m7104a(iWebview, c2537a, objM7101a, objM7101a.getClass(), stringBuffer2);
                    stringBuffer2.append(",");
                }
                m7107a(stringBuffer2);
                stringBuffer2.append(Operators.ARRAY_END_STR);
                stringBuffer.append(stringBuffer2);
                return;
            }
            stringBuffer.append(JSUtil.QUOTE + JSUtil.toJsResponseText(C2537a.m7063b(iWebview, obj)) + JSUtil.QUOTE);
            return;
        }
        stringBuffer.append(JSUtil.QUOTE + JSUtil.toJsResponseText(JSUtil.QUOTE + String.valueOf(obj) + JSUtil.QUOTE) + JSUtil.QUOTE);
    }

    /* JADX INFO: renamed from: a */
    public static int m7099a(Object obj) {
        if (obj instanceof Object[]) {
            return ((Object[]) obj).length;
        }
        if (obj instanceof boolean[]) {
            return ((boolean[]) obj).length;
        }
        if (obj instanceof byte[]) {
            return ((byte[]) obj).length;
        }
        if (obj instanceof char[]) {
            return ((char[]) obj).length;
        }
        if (obj instanceof short[]) {
            return ((short[]) obj).length;
        }
        if (obj instanceof int[]) {
            return ((int[]) obj).length;
        }
        if (obj instanceof long[]) {
            return ((long[]) obj).length;
        }
        if (obj instanceof float[]) {
            return ((float[]) obj).length;
        }
        if (obj instanceof double[]) {
            return ((double[]) obj).length;
        }
        return -1;
    }

    /* JADX INFO: renamed from: a */
    public static String m7102a(IWebview iWebview, C2537a c2537a, String str) {
        Class clsM7100a = m7100a(str);
        System.currentTimeMillis();
        StringBuffer stringBuffer = new StringBuffer();
        StringBuffer stringBuffer2 = new StringBuffer();
        StringBuffer stringBuffer3 = new StringBuffer();
        StringBuffer stringBuffer4 = new StringBuffer();
        if (clsM7100a != null) {
            try {
                m7108a(stringBuffer, new ArrayList(), stringBuffer2, new ArrayList(), clsM7100a);
                m7107a(stringBuffer);
                m7107a(stringBuffer2);
                for (Field field : clsM7100a.getFields()) {
                    m7105a(iWebview, c2537a, null, field, true, stringBuffer3, stringBuffer4);
                }
                m7103a(iWebview, c2537a, Class.class, clsM7100a, "class", true, stringBuffer3, stringBuffer4);
                m7106a(clsM7100a, str, stringBuffer3, stringBuffer4);
                m7107a(stringBuffer3);
                m7107a(stringBuffer4);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return StringUtil.format("{InstanceMethod:[%s],ClassMethod:[%s],ClassConstKeys:[%s],ClassConstValues:[%s]}", stringBuffer.toString(), stringBuffer2.toString(), stringBuffer3.toString(), stringBuffer4.toString());
    }

    /* JADX INFO: renamed from: a */
    private static void m7106a(Class cls, String str, StringBuffer stringBuffer, StringBuffer stringBuffer2) {
        Class<?>[] classes = cls.getClasses();
        if (classes != null) {
            for (Class<?> cls2 : classes) {
                String simpleName = cls2.getSimpleName();
                String name = cls2.getName();
                stringBuffer.append(JSUtil.QUOTE + simpleName + JSUtil.QUOTE);
                stringBuffer2.append(JSUtil.QUOTE + JSUtil.toJsResponseText(StringUtil.format("plus.android.importClass('%s')", name)) + JSUtil.QUOTE);
                stringBuffer.append(",");
                stringBuffer2.append(",");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m7107a(StringBuffer stringBuffer) {
        if (stringBuffer.length() <= 0 || stringBuffer.charAt(stringBuffer.length() - 1) != ',') {
            return;
        }
        stringBuffer.delete(stringBuffer.length() - 1, stringBuffer.length());
    }

    /* JADX INFO: renamed from: a */
    public static boolean m7109a(Class cls) {
        return cls == Boolean.class || cls == Boolean.TYPE || cls == Double.class || cls == Double.TYPE || cls == Integer.class || cls == Integer.TYPE || cls == Float.class || cls == Float.TYPE || cls == Long.class || cls == Long.TYPE || cls == Byte.class || cls == Byte.TYPE;
    }

    /* JADX INFO: renamed from: a */
    public static Object m7101a(Object obj, Class cls) {
        if (obj != null) {
            return obj;
        }
        String string = cls.toString();
        if (!string.contains("java.lang.Byte") && !string.contains("java.lang.Long") && !string.contains("java.lang.Float") && !string.contains("java.lang.Integer") && !string.contains("java.lang.Double")) {
            if (string.contains("java.lang.Boolean")) {
                return Boolean.FALSE;
            }
            return null;
        }
        return 0;
    }
}
