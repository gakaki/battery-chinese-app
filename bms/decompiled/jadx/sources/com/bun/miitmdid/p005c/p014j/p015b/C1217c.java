package com.bun.miitmdid.p005c.p014j.p015b;

import android.database.ContentObserver;

/* JADX INFO: renamed from: com.bun.miitmdid.c.j.b.c */
/* JADX INFO: loaded from: classes.dex */
public class C1217c extends ContentObserver {

    /* JADX INFO: renamed from: a */
    private String f4547a;

    /* JADX INFO: renamed from: b */
    private int f4548b;

    /* JADX INFO: renamed from: c */
    private C1216b f4549c;

    public C1217c(C1216b c1216b, int i, String str) {
        super(null);
        this.f4549c = c1216b;
        this.f4548b = i;
        this.f4547a = str;
    }

    @Override // android.database.ContentObserver
    public native void onChange(boolean z);
}
