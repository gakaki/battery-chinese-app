package com.taobao.monitor.impl.common;

import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.trace.g;

/* JADX INFO: compiled from: APMContext.java */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    private a() {
    }

    public static a a() {
        return C0081a.a;
    }

    public static IDispatcher a(String str) {
        return g.a(str);
    }

    /* JADX INFO: renamed from: com.taobao.monitor.impl.common.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: APMContext.java */
    private static class C0081a {
        private static final a a = new a();
    }
}
