package com.bun.miitmdid.p005c.p013i;

import android.content.Context;
import com.bun.supplier.InnerIdSupplier;
import com.bun.supplier.SupplierListener;
import com.heytap.openid.sdk.OpenIDSDK;

/* JADX INFO: renamed from: com.bun.miitmdid.c.i.a */
/* JADX INFO: loaded from: classes.dex */
public class C1213a implements InnerIdSupplier {

    /* JADX INFO: renamed from: a */
    private Context f4525a;

    /* JADX INFO: renamed from: com.bun.miitmdid.c.i.a$a */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ SupplierListener f4526a;

        a(SupplierListener supplierListener) {
            this.f4526a = supplierListener;
        }

        @Override // java.lang.Runnable
        public native void run();
    }

    public C1213a(Context context) {
        OpenIDSDK.m5001d(context);
        this.f4525a = context;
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
