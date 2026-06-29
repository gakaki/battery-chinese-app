package com.bun.miitmdid.supplier.msa;

import android.os.AsyncTask;
import com.bun.lib.InterfaceC1193c;
import com.bun.miitmdid.p005c.p009e.InterfaceC1207a;

/* JADX INFO: renamed from: com.bun.miitmdid.supplier.msa.a */
/* JADX INFO: loaded from: classes.dex */
public class AsyncTaskC1225a extends AsyncTask<Void, Void, Boolean> {

    /* JADX INFO: renamed from: a */
    public InterfaceC1193c f4560a;

    /* JADX INFO: renamed from: b */
    public InterfaceC1207a f4561b;

    public AsyncTaskC1225a(InterfaceC1193c interfaceC1193c, InterfaceC1207a interfaceC1207a) {
        this.f4560a = interfaceC1193c;
        this.f4561b = interfaceC1207a;
    }

    /* JADX INFO: renamed from: a */
    protected native Boolean m4889a(Void... voidArr);

    /* JADX INFO: renamed from: a */
    protected native void m4890a(Boolean bool);

    @Override // android.os.AsyncTask
    protected native /* bridge */ /* synthetic */ Boolean doInBackground(Void[] voidArr);

    @Override // android.os.AsyncTask
    protected native /* bridge */ /* synthetic */ void onPostExecute(Boolean bool);
}
