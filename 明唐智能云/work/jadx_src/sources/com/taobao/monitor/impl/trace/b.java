package com.taobao.monitor.impl.trace;

import android.app.Activity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import com.taobao.monitor.impl.trace.a;

/* JADX INFO: compiled from: ActivityEventDispatcher.java */
/* JADX INFO: loaded from: classes2.dex */
public class b extends com.taobao.monitor.impl.trace.a<a> {

    /* JADX INFO: compiled from: ActivityEventDispatcher.java */
    public interface a {
        void a(Activity activity, KeyEvent keyEvent, long j);

        void a(Activity activity, MotionEvent motionEvent, long j);
    }

    public void a(final Activity activity, final KeyEvent keyEvent, final long j) {
        a((a.InterfaceC0084a) new a.InterfaceC0084a<a>() { // from class: com.taobao.monitor.impl.trace.b.1
            @Override // com.taobao.monitor.impl.trace.a.InterfaceC0084a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void c(a aVar) {
                aVar.a(activity, keyEvent, j);
            }
        });
    }

    public void a(final Activity activity, final MotionEvent motionEvent, final long j) {
        a((a.InterfaceC0084a) new a.InterfaceC0084a<a>() { // from class: com.taobao.monitor.impl.trace.b.2
            @Override // com.taobao.monitor.impl.trace.a.InterfaceC0084a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void c(a aVar) {
                aVar.a(activity, motionEvent, j);
            }
        });
    }
}
