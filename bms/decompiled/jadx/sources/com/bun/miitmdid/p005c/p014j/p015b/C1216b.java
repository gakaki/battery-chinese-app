package com.bun.miitmdid.p005c.p014j.p015b;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;

/* JADX INFO: renamed from: com.bun.miitmdid.c.j.b.b */
/* JADX INFO: loaded from: classes.dex */
public class C1216b {

    /* JADX INFO: renamed from: a */
    private static Context f4533a;

    /* JADX INFO: renamed from: b */
    private static boolean f4534b;

    /* JADX INFO: renamed from: c */
    private static C1216b f4535c;

    /* JADX INFO: renamed from: d */
    private static C1215a f4536d;

    /* JADX INFO: renamed from: e */
    private static C1217c f4537e;

    /* JADX INFO: renamed from: f */
    private static C1217c f4538f;

    /* JADX INFO: renamed from: g */
    private static C1217c f4539g;

    /* JADX INFO: renamed from: h */
    private static Object f4540h = new Object();

    /* JADX INFO: renamed from: i */
    private static HandlerThread f4541i;

    /* JADX INFO: renamed from: j */
    private static Handler f4542j;

    /* JADX INFO: renamed from: k */
    private static String f4543k;

    /* JADX INFO: renamed from: l */
    private static String f4544l;

    /* JADX INFO: renamed from: m */
    private static String f4545m;

    /* JADX INFO: renamed from: n */
    private static String f4546n;

    /* JADX INFO: renamed from: com.bun.miitmdid.c.j.b.b$a */
    static final class a extends Handler {
        a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public native void handleMessage(Message message);
    }

    private C1216b() {
    }

    /* JADX INFO: renamed from: a */
    public static native C1216b m4861a(Context context);

    /* JADX INFO: renamed from: a */
    public static native String m4862a(String str, String str2);

    /* JADX INFO: renamed from: a */
    private static native void m4863a(Context context, int i, String str);

    /* JADX INFO: renamed from: b */
    private native void m4864b(int i, String str);

    /* JADX INFO: renamed from: c */
    static native /* synthetic */ C1215a m4865c();

    /* JADX INFO: renamed from: c */
    static native /* synthetic */ String m4866c(String str);

    /* JADX INFO: renamed from: d */
    static native /* synthetic */ Object m4867d();

    /* JADX INFO: renamed from: e */
    public static native void m4868e();

    /* JADX INFO: renamed from: f */
    private static native void m4869f();

    /* JADX INFO: renamed from: a */
    public native String m4870a();

    /* JADX INFO: renamed from: a */
    public native String m4871a(String str);

    /* JADX INFO: renamed from: a */
    public native void m4872a(int i, String str);

    /* JADX INFO: renamed from: b */
    public native String m4873b(String str);

    /* JADX INFO: renamed from: b */
    public native boolean m4874b();
}
