package com.bun.miitmdid.p005c.p008d;

import android.content.Context;
import com.bun.supplier.InnerIdSupplier;
import com.bun.supplier.SupplierListener;

/* JADX INFO: renamed from: com.bun.miitmdid.c.d.a */
/* JADX INFO: loaded from: classes.dex */
public class C1206a implements InnerIdSupplier {

    /* JADX INFO: renamed from: a */
    private Context f4504a;

    /* JADX INFO: renamed from: f */
    private SupplierListener f4509f;

    /* JADX INFO: renamed from: e */
    private boolean f4508e = false;

    /* JADX INFO: renamed from: b */
    private String f4505b = "";

    /* JADX INFO: renamed from: c */
    private String f4506c = "";

    /* JADX INFO: renamed from: d */
    private String f4507d = "";

    /* JADX INFO: renamed from: com.bun.miitmdid.c.d.a$a */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public native void run();
    }

    public C1206a(Context context) {
        this.f4504a = context;
    }

    /* JADX INFO: renamed from: a */
    static native /* synthetic */ Context m4838a(C1206a c1206a);

    /* JADX INFO: renamed from: a */
    static native /* synthetic */ String m4839a(C1206a c1206a, String str);

    /* JADX INFO: renamed from: b */
    private native void m4840b();

    /* JADX INFO: renamed from: b */
    static native /* synthetic */ void m4841b(C1206a c1206a);

    @Override // com.bun.supplier.InnerIdSupplier
    /* JADX INFO: renamed from: a */
    public native void mo4833a(SupplierListener supplierListener);

    @Override // com.bun.supplier.InnerIdSupplier
    /* JADX INFO: renamed from: a */
    public native boolean mo4834a();

    @Override // com.bun.supplier.IdSupplier
    public native String getAAID();

    @Override // com.bun.supplier.IdSupplier
    public native String getOAID();

    @Override // com.bun.supplier.InnerIdSupplier
    public native String getUDID();

    @Override // com.bun.supplier.IdSupplier
    public native String getVAID();

    @Override // com.bun.supplier.IdSupplier
    public native boolean isSupported();

    @Override // com.bun.supplier.InnerIdSupplier
    public native void shutDown();
}
