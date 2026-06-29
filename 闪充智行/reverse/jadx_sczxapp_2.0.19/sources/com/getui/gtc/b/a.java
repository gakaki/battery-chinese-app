package com.getui.gtc.b;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static C0059a a;

    /* JADX INFO: renamed from: com.getui.gtc.b.a$a, reason: collision with other inner class name */
    static class C0059a extends SQLiteOpenHelper {
        C0059a(Context context) {
            super(context, "gtc.db", (SQLiteDatabase.CursorFactory) null, 5);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public final void onCreate(SQLiteDatabase sQLiteDatabase) {
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public final void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        }
    }

    /* JADX WARN: Not initialized variable reg: 3, insn: 0x008b: MOVE (r1 I:??[OBJECT, ARRAY]) = (r3 I:??[OBJECT, ARRAY]), block:B:42:0x008a */
    /* JADX WARN: Removed duplicated region for block: B:39:0x0085 A[PHI: r2
      0x0085: PHI (r2v4 android.database.sqlite.SQLiteDatabase) = (r2v3 android.database.sqlite.SQLiteDatabase), (r2v5 android.database.sqlite.SQLiteDatabase) binds: [B:38:0x0083, B:25:0x0069] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String a(android.content.Context r10) throws java.lang.Throwable {
        /*
            java.lang.String r0 = "gtc.db"
            java.io.File r0 = r10.getDatabasePath(r0)
            boolean r0 = r0.exists()
            r1 = 0
            if (r0 != 0) goto Le
            return r1
        Le:
            com.getui.gtc.b.a$a r0 = com.getui.gtc.b.a.a
            if (r0 != 0) goto L19
            com.getui.gtc.b.a$a r0 = new com.getui.gtc.b.a$a
            r0.<init>(r10)
            com.getui.gtc.b.a.a = r0
        L19:
            com.getui.gtc.b.a$a r0 = com.getui.gtc.b.a.a     // Catch: java.lang.Throwable -> L73 java.lang.Exception -> L77
            android.database.sqlite.SQLiteDatabase r2 = r0.getReadableDatabase()     // Catch: java.lang.Throwable -> L73 java.lang.Exception -> L77
            java.lang.String r3 = "i"
            java.lang.String r0 = "b"
            java.lang.String[] r4 = new java.lang.String[]{r0}     // Catch: java.lang.Throwable -> L6c java.lang.Exception -> L6f
            java.lang.String r5 = "a=?"
            java.lang.String r0 = "100"
            java.lang.String[] r6 = new java.lang.String[]{r0}     // Catch: java.lang.Throwable -> L6c java.lang.Exception -> L6f
            r8 = 0
            r9 = 0
            r7 = 0
            android.database.Cursor r3 = r2.query(r3, r4, r5, r6, r7, r8, r9)     // Catch: java.lang.Throwable -> L6c java.lang.Exception -> L6f
            if (r3 == 0) goto L64
            boolean r0 = r3.moveToNext()     // Catch: java.lang.Exception -> L61 java.lang.Throwable -> L89
            if (r0 == 0) goto L64
            r0 = 0
            byte[] r0 = r3.getBlob(r0)     // Catch: java.lang.Exception -> L61 java.lang.Throwable -> L89
            if (r0 == 0) goto L64
            java.lang.String r4 = new java.lang.String     // Catch: java.lang.Exception -> L61 java.lang.Throwable -> L89
            java.lang.String r10 = r10.getPackageName()     // Catch: java.lang.Exception -> L61 java.lang.Throwable -> L89
            java.lang.String r10 = com.getui.gtc.i.a.a.a(r10)     // Catch: java.lang.Exception -> L61 java.lang.Throwable -> L89
            byte[] r10 = com.getui.gtc.i.a.b.a(r0, r10)     // Catch: java.lang.Exception -> L61 java.lang.Throwable -> L89
            r4.<init>(r10)     // Catch: java.lang.Exception -> L61 java.lang.Throwable -> L89
            if (r3 == 0) goto L5b
            r3.close()
        L5b:
            if (r2 == 0) goto L60
            r2.close()
        L60:
            return r4
        L61:
            r0 = move-exception
            r10 = r0
            goto L7b
        L64:
            if (r3 == 0) goto L69
            r3.close()
        L69:
            if (r2 == 0) goto L88
            goto L85
        L6c:
            r0 = move-exception
            r10 = r0
            goto L8c
        L6f:
            r0 = move-exception
            r10 = r0
            r3 = r1
            goto L7b
        L73:
            r0 = move-exception
            r10 = r0
            r2 = r1
            goto L8c
        L77:
            r0 = move-exception
            r10 = r0
            r2 = r1
            r3 = r2
        L7b:
            com.getui.gtc.i.c.a.b(r10)     // Catch: java.lang.Throwable -> L89
            if (r3 == 0) goto L83
            r3.close()
        L83:
            if (r2 == 0) goto L88
        L85:
            r2.close()
        L88:
            return r1
        L89:
            r0 = move-exception
            r10 = r0
            r1 = r3
        L8c:
            if (r1 == 0) goto L91
            r1.close()
        L91:
            if (r2 == 0) goto L96
            r2.close()
        L96:
            throw r10
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.b.a.a(android.content.Context):java.lang.String");
    }
}
