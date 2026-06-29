package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Bundle;
import com.amap.api.col.p1093sl.C0539bt;
import com.amap.api.col.p1093sl.InterfaceC0545bz;
import java.io.IOException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.be */
/* JADX INFO: compiled from: OfflineMapDownloadTask.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0524be extends AbstractRunnableC0821me implements C0539bt.a {

    /* JADX INFO: renamed from: a */
    private C0539bt f413a;

    /* JADX INFO: renamed from: b */
    private C0541bv f414b;

    /* JADX INFO: renamed from: c */
    private InterfaceC0544by f415c;

    /* JADX INFO: renamed from: d */
    private Context f416d;

    /* JADX INFO: renamed from: e */
    private Bundle f417e;

    /* JADX INFO: renamed from: g */
    private boolean f418g;

    private C0524be(InterfaceC0544by interfaceC0544by, Context context) {
        this.f417e = new Bundle();
        this.f418g = false;
        this.f415c = interfaceC0544by;
        this.f416d = context;
    }

    public C0524be(InterfaceC0544by interfaceC0544by, Context context, byte b) {
        this(interfaceC0544by, context);
    }

    @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
    public final void runTask() {
        if (this.f415c.mo1001u()) {
            this.f415c.mo977a(InterfaceC0545bz.a.file_io_exception);
            return;
        }
        try {
            m1101e();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1102a() {
        this.f418g = true;
        C0539bt c0539bt = this.f413a;
        if (c0539bt != null) {
            c0539bt.m1171b();
        } else {
            cancelTask();
        }
        C0541bv c0541bv = this.f414b;
        if (c0541bv != null) {
            c0541bv.m1183a();
        }
    }

    /* JADX INFO: renamed from: d */
    private String m1100d() {
        return C0598dy.m1568c(this.f416d);
    }

    /* JADX INFO: renamed from: e */
    private void m1101e() throws IOException {
        C0539bt c0539bt = new C0539bt(new C0540bu(this.f415c.getUrl(), m1100d(), this.f415c.mo1002v(), this.f415c.mo1003w()), this.f415c.getUrl(), this.f416d, this.f415c);
        this.f413a = c0539bt;
        c0539bt.m1170a(this);
        InterfaceC0544by interfaceC0544by = this.f415c;
        this.f414b = new C0541bv(interfaceC0544by, interfaceC0544by);
        if (this.f418g) {
            return;
        }
        this.f413a.m1169a();
    }

    /* JADX INFO: renamed from: b */
    public final void m1103b() {
        Bundle bundle = this.f417e;
        if (bundle != null) {
            bundle.clear();
            this.f417e = null;
        }
    }

    @Override // com.amap.api.col.p1093sl.C0539bt.a
    /* JADX INFO: renamed from: c */
    public final void mo1104c() {
        C0541bv c0541bv = this.f414b;
        if (c0541bv != null) {
            c0541bv.m1184b();
        }
    }
}
