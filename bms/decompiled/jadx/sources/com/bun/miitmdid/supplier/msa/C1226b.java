package com.bun.miitmdid.supplier.msa;

import android.content.Context;
import android.text.TextUtils;
import com.bun.lib.sysParamters;
import com.bun.miitmdid.p005c.p009e.InterfaceC1207a;
import com.bun.supplier.InnerIdSupplier;
import com.bun.supplier.SupplierListener;

/* JADX INFO: renamed from: com.bun.miitmdid.supplier.msa.b */
/* JADX INFO: loaded from: classes.dex */
public class C1226b implements InnerIdSupplier, InterfaceC1207a {

    /* JADX INFO: renamed from: a */
    public SupplierListener f4562a;

    /* JADX INFO: renamed from: b */
    private MsaClient f4563b;

    public C1226b(Context context) {
        if (MsaClient.CheckService(context)) {
            String strM4796g = sysParamters.m4796g();
            if (!TextUtils.isEmpty(strM4796g)) {
                MsaClient.StartMsaKlService(context, strM4796g);
            }
            this.f4563b = new MsaClient(context, this);
        }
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
