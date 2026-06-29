package com.bun.miitmdid.p005c.p012h;

import android.content.Context;
import com.bun.supplier.InnerIdSupplier;
import com.bun.supplier.SupplierListener;

/* JADX INFO: renamed from: com.bun.miitmdid.c.h.b */
/* JADX INFO: loaded from: classes.dex */
public class C1212b implements InnerIdSupplier {

    /* JADX INFO: renamed from: a */
    private Context f4522a;

    /* JADX INFO: renamed from: com.bun.miitmdid.c.h.b$a */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ SupplierListener f4523a;

        a(SupplierListener supplierListener) {
            this.f4523a = supplierListener;
        }

        @Override // java.lang.Runnable
        public native void run();
    }

    public C1212b(Context context) {
        this.f4522a = context;
    }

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
