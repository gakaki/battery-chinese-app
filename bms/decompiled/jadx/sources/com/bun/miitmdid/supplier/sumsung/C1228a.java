package com.bun.miitmdid.supplier.sumsung;

import android.content.Context;
import com.bun.miitmdid.p005c.p009e.InterfaceC1207a;
import com.bun.supplier.InnerIdSupplier;
import com.bun.supplier.SupplierListener;

/* JADX INFO: renamed from: com.bun.miitmdid.supplier.sumsung.a */
/* JADX INFO: loaded from: classes.dex */
public class C1228a implements InnerIdSupplier, InterfaceC1207a {

    /* JADX INFO: renamed from: a */
    public SupplierListener f4565a;

    /* JADX INFO: renamed from: b */
    private SumsungCore f4566b;

    public C1228a(Context context, SupplierListener supplierListener) {
        this.f4565a = supplierListener;
        this.f4566b = new SumsungCore(context, this);
    }

    @Override // com.bun.supplier.InnerIdSupplier
    /* JADX INFO: renamed from: a */
    public native void mo4833a(SupplierListener supplierListener);

    @Override // com.bun.miitmdid.p005c.p009e.InterfaceC1207a
    /* JADX INFO: renamed from: a */
    public native void mo4842a(boolean z);

    @Override // com.bun.supplier.InnerIdSupplier
    /* JADX INFO: renamed from: a */
    public native boolean mo4834a();

    @Override // com.bun.miitmdid.p005c.p009e.InterfaceC1207a
    /* JADX INFO: renamed from: b */
    public native void mo4843b();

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
