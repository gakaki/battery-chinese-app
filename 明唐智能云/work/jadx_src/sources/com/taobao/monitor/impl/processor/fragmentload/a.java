package com.taobao.monitor.impl.processor.fragmentload;

import androidx.fragment.app.Fragment;
import com.taobao.monitor.impl.data.GlobalStats;
import com.taobao.monitor.impl.processor.IProcessorFactory;
import com.taobao.monitor.impl.trace.l;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: FragmentModelLifecycle.java */
/* JADX INFO: loaded from: classes2.dex */
public class a implements l.a {
    private Fragment a;
    private Map<Fragment, InterfaceC0083a> map = new HashMap();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Map<Fragment, b> f381a = new HashMap();
    private int k = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final IProcessorFactory<d> f380a = new e();
    private final IProcessorFactory<com.taobao.monitor.impl.processor.fragmentload.b> b = new c();

    /* JADX INFO: renamed from: com.taobao.monitor.impl.processor.fragmentload.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: FragmentModelLifecycle.java */
    public interface InterfaceC0083a {
        void a(Fragment fragment, long j);

        void b(Fragment fragment, long j);

        void c(Fragment fragment, long j);

        void d(Fragment fragment, long j);

        void e(Fragment fragment, long j);

        void f(Fragment fragment, long j);

        void g(Fragment fragment, long j);

        void h(Fragment fragment, long j);

        void i(Fragment fragment, long j);

        void j(Fragment fragment, long j);

        void k(Fragment fragment, long j);

        void l(Fragment fragment, long j);

        void m(Fragment fragment, long j);

        void n(Fragment fragment, long j);
    }

    /* JADX INFO: compiled from: FragmentModelLifecycle.java */
    public interface b {
        void g(Fragment fragment);

        void j(Fragment fragment);
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void a(Fragment fragment, long j) {
        GlobalStats.activityStatusManager.b(fragment.getClass().getName());
        InterfaceC0083a interfaceC0083a = (InterfaceC0083a) this.f380a.createProcessor();
        if (interfaceC0083a != null) {
            this.map.put(fragment, interfaceC0083a);
            interfaceC0083a.a(fragment, j);
            this.a = fragment;
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void b(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.b(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void c(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.c(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void d(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.d(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void e(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.e(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void f(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.f(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void g(Fragment fragment, long j) {
        b bVar;
        this.k++;
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.g(fragment, j);
        }
        if (this.a != fragment && FragmentInterceptorProxy.INSTANCE.needPopFragment(fragment) && (bVar = (b) this.b.createProcessor()) != null) {
            bVar.g(fragment);
            this.f381a.put(fragment, bVar);
        }
        this.a = fragment;
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void h(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.h(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void i(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.i(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void j(Fragment fragment, long j) {
        this.k--;
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.j(fragment, j);
        }
        b bVar = this.f381a.get(fragment);
        if (bVar != null) {
            bVar.j(fragment);
            this.f381a.remove(fragment);
        }
        if (this.k == 0) {
            this.a = null;
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void k(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.k(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void l(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.l(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void m(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.m(fragment, j);
        }
    }

    @Override // com.taobao.monitor.impl.trace.l.a
    public void n(Fragment fragment, long j) {
        InterfaceC0083a interfaceC0083a = this.map.get(fragment);
        if (interfaceC0083a != null) {
            interfaceC0083a.n(fragment, j);
        }
        this.map.remove(fragment);
    }
}
