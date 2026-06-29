package com.taobao.monitor.impl.trace;

import android.content.ComponentCallbacks;
import android.content.res.Configuration;
import com.ali.ha.fulltrace.dump.DumpManager;
import com.ali.ha.fulltrace.event.ReceiverLowMemoryEvent;
import com.taobao.monitor.impl.common.Global;
import com.taobao.monitor.impl.logger.DataLoggerUtils;
import com.taobao.monitor.impl.trace.a;

/* JADX INFO: compiled from: ApplicationLowMemoryDispatcher.java */
/* JADX INFO: loaded from: classes2.dex */
public class f extends com.taobao.monitor.impl.trace.a<a> implements ComponentCallbacks {

    /* JADX INFO: compiled from: ApplicationLowMemoryDispatcher.java */
    public interface a {
        void onLowMemory();
    }

    @Override // android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
    }

    public f() {
        Global.instance().context().registerComponentCallbacks(this);
    }

    public void s() {
        a((a.InterfaceC0084a) new a.InterfaceC0084a<a>() { // from class: com.taobao.monitor.impl.trace.f.1
            @Override // com.taobao.monitor.impl.trace.a.InterfaceC0084a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void c(a aVar) {
                aVar.onLowMemory();
            }
        });
    }

    @Override // android.content.ComponentCallbacks
    public void onLowMemory() {
        DataLoggerUtils.log("ApplicationLowMemory", "onLowMemory");
        s();
        ReceiverLowMemoryEvent receiverLowMemoryEvent = new ReceiverLowMemoryEvent();
        receiverLowMemoryEvent.level = 1.0f;
        DumpManager.getInstance().append(receiverLowMemoryEvent);
    }
}
