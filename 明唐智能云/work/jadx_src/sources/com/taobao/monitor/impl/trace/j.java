package com.taobao.monitor.impl.trace;

import android.app.Activity;
import androidx.fragment.app.Fragment;
import com.taobao.monitor.impl.trace.a;

/* JADX INFO: compiled from: FragmentFunctionDispatcher.java */
/* JADX INFO: loaded from: classes2.dex */
public class j extends a<k> implements k {
    public static final j b = new j();

    @Override // com.taobao.monitor.impl.trace.k
    public void a(final Activity activity, final Fragment fragment, final String str, final long j) {
        a((a.InterfaceC0084a) new a.InterfaceC0084a<k>() { // from class: com.taobao.monitor.impl.trace.j.1
            @Override // com.taobao.monitor.impl.trace.a.InterfaceC0084a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void c(k kVar) {
                kVar.a(activity, fragment, str, j);
            }
        });
    }
}
