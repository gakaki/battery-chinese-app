package com.taobao.monitor.impl.processor.launcher;

import android.app.Activity;
import android.os.Bundle;
import com.taobao.monitor.impl.processor.IProcessor;
import com.taobao.monitor.impl.processor.IProcessorFactory;
import com.taobao.monitor.impl.trace.c;

/* JADX INFO: compiled from: LauncherModelLifeCycle.java */
/* JADX INFO: loaded from: classes2.dex */
public class a implements IProcessor.a, c.a {
    private b a = null;
    private int count = 0;
    private final IProcessorFactory<b> c = new c();

    @Override // com.taobao.monitor.impl.processor.IProcessor.a
    public void a(IProcessor iProcessor) {
    }

    @Override // com.taobao.monitor.impl.trace.c.a
    public void a(Activity activity, Bundle bundle, long j) {
        if (this.count == 0) {
            b bVar = (b) this.c.createProcessor();
            this.a = bVar;
            if (bVar != null) {
                bVar.a(this);
            }
        }
        b bVar2 = this.a;
        if (bVar2 != null) {
            bVar2.a(activity, bundle, j);
        }
        this.count++;
    }

    @Override // com.taobao.monitor.impl.trace.c.a
    public void a(Activity activity, long j) {
        b bVar = this.a;
        if (bVar != null) {
            bVar.a(activity, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.c.a
    public void b(Activity activity, long j) {
        b bVar = this.a;
        if (bVar != null) {
            bVar.b(activity, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.c.a
    public void c(Activity activity, long j) {
        b bVar = this.a;
        if (bVar != null) {
            bVar.c(activity, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.c.a
    public void d(Activity activity, long j) {
        b bVar = this.a;
        if (bVar != null) {
            bVar.d(activity, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.c.a
    public void e(Activity activity, long j) {
        b bVar = this.a;
        if (bVar != null) {
            bVar.e(activity, j);
        }
        this.count--;
    }

    @Override // com.taobao.monitor.impl.processor.IProcessor.a
    public void b(IProcessor iProcessor) {
        this.a = null;
    }
}
