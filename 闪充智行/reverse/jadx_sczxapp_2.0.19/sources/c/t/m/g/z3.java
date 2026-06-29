package c.t.m.g;

import java.util.HashMap;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class z3 {
    public static final HashMap<String, Object> a = new HashMap<>();

    public static synchronized <T> T a(String str, T t) {
        Object obj = a.get(str);
        if (obj != null) {
            t = (T) obj;
        }
        return t;
    }

    public static synchronized <T> void b(String str, T t) {
        a.put(str, t);
    }
}
