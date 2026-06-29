package com.facebook.common.logging;

/* JADX INFO: loaded from: classes.dex */
public class FLog {
    public static final int ASSERT = 7;
    public static final int DEBUG = 3;
    public static final int ERROR = 6;
    public static final int INFO = 4;
    public static final int VERBOSE = 2;
    public static final int WARN = 5;
    private static LoggingDelegate sHandler = FLogDefaultLoggingDelegate.getInstance();

    public static void setLoggingDelegate(LoggingDelegate delegate) {
        if (delegate == null) {
            throw new IllegalArgumentException();
        }
        sHandler = delegate;
    }

    public static boolean isLoggable(int level) {
        return sHandler.isLoggable(level);
    }

    public static void setMinimumLoggingLevel(int level) {
        sHandler.setMinimumLoggingLevel(level);
    }

    public static int getMinimumLoggingLevel() {
        return sHandler.getMinimumLoggingLevel();
    }

    /* JADX INFO: renamed from: v */
    public static void m4959v(String tag, String msg) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(tag, msg);
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4960v(String tag, String msg, Object arg1) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(tag, formatString(msg, arg1));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4961v(String tag, String msg, Object arg1, Object arg2) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(tag, formatString(msg, arg1, arg2));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4962v(String tag, String msg, Object arg1, Object arg2, Object arg3) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(tag, formatString(msg, arg1, arg2, arg3));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4963v(String tag, String msg, Object arg1, Object arg2, Object arg3, Object arg4) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(tag, formatString(msg, arg1, arg2, arg3, arg4));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4951v(Class<?> cls, String msg) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(getTag(cls), msg);
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4952v(Class<?> cls, String msg, Object arg1) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(getTag(cls), formatString(msg, arg1));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4953v(Class<?> cls, String msg, Object arg1, Object arg2) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(getTag(cls), formatString(msg, arg1, arg2));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4954v(Class<?> cls, String msg, Object arg1, Object arg2, Object arg3) {
        if (isLoggable(2)) {
            m4951v(cls, formatString(msg, arg1, arg2, arg3));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4955v(Class<?> cls, String msg, Object arg1, Object arg2, Object arg3, Object arg4) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(getTag(cls), formatString(msg, arg1, arg2, arg3, arg4));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4965v(String tag, String msg, Object... args) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(tag, formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4966v(String tag, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4982v(tag, formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4957v(Class<?> cls, String msg, Object... args) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4981v(getTag(cls), formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4958v(Class<?> cls, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4982v(getTag(cls), formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4964v(String tag, String msg, Throwable tr) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4982v(tag, msg, tr);
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m4956v(Class<?> cls, String msg, Throwable tr) {
        if (sHandler.isLoggable(2)) {
            sHandler.mo4982v(getTag(cls), msg, tr);
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4919d(String tag, String msg) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(tag, msg);
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4920d(String tag, String msg, Object arg1) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(tag, formatString(msg, arg1));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4921d(String tag, String msg, Object arg1, Object arg2) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(tag, formatString(msg, arg1, arg2));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4922d(String tag, String msg, Object arg1, Object arg2, Object arg3) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(tag, formatString(msg, arg1, arg2, arg3));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4923d(String tag, String msg, Object arg1, Object arg2, Object arg3, Object arg4) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(tag, formatString(msg, arg1, arg2, arg3, arg4));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4911d(Class<?> cls, String msg) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(getTag(cls), msg);
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4912d(Class<?> cls, String msg, Object arg1) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(getTag(cls), formatString(msg, arg1));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4913d(Class<?> cls, String msg, Object arg1, Object arg2) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(getTag(cls), formatString(msg, arg1, arg2));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4914d(Class<?> cls, String msg, Object arg1, Object arg2, Object arg3) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(getTag(cls), formatString(msg, arg1, arg2, arg3));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4915d(Class<?> cls, String msg, Object arg1, Object arg2, Object arg3, Object arg4) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(getTag(cls), formatString(msg, arg1, arg2, arg3, arg4));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4925d(String tag, String msg, Object... args) {
        if (sHandler.isLoggable(3)) {
            m4919d(tag, formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4926d(String tag, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(3)) {
            m4924d(tag, formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4917d(Class<?> cls, String msg, Object... args) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4975d(getTag(cls), formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4918d(Class<?> cls, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4976d(getTag(cls), formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4924d(String tag, String msg, Throwable tr) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4976d(tag, msg, tr);
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m4916d(Class<?> cls, String msg, Throwable tr) {
        if (sHandler.isLoggable(3)) {
            sHandler.mo4976d(getTag(cls), msg, tr);
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4943i(String tag, String msg) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(tag, msg);
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4944i(String tag, String msg, Object arg1) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(tag, formatString(msg, arg1));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4945i(String tag, String msg, Object arg1, Object arg2) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(tag, formatString(msg, arg1, arg2));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4946i(String tag, String msg, Object arg1, Object arg2, Object arg3) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(tag, formatString(msg, arg1, arg2, arg3));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4947i(String tag, String msg, Object arg1, Object arg2, Object arg3, Object arg4) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(tag, formatString(msg, arg1, arg2, arg3, arg4));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4935i(Class<?> cls, String msg) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(getTag(cls), msg);
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4936i(Class<?> cls, String msg, Object arg1) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(getTag(cls), formatString(msg, arg1));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4937i(Class<?> cls, String msg, Object arg1, Object arg2) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(getTag(cls), formatString(msg, arg1, arg2));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4938i(Class<?> cls, String msg, Object arg1, Object arg2, Object arg3) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(getTag(cls), formatString(msg, arg1, arg2, arg3));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4939i(Class<?> cls, String msg, Object arg1, Object arg2, Object arg3, Object arg4) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(getTag(cls), formatString(msg, arg1, arg2, arg3, arg4));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4949i(String tag, String msg, Object... args) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(tag, formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4950i(String tag, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4980i(tag, formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4941i(Class<?> cls, String msg, Object... args) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4979i(getTag(cls), formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4942i(Class<?> cls, Throwable tr, String msg, Object... args) {
        if (isLoggable(4)) {
            sHandler.mo4980i(getTag(cls), formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4948i(String tag, String msg, Throwable tr) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4980i(tag, msg, tr);
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m4940i(Class<?> cls, String msg, Throwable tr) {
        if (sHandler.isLoggable(4)) {
            sHandler.mo4980i(getTag(cls), msg, tr);
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m4971w(String tag, String msg) {
        if (sHandler.isLoggable(5)) {
            sHandler.mo4983w(tag, msg);
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m4967w(Class<?> cls, String msg) {
        if (sHandler.isLoggable(5)) {
            sHandler.mo4983w(getTag(cls), msg);
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m4973w(String tag, String msg, Object... args) {
        if (sHandler.isLoggable(5)) {
            sHandler.mo4983w(tag, formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m4974w(String tag, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(5)) {
            sHandler.mo4984w(tag, formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m4969w(Class<?> cls, String msg, Object... args) {
        if (sHandler.isLoggable(5)) {
            sHandler.mo4983w(getTag(cls), formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m4970w(Class<?> cls, Throwable tr, String msg, Object... args) {
        if (isLoggable(5)) {
            m4968w(cls, formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m4972w(String tag, String msg, Throwable tr) {
        if (sHandler.isLoggable(5)) {
            sHandler.mo4984w(tag, msg, tr);
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m4968w(Class<?> cls, String msg, Throwable tr) {
        if (sHandler.isLoggable(5)) {
            sHandler.mo4984w(getTag(cls), msg, tr);
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m4931e(String tag, String msg) {
        if (sHandler.isLoggable(6)) {
            sHandler.mo4977e(tag, msg);
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m4927e(Class<?> cls, String msg) {
        if (sHandler.isLoggable(6)) {
            sHandler.mo4977e(getTag(cls), msg);
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m4933e(String tag, String msg, Object... args) {
        if (sHandler.isLoggable(6)) {
            sHandler.mo4977e(tag, formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m4934e(String tag, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(6)) {
            sHandler.mo4978e(tag, formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m4929e(Class<?> cls, String msg, Object... args) {
        if (sHandler.isLoggable(6)) {
            sHandler.mo4977e(getTag(cls), formatString(msg, args));
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m4930e(Class<?> cls, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(6)) {
            sHandler.mo4978e(getTag(cls), formatString(msg, args), tr);
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m4932e(String tag, String msg, Throwable tr) {
        if (sHandler.isLoggable(6)) {
            sHandler.mo4978e(tag, msg, tr);
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m4928e(Class<?> cls, String msg, Throwable tr) {
        if (sHandler.isLoggable(6)) {
            sHandler.mo4978e(getTag(cls), msg, tr);
        }
    }

    public static void wtf(String tag, String msg) {
        if (sHandler.isLoggable(6)) {
            sHandler.wtf(tag, msg);
        }
    }

    public static void wtf(Class<?> cls, String msg) {
        if (sHandler.isLoggable(6)) {
            sHandler.wtf(getTag(cls), msg);
        }
    }

    public static void wtf(String tag, String msg, Object... args) {
        if (sHandler.isLoggable(6)) {
            sHandler.wtf(tag, formatString(msg, args));
        }
    }

    public static void wtf(String tag, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(6)) {
            sHandler.wtf(tag, formatString(msg, args), tr);
        }
    }

    public static void wtf(Class<?> cls, String msg, Object... args) {
        if (sHandler.isLoggable(6)) {
            sHandler.wtf(getTag(cls), formatString(msg, args));
        }
    }

    public static void wtf(Class<?> cls, Throwable tr, String msg, Object... args) {
        if (sHandler.isLoggable(6)) {
            sHandler.wtf(getTag(cls), formatString(msg, args), tr);
        }
    }

    public static void wtf(String tag, String msg, Throwable tr) {
        if (sHandler.isLoggable(6)) {
            sHandler.wtf(tag, msg, tr);
        }
    }

    public static void wtf(Class<?> cls, String msg, Throwable tr) {
        if (sHandler.isLoggable(6)) {
            sHandler.wtf(getTag(cls), msg, tr);
        }
    }

    private static String formatString(String str, Object... args) {
        return String.format(null, str, args);
    }

    private static String getTag(Class<?> clazz) {
        return clazz.getSimpleName();
    }
}
