package com.alibaba.sdk.android.httpdns.b;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import com.huawei.hms.push.constant.RemoteMessageConst;
import com.taobao.accs.common.Constants;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class d extends SQLiteOpenHelper {
    private static final Object a = new Object();

    d(Context context) {
        super(context, "aliclound_httpdns.db", (SQLiteDatabase.CursorFactory) null, 1);
    }

    private long a(SQLiteDatabase sQLiteDatabase, g gVar) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("host_id", Long.valueOf(gVar.i));
        contentValues.put("ip", gVar.o);
        contentValues.put(RemoteMessageConst.TTL, gVar.p);
        try {
            return sQLiteDatabase.insert("ip", null, contentValues);
        } catch (Exception unused) {
            return 0L;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:29:0x008d A[PHI: r10
      0x008d: PHI (r10v4 android.database.sqlite.SQLiteDatabase) = (r10v3 android.database.sqlite.SQLiteDatabase), (r10v5 android.database.sqlite.SQLiteDatabase) binds: [B:28:0x008b, B:13:0x0071] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.util.List<com.alibaba.sdk.android.httpdns.b.g> a(long r12) throws java.lang.Throwable {
        /*
            r11 = this;
            java.util.ArrayList r0 = new java.util.ArrayList
            r0.<init>()
            r1 = 0
            android.database.sqlite.SQLiteDatabase r10 = r11.getWritableDatabase()     // Catch: java.lang.Throwable -> L78 java.lang.Exception -> L85
            java.lang.String r3 = "ip"
            r4 = 0
            java.lang.String r5 = "host_id=?"
            r2 = 1
            java.lang.String[] r6 = new java.lang.String[r2]     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r2 = 0
            java.lang.String r12 = java.lang.String.valueOf(r12)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r6[r2] = r12     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r7 = 0
            r8 = 0
            r9 = 0
            r2 = r10
            android.database.Cursor r1 = r2.query(r3, r4, r5, r6, r7, r8, r9)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            if (r1 == 0) goto L6c
            int r12 = r1.getCount()     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            if (r12 <= 0) goto L6c
            r1.moveToFirst()     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
        L2c:
            com.alibaba.sdk.android.httpdns.b.g r12 = new com.alibaba.sdk.android.httpdns.b.g     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.<init>()     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = "id"
            int r13 = r1.getColumnIndex(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            int r13 = r1.getInt(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            long r2 = (long) r13     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.id = r2     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = "host_id"
            int r13 = r1.getColumnIndex(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            int r13 = r1.getInt(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            long r2 = (long) r13     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.i = r2     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = "ip"
            int r13 = r1.getColumnIndex(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = r1.getString(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.o = r13     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = "ttl"
            int r13 = r1.getColumnIndex(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = r1.getString(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.p = r13     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r0.add(r12)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            boolean r12 = r1.moveToNext()     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            if (r12 != 0) goto L2c
        L6c:
            if (r1 == 0) goto L71
            r1.close()
        L71:
            if (r10 == 0) goto L90
            goto L8d
        L74:
            r12 = move-exception
            goto L7a
        L76:
            goto L86
        L78:
            r12 = move-exception
            r10 = r1
        L7a:
            if (r1 == 0) goto L7f
            r1.close()
        L7f:
            if (r10 == 0) goto L84
            r10.close()
        L84:
            throw r12
        L85:
            r10 = r1
        L86:
            if (r1 == 0) goto L8b
            r1.close()
        L8b:
            if (r10 == 0) goto L90
        L8d:
            r10.close()
        L90:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.sdk.android.httpdns.b.d.a(long):java.util.List");
    }

    private List<g> a(e eVar) {
        return a(eVar.id);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private void m99a(long j) {
        SQLiteDatabase writableDatabase = null;
        try {
            writableDatabase = getWritableDatabase();
            writableDatabase.delete(Constants.KEY_HOST, "id = ?", new String[]{String.valueOf(j)});
            if (writableDatabase == null) {
                return;
            }
        } catch (Exception unused) {
            if (writableDatabase == null) {
                return;
            }
        } catch (Throwable th) {
            if (writableDatabase != null) {
                writableDatabase.close();
            }
            throw th;
        }
        writableDatabase.close();
    }

    private void a(g gVar) {
        m100b(gVar.id);
    }

    private long b(SQLiteDatabase sQLiteDatabase, g gVar) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("host_id", Long.valueOf(gVar.i));
        contentValues.put("ip", gVar.o);
        contentValues.put(RemoteMessageConst.TTL, gVar.p);
        try {
            return sQLiteDatabase.insert("ipv6", null, contentValues);
        } catch (Exception unused) {
            return 0L;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:29:0x008d A[PHI: r10
      0x008d: PHI (r10v4 android.database.sqlite.SQLiteDatabase) = (r10v3 android.database.sqlite.SQLiteDatabase), (r10v5 android.database.sqlite.SQLiteDatabase) binds: [B:28:0x008b, B:13:0x0071] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.util.List<com.alibaba.sdk.android.httpdns.b.g> b(long r12) throws java.lang.Throwable {
        /*
            r11 = this;
            java.util.ArrayList r0 = new java.util.ArrayList
            r0.<init>()
            r1 = 0
            android.database.sqlite.SQLiteDatabase r10 = r11.getWritableDatabase()     // Catch: java.lang.Throwable -> L78 java.lang.Exception -> L85
            java.lang.String r3 = "ipv6"
            r4 = 0
            java.lang.String r5 = "host_id=?"
            r2 = 1
            java.lang.String[] r6 = new java.lang.String[r2]     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r2 = 0
            java.lang.String r12 = java.lang.String.valueOf(r12)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r6[r2] = r12     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r7 = 0
            r8 = 0
            r9 = 0
            r2 = r10
            android.database.Cursor r1 = r2.query(r3, r4, r5, r6, r7, r8, r9)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            if (r1 == 0) goto L6c
            int r12 = r1.getCount()     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            if (r12 <= 0) goto L6c
            r1.moveToFirst()     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
        L2c:
            com.alibaba.sdk.android.httpdns.b.g r12 = new com.alibaba.sdk.android.httpdns.b.g     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.<init>()     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = "id"
            int r13 = r1.getColumnIndex(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            int r13 = r1.getInt(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            long r2 = (long) r13     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.id = r2     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = "host_id"
            int r13 = r1.getColumnIndex(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            int r13 = r1.getInt(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            long r2 = (long) r13     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.i = r2     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = "ip"
            int r13 = r1.getColumnIndex(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = r1.getString(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.o = r13     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = "ttl"
            int r13 = r1.getColumnIndex(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            java.lang.String r13 = r1.getString(r13)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r12.p = r13     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            r0.add(r12)     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            boolean r12 = r1.moveToNext()     // Catch: java.lang.Throwable -> L74 java.lang.Exception -> L76
            if (r12 != 0) goto L2c
        L6c:
            if (r1 == 0) goto L71
            r1.close()
        L71:
            if (r10 == 0) goto L90
            goto L8d
        L74:
            r12 = move-exception
            goto L7a
        L76:
            goto L86
        L78:
            r12 = move-exception
            r10 = r1
        L7a:
            if (r1 == 0) goto L7f
            r1.close()
        L7f:
            if (r10 == 0) goto L84
            r10.close()
        L84:
            throw r12
        L85:
            r10 = r1
        L86:
            if (r1 == 0) goto L8b
            r1.close()
        L8b:
            if (r10 == 0) goto L90
        L8d:
            r10.close()
        L90:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.sdk.android.httpdns.b.d.b(long):java.util.List");
    }

    private List<g> b(e eVar) {
        return b(eVar.id);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    private void m100b(long j) {
        SQLiteDatabase writableDatabase = null;
        try {
            writableDatabase = getWritableDatabase();
            writableDatabase.delete("ip", "id = ?", new String[]{String.valueOf(j)});
            if (writableDatabase == null) {
                return;
            }
        } catch (Exception unused) {
            if (writableDatabase == null) {
                return;
            }
        } catch (Throwable th) {
            if (writableDatabase != null) {
                writableDatabase.close();
            }
            throw th;
        }
        writableDatabase.close();
    }

    private void b(g gVar) {
        c(gVar.id);
    }

    private void c(long j) {
        SQLiteDatabase writableDatabase = null;
        try {
            writableDatabase = getWritableDatabase();
            writableDatabase.delete("ipv6", "id = ?", new String[]{String.valueOf(j)});
            if (writableDatabase == null) {
                return;
            }
        } catch (Exception unused) {
            if (writableDatabase == null) {
                return;
            }
        } catch (Throwable th) {
            if (writableDatabase != null) {
                writableDatabase.close();
            }
            throw th;
        }
        writableDatabase.close();
    }

    private void c(e eVar) {
        m99a(eVar.id);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    long m101a(e eVar) {
        SQLiteDatabase writableDatabase;
        synchronized (a) {
            b(eVar.m, eVar.host);
            ContentValues contentValues = new ContentValues();
            SQLiteDatabase sQLiteDatabase = null;
            try {
                writableDatabase = getWritableDatabase();
            } catch (Exception unused) {
            } catch (Throwable th) {
                th = th;
            }
            try {
                writableDatabase.beginTransaction();
                contentValues.put(Constants.KEY_HOST, eVar.host);
                contentValues.put("sp", eVar.m);
                contentValues.put("time", c.c(eVar.n));
                contentValues.put("extra", eVar.a);
                contentValues.put("cache_key", eVar.b);
                long jInsert = writableDatabase.insert(Constants.KEY_HOST, null, contentValues);
                eVar.id = jInsert;
                if (eVar.f200a != null) {
                    for (g gVar : eVar.f200a) {
                        gVar.i = jInsert;
                        gVar.id = a(writableDatabase, gVar);
                    }
                }
                if (eVar.f201b != null) {
                    for (g gVar2 : eVar.f201b) {
                        gVar2.i = jInsert;
                        gVar2.id = b(writableDatabase, gVar2);
                    }
                }
                writableDatabase.setTransactionSuccessful();
                if (writableDatabase != null) {
                    writableDatabase.endTransaction();
                    writableDatabase.close();
                }
                return jInsert;
            } catch (Exception unused2) {
                sQLiteDatabase = writableDatabase;
                if (sQLiteDatabase != null) {
                    sQLiteDatabase.endTransaction();
                    sQLiteDatabase.close();
                }
                return 0L;
            } catch (Throwable th2) {
                th = th2;
                sQLiteDatabase = writableDatabase;
                if (sQLiteDatabase != null) {
                    sQLiteDatabase.endTransaction();
                    sQLiteDatabase.close();
                }
                throw th;
            }
        }
    }

    e a(String str, String str2) {
        SQLiteDatabase readableDatabase;
        e eVar;
        e eVar2;
        synchronized (a) {
            Cursor cursor = null;
            eVar2 = null;
            eVar2 = null;
            cursor = null;
            cursor = null;
            Cursor cursor2 = null;
            try {
                try {
                    readableDatabase = getReadableDatabase();
                    try {
                        Cursor cursorQuery = readableDatabase.query(Constants.KEY_HOST, null, "sp=? AND host=?", new String[]{str, str2}, null, null, null);
                        if (cursorQuery != null) {
                            try {
                                try {
                                    if (cursorQuery.getCount() > 0) {
                                        cursorQuery.moveToFirst();
                                        eVar = new e();
                                        try {
                                            eVar.id = cursorQuery.getInt(cursorQuery.getColumnIndex("id"));
                                            eVar.host = cursorQuery.getString(cursorQuery.getColumnIndex(Constants.KEY_HOST));
                                            eVar.m = cursorQuery.getString(cursorQuery.getColumnIndex("sp"));
                                            eVar.n = c.d(cursorQuery.getString(cursorQuery.getColumnIndex("time")));
                                            eVar.f200a = (ArrayList) a(eVar);
                                            eVar.f201b = (ArrayList) b(eVar);
                                            eVar.a = cursorQuery.getString(cursorQuery.getColumnIndex("extra"));
                                            eVar.b = cursorQuery.getString(cursorQuery.getColumnIndex("cache_key"));
                                            eVar2 = eVar;
                                        } catch (Exception unused) {
                                            cursor2 = cursorQuery;
                                            if (cursor2 != null) {
                                                cursor2.close();
                                            }
                                            if (readableDatabase != null) {
                                                readableDatabase.close();
                                            }
                                            eVar2 = eVar;
                                        }
                                    }
                                } catch (Exception unused2) {
                                    eVar = null;
                                }
                            } catch (Throwable th) {
                                th = th;
                                cursor = cursorQuery;
                                if (cursor != null) {
                                    cursor.close();
                                }
                                if (readableDatabase != null) {
                                    readableDatabase.close();
                                }
                                throw th;
                            }
                        }
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        if (readableDatabase != null) {
                            readableDatabase.close();
                        }
                    } catch (Exception unused3) {
                        eVar = null;
                    } catch (Throwable th2) {
                        th = th2;
                    }
                } finally {
                }
            } catch (Exception unused4) {
                eVar = null;
                readableDatabase = null;
            } catch (Throwable th3) {
                th = th3;
                readableDatabase = null;
            }
        }
        return eVar2;
    }

    List<e> b() {
        ArrayList arrayList;
        SQLiteDatabase readableDatabase;
        synchronized (a) {
            arrayList = new ArrayList();
            Cursor cursorQuery = null;
            try {
                readableDatabase = getReadableDatabase();
                try {
                    cursorQuery = readableDatabase.query(Constants.KEY_HOST, null, null, null, null, null, null);
                    if (cursorQuery != null && cursorQuery.getCount() > 0) {
                        cursorQuery.moveToFirst();
                        do {
                            e eVar = new e();
                            eVar.id = cursorQuery.getInt(cursorQuery.getColumnIndex("id"));
                            eVar.host = cursorQuery.getString(cursorQuery.getColumnIndex(Constants.KEY_HOST));
                            eVar.m = cursorQuery.getString(cursorQuery.getColumnIndex("sp"));
                            eVar.n = c.d(cursorQuery.getString(cursorQuery.getColumnIndex("time")));
                            eVar.f200a = (ArrayList) a(eVar);
                            eVar.f201b = (ArrayList) b(eVar);
                            eVar.a = cursorQuery.getString(cursorQuery.getColumnIndex("extra"));
                            eVar.b = cursorQuery.getString(cursorQuery.getColumnIndex("cache_key"));
                            arrayList.add(eVar);
                        } while (cursorQuery.moveToNext());
                    }
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                } catch (Exception unused) {
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    if (readableDatabase != null) {
                    }
                    return arrayList;
                } catch (Throwable th) {
                    th = th;
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    if (readableDatabase != null) {
                        readableDatabase.close();
                    }
                    throw th;
                }
            } catch (Exception unused2) {
                readableDatabase = null;
            } catch (Throwable th2) {
                th = th2;
                readableDatabase = null;
            }
            if (readableDatabase != null) {
                readableDatabase.close();
            }
        }
        return arrayList;
    }

    void b(String str, String str2) {
        synchronized (a) {
            e eVarA = a(str, str2);
            if (eVarA != null) {
                c(eVarA);
                if (eVarA.f200a != null) {
                    Iterator<g> it = eVarA.f200a.iterator();
                    while (it.hasNext()) {
                        a(it.next());
                    }
                }
                if (eVarA.f201b != null) {
                    Iterator<g> it2 = eVarA.f201b.iterator();
                    while (it2.hasNext()) {
                        b(it2.next());
                    }
                }
            }
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        try {
            sQLiteDatabase.execSQL("CREATE TABLE host (id INTEGER PRIMARY KEY,host TEXT,sp TEXT,time TEXT,extra TEXT,cache_key TEXT);");
            sQLiteDatabase.execSQL("CREATE TABLE ip (id INTEGER PRIMARY KEY,host_id INTEGER,ip TEXT,ttl TEXT);");
            sQLiteDatabase.execSQL("CREATE TABLE ipv6 (id INTEGER PRIMARY KEY,host_id INTEGER,ip TEXT,ttl TEXT);");
        } catch (Exception unused) {
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        if (i != i2) {
            try {
                sQLiteDatabase.beginTransaction();
                sQLiteDatabase.execSQL("DROP TABLE IF EXISTS host;");
                sQLiteDatabase.execSQL("DROP TABLE IF EXISTS ip;");
                sQLiteDatabase.execSQL("DROP TABLE IF EXISTS ipv6;");
                sQLiteDatabase.setTransactionSuccessful();
                sQLiteDatabase.endTransaction();
                onCreate(sQLiteDatabase);
            } catch (Exception unused) {
            }
        }
    }
}
