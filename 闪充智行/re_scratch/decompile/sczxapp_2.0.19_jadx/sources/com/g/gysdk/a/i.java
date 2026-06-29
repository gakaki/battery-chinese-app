package com.g.gysdk.a;

import android.content.ContentValues;
import android.util.SparseArray;
import com.getui.gtc.base.db.AbstractTable;

/* JADX INFO: loaded from: classes.dex */
public class i extends AbstractTable {
    private final SparseArray<String> a = new SparseArray<>();

    /* JADX WARN: Removed duplicated region for block: B:16:0x0041 A[DONT_GENERATE, PHI: r0
      0x0041: PHI (r0v2 android.database.Cursor) = (r0v1 android.database.Cursor), (r0v4 android.database.Cursor) binds: [B:15:0x003f, B:11:0x0036] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.String a(int r5) {
        /*
            r4 = this;
            r0 = 0
            android.util.SparseArray<java.lang.String> r1 = r4.a     // Catch: java.lang.Throwable -> L39
            java.lang.Object r1 = r1.get(r5)     // Catch: java.lang.Throwable -> L39
            java.lang.String r1 = (java.lang.String) r1     // Catch: java.lang.Throwable -> L39
            if (r1 == 0) goto Lc
            return r1
        Lc:
            java.lang.String r1 = "b"
            java.lang.String[] r1 = new java.lang.String[]{r1}     // Catch: java.lang.Throwable -> L39
            java.lang.String r2 = "a=?"
            java.lang.String r3 = java.lang.String.valueOf(r5)     // Catch: java.lang.Throwable -> L39
            java.lang.String[] r3 = new java.lang.String[]{r3}     // Catch: java.lang.Throwable -> L39
            android.database.Cursor r0 = r4.query(r1, r2, r3)     // Catch: java.lang.Throwable -> L39
            if (r0 == 0) goto L36
            boolean r1 = r0.moveToNext()     // Catch: java.lang.Throwable -> L39
            if (r1 == 0) goto L36
            android.util.SparseArray<java.lang.String> r1 = r4.a     // Catch: java.lang.Throwable -> L39
            r2 = 0
            byte[] r2 = r0.getBlob(r2)     // Catch: java.lang.Throwable -> L39
            java.lang.String r2 = com.g.gysdk.a.g.a(r2)     // Catch: java.lang.Throwable -> L39
            r1.put(r5, r2)     // Catch: java.lang.Throwable -> L39
        L36:
            if (r0 == 0) goto L44
            goto L41
        L39:
            r1 = move-exception
            java.lang.String r2 = "db get failed"
            com.g.gysdk.a.ap.c(r2, r1)     // Catch: java.lang.Throwable -> L4f
            if (r0 == 0) goto L44
        L41:
            r0.close()
        L44:
            android.util.SparseArray<java.lang.String> r0 = r4.a
            java.lang.String r1 = ""
            java.lang.Object r5 = r0.get(r5, r1)
            java.lang.String r5 = (java.lang.String) r5
            return r5
        L4f:
            r5 = move-exception
            if (r0 == 0) goto L55
            r0.close()
        L55:
            throw r5
        */
        throw new UnsupportedOperationException("Method not decompiled: com.g.gysdk.a.i.a(int):java.lang.String");
    }

    public boolean a(int i, String str) {
        try {
            ContentValues contentValues = new ContentValues();
            contentValues.put("a", Integer.valueOf(i));
            contentValues.put("b", g.a(str));
            boolean z = replace(null, contentValues) != -1;
            if (z) {
                this.a.put(i, str);
            }
            return z;
        } catch (Throwable th) {
            ap.e("db set failed", th);
            return false;
        }
    }

    @Override // com.getui.gtc.base.db.AbstractTable
    public String createSql() {
        return "CREATE TABLE IF NOT EXISTS r (a INTEGER PRIMARY KEY, b BLOB)";
    }

    @Override // com.getui.gtc.base.db.AbstractTable
    public String getTableName() {
        return "r";
    }
}
