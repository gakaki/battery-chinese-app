package com.taobao.monitor.impl.data.a;

import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.Window;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: WindowCallbackProxy.java */
/* JADX INFO: loaded from: classes2.dex */
class d implements InvocationHandler {
    private final Window.Callback a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final a f363a;

    /* JADX INFO: compiled from: WindowCallbackProxy.java */
    public interface a {
        void a(KeyEvent keyEvent);

        void a(MotionEvent motionEvent);
    }

    d(Window.Callback callback, a aVar) {
        this.a = callback;
        this.f363a = aVar;
    }

    @Override // java.lang.reflect.InvocationHandler
    public Object invoke(Object obj, Method method, Object[] objArr) throws Throwable {
        a aVar;
        String name = method.getName();
        if ("dispatchTouchEvent".equals(name)) {
            a aVar2 = this.f363a;
            if (aVar2 != null && objArr != null && objArr.length >= 1) {
                Object obj2 = objArr[0];
                if (obj2 instanceof MotionEvent) {
                    aVar2.a((MotionEvent) obj2);
                }
            }
        } else if ("dispatchKeyEvent".equals(name) && (aVar = this.f363a) != null && objArr != null && objArr.length >= 1) {
            Object obj3 = objArr[0];
            if (obj3 instanceof KeyEvent) {
                aVar.a((KeyEvent) obj3);
            }
        }
        return method.invoke(this.a, objArr);
    }
}
