package com.amap.api.col.p1093sl;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bn */
/* JADX INFO: compiled from: OfflineDBCreator.java */
/* JADX INFO: loaded from: classes.dex */
public class C0533bn implements InterfaceC0768kf {

    /* JADX INFO: renamed from: a */
    private static volatile C0533bn f447a;

    @Override // com.amap.api.col.p1093sl.InterfaceC0768kf
    /* JADX INFO: renamed from: b */
    public final String mo1141b() {
        return "offlineDbV4.db";
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0768kf
    /* JADX INFO: renamed from: c */
    public final int mo1142c() {
        return 2;
    }

    /* JADX INFO: renamed from: a */
    public static C0533bn m1138a() {
        if (f447a == null) {
            synchronized (C0533bn.class) {
                if (f447a == null) {
                    f447a = new C0533bn();
                }
            }
        }
        return f447a;
    }

    private C0533bn() {
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0768kf
    /* JADX INFO: renamed from: a */
    public final void mo1139a(SQLiteDatabase sQLiteDatabase) {
        if (sQLiteDatabase == null) {
            return;
        }
        try {
            sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS update_item (_id integer primary key autoincrement, title  TEXT, url TEXT,mAdcode TEXT,fileName TEXT,version TEXT,lLocalLength INTEGER,lRemoteLength INTEGER,localPath TEXT,mIndex INTEGER,isProvince INTEGER NOT NULL,mCompleteCode INTEGER,mCityCode TEXT,mState INTEGER,mPinyin TEXT, UNIQUE(mAdcode));");
            sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS update_item_file (_id integer primary key autoincrement,mAdcode TTEXT, file TEXT);");
            sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS update_item_download_info (_id integer primary key autoincrement,mAdcode TEXT,fileLength integer,splitter integer,startPos integer,endPos integer, UNIQUE(mAdcode));");
        } catch (Throwable th) {
            C0759jx.m2895c(th, "DB", "onCreate");
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0768kf
    /* JADX INFO: renamed from: a */
    public final void mo1140a(SQLiteDatabase sQLiteDatabase, int i) {
        if (sQLiteDatabase != null && i == 1) {
            sQLiteDatabase.execSQL("ALTER TABLE update_item ADD COLUMN mPinyin TEXT;");
            Cursor cursorQuery = sQLiteDatabase.query("update_item", null, null, null, null, null, null);
            if (cursorQuery == null) {
                sQLiteDatabase.close();
                sQLiteDatabase = null;
            }
            if (cursorQuery != null) {
                while (cursorQuery.moveToNext()) {
                    String string = cursorQuery.getString(cursorQuery.getColumnIndex("url"));
                    String strSubstring = string.substring(string.lastIndexOf("/") + 1);
                    sQLiteDatabase.execSQL("update update_item set mPinyin=? where url =?", new String[]{strSubstring.substring(0, strSubstring.lastIndexOf(Operators.DOT_STR)), string});
                }
                cursorQuery.close();
            }
        }
    }
}
