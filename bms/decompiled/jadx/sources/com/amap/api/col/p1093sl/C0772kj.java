package com.amap.api.col.p1093sl;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kj */
/* JADX INFO: compiled from: DB.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0772kj extends SQLiteOpenHelper {

    /* JADX INFO: renamed from: b */
    private static boolean f1974b = true;

    /* JADX INFO: renamed from: c */
    private static boolean f1975c = false;

    /* JADX INFO: renamed from: a */
    private InterfaceC0768kf f1976a;

    public C0772kj(Context context, String str, int i, InterfaceC0768kf interfaceC0768kf) {
        super(context, str, (SQLiteDatabase.CursorFactory) null, i);
        this.f1976a = interfaceC0768kf;
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onCreate(SQLiteDatabase sQLiteDatabase) {
        this.f1976a.mo1139a(sQLiteDatabase);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        this.f1976a.mo1140a(sQLiteDatabase, i);
    }
}
