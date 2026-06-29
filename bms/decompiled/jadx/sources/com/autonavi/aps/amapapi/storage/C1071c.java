package com.autonavi.aps.amapapi.storage;

import android.database.sqlite.SQLiteDatabase;
import com.amap.api.col.p1093sl.InterfaceC0768kf;
import com.autonavi.aps.amapapi.utils.C1079b;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.storage.c */
/* JADX INFO: compiled from: SdCardDbCreator.java */
/* JADX INFO: loaded from: classes.dex */
public class C1071c implements InterfaceC0768kf {
    @Override // com.amap.api.col.p1093sl.InterfaceC0768kf
    /* JADX INFO: renamed from: a */
    public final void mo1140a(SQLiteDatabase sQLiteDatabase, int i) {
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0768kf
    /* JADX INFO: renamed from: b */
    public final String mo1141b() {
        return "alsn20170807.db";
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0768kf
    /* JADX INFO: renamed from: c */
    public final int mo1142c() {
        return 1;
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0768kf
    /* JADX INFO: renamed from: a */
    public final void mo1139a(SQLiteDatabase sQLiteDatabase) {
        try {
            sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS c (_id integer primary key autoincrement, a2 varchar(100), a4 varchar(2000), a3 LONG );");
        } catch (Throwable th) {
            C1079b.m4607a(th, "SdCardDbCreator", "onCreate");
        }
    }
}
