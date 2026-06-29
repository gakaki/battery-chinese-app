package com.taobao.monitor.impl.trace;

import com.taobao.monitor.impl.common.Global;
import com.taobao.monitor.impl.logger.Logger;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: AbsDispatcher.java */
/* JADX INFO: loaded from: classes2.dex */
public class a<LISTENER> implements IDispatcher<LISTENER> {
    private final List<LISTENER> a = new ArrayList();

    /* JADX INFO: renamed from: com.taobao.monitor.impl.trace.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: AbsDispatcher.java */
    protected interface InterfaceC0084a<LISTENER> {
        void c(LISTENER listener);
    }

    protected a() {
        Logger.i("AbsDispatcher", getClass().getSimpleName(), " init");
    }

    @Override // com.taobao.monitor.impl.trace.IDispatcher
    public final void addListener(final LISTENER listener) {
        if ((this instanceof h) || listener == null || !a(listener)) {
            return;
        }
        c(new Runnable() { // from class: com.taobao.monitor.impl.trace.a.1
            @Override // java.lang.Runnable
            public void run() {
                if (a.this.a.contains(listener)) {
                    return;
                }
                a.this.a.add(listener);
            }
        });
    }

    private boolean a(LISTENER listener) {
        return a(listener, a());
    }

    private boolean a(LISTENER listener, Class cls) {
        if (cls == null) {
            return false;
        }
        return cls.isInstance(listener);
    }

    private Class a() {
        Type[] actualTypeArguments;
        Type genericSuperclass = getClass().getGenericSuperclass();
        if (!(genericSuperclass instanceof ParameterizedType) || (actualTypeArguments = ((ParameterizedType) genericSuperclass).getActualTypeArguments()) == null || actualTypeArguments.length == 0) {
            return Object.class;
        }
        return (Class) actualTypeArguments[0];
    }

    @Override // com.taobao.monitor.impl.trace.IDispatcher
    public final void removeListener(final LISTENER listener) {
        if ((this instanceof h) || listener == null) {
            return;
        }
        c(new Runnable() { // from class: com.taobao.monitor.impl.trace.a.2
            @Override // java.lang.Runnable
            public void run() {
                a.this.a.remove(listener);
            }
        });
    }

    private void c(Runnable runnable) {
        Global.instance().handler().post(runnable);
    }

    protected final void a(final InterfaceC0084a<LISTENER> interfaceC0084a) {
        c(new Runnable() { // from class: com.taobao.monitor.impl.trace.a.3
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = a.this.a.iterator();
                while (it.hasNext()) {
                    interfaceC0084a.c(it.next());
                }
            }
        });
    }
}
