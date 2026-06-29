package com.xiaomi.push;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import com.xiaomi.push.cj;

/* JADX INFO: loaded from: classes2.dex */
class cl implements Runnable {
    final /* synthetic */ Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ cj.a f637a;

    cl(cj.a aVar, Context context) {
        this.f637a = aVar;
        this.a = context;
    }

    @Override // java.lang.Runnable
    public void run() {
        SQLiteDatabase sQLiteDatabaseA = null;
        try {
            try {
                sQLiteDatabaseA = this.f637a.a();
                if (sQLiteDatabaseA != null && sQLiteDatabaseA.isOpen()) {
                    sQLiteDatabaseA.beginTransaction();
                    this.f637a.a(this.a, sQLiteDatabaseA);
                    sQLiteDatabaseA.setTransactionSuccessful();
                }
                if (sQLiteDatabaseA != null) {
                    try {
                        sQLiteDatabaseA.endTransaction();
                    } catch (Exception e) {
                        e = e;
                        com.xiaomi.channel.commonutils.logger.b.a(e);
                    }
                }
                if (this.f637a.f628a != null) {
                    this.f637a.f628a.close();
                }
            } catch (Throwable th) {
                if (sQLiteDatabaseA != null) {
                    try {
                        sQLiteDatabaseA.endTransaction();
                    } catch (Exception e2) {
                        com.xiaomi.channel.commonutils.logger.b.a(e2);
                        this.f637a.a(this.a);
                        throw th;
                    }
                }
                if (this.f637a.f628a != null) {
                    this.f637a.f628a.close();
                }
                this.f637a.a(this.a);
                throw th;
            }
        } catch (Exception e3) {
            com.xiaomi.channel.commonutils.logger.b.a(e3);
            if (sQLiteDatabaseA != null) {
                try {
                    sQLiteDatabaseA.endTransaction();
                } catch (Exception e4) {
                    e = e4;
                    com.xiaomi.channel.commonutils.logger.b.a(e);
                }
            }
            if (this.f637a.f628a != null) {
                this.f637a.f628a.close();
            }
        }
        this.f637a.a(this.a);
    }
}
