package com.bun.miitmdid.p005c.p014j;

import android.content.Context;
import com.bun.supplier.InnerIdSupplier;
import com.bun.supplier.SupplierListener;

/* JADX INFO: renamed from: com.bun.miitmdid.c.j.a */
/* JADX INFO: loaded from: classes.dex */
public class C1214a implements InnerIdSupplier {

    /* JADX INFO: renamed from: a */
    private String f4528a = "";

    /* JADX INFO: renamed from: b */
    private Context f4529b;

    /* JADX INFO: renamed from: com.bun.miitmdid.c.j.a$a */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ SupplierListener f4530a;

        a(SupplierListener supplierListener) {
            this.f4530a = supplierListener;
        }

        @Override // java.lang.Runnable
        public native void run();
    }

    public C1214a(Context context) {
        this.f4529b = context;
    }

    @Override // com.bun.supplier.InnerIdSupplier
    /* JADX INFO: renamed from: a */
    public native void mo4833a(SupplierListener supplierListener);

    /* JADX INFO: renamed from: a */
    public native void m4859a(String str);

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
