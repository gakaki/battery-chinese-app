package com.bun.miitmdid.p005c.p006b;

import android.content.Context;
import android.os.IBinder;
import com.asus.msa.SupplementaryDID.IDidAidlInterface;
import com.asus.msa.sdid.IDIDBinderStatusListener;
import com.asus.msa.sdid.SupplementaryDIDManager;
import com.bun.supplier.InnerIdSupplier;
import com.bun.supplier.SupplierListener;

/* JADX INFO: renamed from: com.bun.miitmdid.c.b.a */
/* JADX INFO: loaded from: classes.dex */
public class C1204a implements InnerIdSupplier, IDIDBinderStatusListener {

    /* JADX INFO: renamed from: a */
    private SupplierListener f4496a;

    /* JADX INFO: renamed from: f */
    private SupplementaryDIDManager f4501f;

    /* JADX INFO: renamed from: b */
    private String f4497b = "";

    /* JADX INFO: renamed from: c */
    private String f4498c = "";

    /* JADX INFO: renamed from: d */
    private String f4499d = "";

    /* JADX INFO: renamed from: e */
    private String f4500e = "";

    /* JADX INFO: renamed from: g */
    private boolean f4502g = false;

    /* JADX INFO: renamed from: h */
    private boolean f4503h = false;

    public C1204a(Context context, SupplierListener supplierListener) {
        this.f4496a = supplierListener;
        this.f4501f = new SupplementaryDIDManager(context);
    }

    @Override // com.asus.msa.sdid.IDIDBinderStatusListener
    /* JADX INFO: renamed from: a */
    public native void mo4184a(IDidAidlInterface iDidAidlInterface);

    @Override // com.bun.supplier.InnerIdSupplier
    /* JADX INFO: renamed from: a */
    public native void mo4833a(SupplierListener supplierListener);

    @Override // com.bun.supplier.InnerIdSupplier
    /* JADX INFO: renamed from: a */
    public native boolean mo4834a();

    @Override // android.os.IInterface
    public native IBinder asBinder();

    @Override // com.asus.msa.sdid.IDIDBinderStatusListener
    /* JADX INFO: renamed from: b */
    public native void mo4185b();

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
