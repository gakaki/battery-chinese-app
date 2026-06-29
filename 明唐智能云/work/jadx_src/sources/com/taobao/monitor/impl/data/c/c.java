package com.taobao.monitor.impl.data.c;

import com.taobao.monitor.impl.common.Global;
import com.taobao.monitor.impl.logger.DataLoggerUtils;
import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.trace.e;

/* JADX INFO: compiled from: GCSignalSender.java */
/* JADX INFO: loaded from: classes2.dex */
class c {
    private static a a = new a();

    static void k() {
        Global.instance().handler().post(a);
    }

    /* JADX INFO: compiled from: GCSignalSender.java */
    private static class a implements Runnable {
        private a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            Global.instance().handler().removeCallbacks(c.a);
            IDispatcher iDispatcherA = com.taobao.monitor.impl.common.a.a("APPLICATION_GC_DISPATCHER");
            if (iDispatcherA instanceof e) {
                ((e) iDispatcherA).r();
            }
            DataLoggerUtils.log("gc", new Object[0]);
        }
    }
}
