package com.xiaomi.push;

import java.util.LinkedList;

/* JADX INFO: loaded from: classes2.dex */
public class bl {
    private LinkedList<a> a = new LinkedList<>();

    public static class a {
        private static final bl a = new bl();

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public int f603a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public Object f604a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public String f605a;

        a(int i, Object obj) {
            this.f603a = i;
            this.f604a = obj;
        }
    }

    public static bl a() {
        return a.a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private void m347a() {
        if (this.a.size() > 100) {
            this.a.removeFirst();
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized int m348a() {
        return this.a.size();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized LinkedList<a> m349a() {
        LinkedList<a> linkedList;
        linkedList = this.a;
        this.a = new LinkedList<>();
        return linkedList;
    }

    public synchronized void a(Object obj) {
        this.a.add(new a(0, obj));
        m347a();
    }
}
