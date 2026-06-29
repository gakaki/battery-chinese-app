package com.taobao.monitor;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import com.taobao.monitor.procedure.ProcedureFactory;
import com.taobao.monitor.procedure.ProcedureManager;

/* JADX INFO: compiled from: ProcedureGlobal.java */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    private Context context;
    private final Handler handler;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public static final ProcedureManager f337a = new ProcedureManager();
    public static final ProcedureFactory a = new ProcedureFactory();

    /* JADX INFO: renamed from: com.taobao.monitor.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ProcedureGlobal.java */
    private static class C0078a {
        static final a a = new a();
    }

    private a() {
        HandlerThread handlerThread = new HandlerThread("APM-Procedure");
        handlerThread.start();
        this.handler = new Handler(handlerThread.getLooper());
    }

    public static a a() {
        return C0078a.a;
    }

    public Context context() {
        return this.context;
    }

    a a(Context context) {
        this.context = context;
        return this;
    }

    public Handler handler() {
        return this.handler;
    }
}
