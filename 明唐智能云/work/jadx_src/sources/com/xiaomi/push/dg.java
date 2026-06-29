package com.xiaomi.push;

import com.xiaomi.push.df;
import com.xiaomi.push.df.c;
import java.io.File;
import java.util.Date;

/* JADX INFO: loaded from: classes2.dex */
class dg extends df.b {
    final /* synthetic */ int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ df f674a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    File f675a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f676a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ Date f677a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ boolean f678a;
    final /* synthetic */ String b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    final /* synthetic */ Date f679b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    dg(df dfVar, int i, Date date, Date date2, String str, String str2, boolean z) {
        super();
        this.f674a = dfVar;
        this.a = i;
        this.f677a = date;
        this.f679b = date2;
        this.f676a = str;
        this.b = str2;
        this.f678a = z;
    }

    @Override // com.xiaomi.push.df.b, com.xiaomi.push.ao.b
    public void b() {
        if (ad.d()) {
            try {
                File file = new File(this.f674a.f667a.getExternalFilesDir(null) + "/.logcache");
                file.mkdirs();
                if (file.isDirectory()) {
                    de deVar = new de();
                    deVar.a(this.a);
                    this.f675a = deVar.a(this.f674a.f667a, this.f677a, this.f679b, file);
                }
            } catch (NullPointerException unused) {
            }
        }
    }

    @Override // com.xiaomi.push.ao.b
    /* JADX INFO: renamed from: c */
    public void mo414c() {
        File file = this.f675a;
        if (file != null && file.exists()) {
            this.f674a.f668a.add(this.f674a.new c(this.f676a, this.b, this.f675a, this.f678a));
        }
        this.f674a.a(0L);
    }
}
