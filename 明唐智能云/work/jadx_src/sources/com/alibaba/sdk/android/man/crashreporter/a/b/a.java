package com.alibaba.sdk.android.man.crashreporter.a.b;

import android.os.Looper;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Map;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public class a extends Error {
    private static final long serialVersionUID = 1;
    private final Map<Thread, StackTraceElement[]> b;

    /* JADX INFO: renamed from: com.alibaba.sdk.android.man.crashreporter.a.b.a$a, reason: collision with other inner class name */
    private static class C0028a {
        private final StackTraceElement[] a;
        private final String r;

        /* JADX INFO: renamed from: com.alibaba.sdk.android.man.crashreporter.a.b.a$a$a, reason: collision with other inner class name */
        private class C0029a extends Throwable {
            private C0029a(C0029a c0029a) {
                super(C0028a.this.r, c0029a);
            }

            @Override // java.lang.Throwable
            public Throwable fillInStackTrace() {
                setStackTrace(C0028a.this.a);
                return this;
            }
        }

        private C0028a(String str, StackTraceElement[] stackTraceElementArr) {
            this.r = str;
            this.a = stackTraceElementArr;
        }
    }

    private a(C0028a.C0029a c0029a, Map<Thread, StackTraceElement[]> map) {
        super("Application Not Responding", c0029a);
        this.b = map;
    }

    public Map<Thread, StackTraceElement[]> c() {
        return this.b;
    }

    @Override // java.lang.Throwable
    public Throwable fillInStackTrace() {
        setStackTrace(new StackTraceElement[0]);
        return this;
    }

    public static a a(String str, boolean z) {
        final Thread thread = Looper.getMainLooper().getThread();
        TreeMap treeMap = new TreeMap(new Comparator<Thread>() { // from class: com.alibaba.sdk.android.man.crashreporter.a.b.a.1
            @Override // java.util.Comparator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public int compare(Thread thread2, Thread thread3) {
                if (thread2 == thread3) {
                    return 0;
                }
                Thread thread4 = thread;
                if (thread2 == thread4) {
                    return 1;
                }
                if (thread3 == thread4) {
                    return -1;
                }
                return thread3.getName().compareTo(thread2.getName());
            }
        });
        for (Map.Entry<Thread, StackTraceElement[]> entry : Thread.getAllStackTraces().entrySet()) {
            if (entry.getKey() == thread || (entry.getKey().getName().startsWith(str) && (z || entry.getValue().length > 0))) {
                treeMap.put(entry.getKey(), entry.getValue());
            }
        }
        C0028a.C0029a c0029a = null;
        for (Map.Entry entry2 : treeMap.entrySet()) {
            C0028a c0028a = new C0028a(((Thread) entry2.getKey()).getName(), (StackTraceElement[]) entry2.getValue());
            c0028a.getClass();
            c0029a = new C0028a.C0029a(c0029a);
        }
        return new a(c0029a, treeMap);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static a a() {
        Thread thread = Looper.getMainLooper().getThread();
        StackTraceElement[] stackTrace = thread.getStackTrace();
        HashMap map = new HashMap(1);
        map.put(thread, stackTrace);
        C0028a c0028a = new C0028a(thread.getName(), stackTrace);
        c0028a.getClass();
        return new a(new C0028a.C0029a(0 == true ? 1 : 0), map);
    }

    public static Map<Thread, StackTraceElement[]> d() {
        Thread threadCurrentThread = Thread.currentThread();
        if (threadCurrentThread == null) {
            return null;
        }
        HashMap map = new HashMap(1);
        StackTraceElement[] stackTrace = threadCurrentThread.getStackTrace();
        if (stackTrace == null) {
            return null;
        }
        map.put(threadCurrentThread, stackTrace);
        return map;
    }

    public static Map<Thread, StackTraceElement[]> e() {
        Thread thread = Looper.getMainLooper().getThread();
        if (thread == null) {
            return null;
        }
        HashMap map = new HashMap(1);
        StackTraceElement[] stackTrace = thread.getStackTrace();
        if (stackTrace == null) {
            return null;
        }
        map.put(thread, stackTrace);
        return map;
    }
}
