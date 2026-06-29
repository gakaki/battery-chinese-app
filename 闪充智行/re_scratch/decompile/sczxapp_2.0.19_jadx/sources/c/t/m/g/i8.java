package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class i8 {
    public static String a(String str) {
        return str == null ? "" : str;
    }

    public static boolean a(Object obj) {
        return obj == null;
    }

    public static boolean a(Object obj, Object obj2) {
        return obj == null && obj2 == null;
    }

    public static boolean a(Object obj, Object obj2, Object... objArr) {
        if (!a(objArr, obj2)) {
            return false;
        }
        for (Object obj3 : objArr) {
            if (obj3 != null) {
                return false;
            }
        }
        return true;
    }

    public static boolean b(Object obj) {
        return obj != null;
    }

    public static boolean b(Object obj, Object obj2) {
        return obj == null || obj2 == null;
    }
}
