package com.alipay.sdk.m.t0;

import android.database.ContentObserver;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class d extends ContentObserver {
    public static final String d = "VMS_IDLG_SDK_Observer";
    public String a;
    public int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public c f336c;

    public d(c cVar, int i, String str) {
        super(null);
        this.f336c = cVar;
        this.b = i;
        this.a = str;
    }

    @Override // android.database.ContentObserver
    public void onChange(boolean z) {
        c cVar = this.f336c;
        if (cVar != null) {
            cVar.a(this.b, this.a);
        } else {
            Log.e(d, "mIdentifierIdClient is null");
        }
    }
}
