package c.t.m.g;

import android.content.SharedPreferences;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class f5 {
    public static volatile SharedPreferences a;

    public static synchronized SharedPreferences a() {
        if (a == null) {
            a = x3.a().getSharedPreferences("LocationSDK", 0);
        }
        return a;
    }

    public static void b(String str, String str2, Object obj) {
        b(a(str), str2, obj);
    }

    public static void b(SharedPreferences sharedPreferences, String str, Object obj) {
        if (sharedPreferences == null) {
            return;
        }
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        if (obj instanceof String) {
            editorEdit.putString(str, (String) obj);
        } else if (obj instanceof Integer) {
            editorEdit.putInt(str, ((Integer) obj).intValue());
        } else if (obj instanceof Boolean) {
            editorEdit.putBoolean(str, ((Boolean) obj).booleanValue());
        } else if (obj instanceof Float) {
            editorEdit.putFloat(str, ((Float) obj).floatValue());
        } else if (obj instanceof Long) {
            editorEdit.putLong(str, ((Long) obj).longValue());
        } else {
            editorEdit.putString(str, obj.toString());
        }
        editorEdit.apply();
    }

    public static SharedPreferences a(String str) {
        if ("LocationSDK".equals(str)) {
            return a();
        }
        return x3.a().getSharedPreferences(str, "com.tencent.mobileqq".equals(x3.a().getPackageName()) ? 4 : 0);
    }

    public static Object a(String str, String str2, Object obj) {
        return a(a(str), str2, obj);
    }

    public static Object a(SharedPreferences sharedPreferences, String str, Object obj) {
        if (sharedPreferences == null) {
            return null;
        }
        if (obj instanceof String) {
            return sharedPreferences.getString(str, (String) obj);
        }
        if (obj instanceof Integer) {
            return Integer.valueOf(sharedPreferences.getInt(str, ((Integer) obj).intValue()));
        }
        if (obj instanceof Boolean) {
            return Boolean.valueOf(sharedPreferences.getBoolean(str, ((Boolean) obj).booleanValue()));
        }
        if (obj instanceof Float) {
            return Float.valueOf(sharedPreferences.getFloat(str, ((Float) obj).floatValue()));
        }
        if (obj instanceof Long) {
            return Long.valueOf(sharedPreferences.getLong(str, ((Long) obj).longValue()));
        }
        return null;
    }

    public static void b(SharedPreferences sharedPreferences, String str, String str2) {
        b(sharedPreferences, str, (Object) e4.b(str2));
    }

    public static String a(SharedPreferences sharedPreferences, String str, String str2) {
        String str3 = (String) a(sharedPreferences, str, (Object) "");
        if (!b5.a(str3)) {
            String strA = e4.a(str3);
            if (b5.a(strA)) {
                b(sharedPreferences, str, (Object) "");
            }
            if (!b5.a(strA)) {
                return strA;
            }
        }
        return str2;
    }
}
