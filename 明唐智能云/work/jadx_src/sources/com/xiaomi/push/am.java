package com.xiaomi.push;

import com.xiaomi.push.al;

/* JADX INFO: loaded from: classes2.dex */
class am extends al.b {
    final /* synthetic */ al a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f560a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ boolean f561a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    am(al alVar, al.a aVar, boolean z, String str) {
        super(aVar);
        this.a = alVar;
        this.f561a = z;
        this.f560a = str;
    }

    @Override // com.xiaomi.push.al.b
    void a() {
        super.a();
    }

    @Override // com.xiaomi.push.al.b
    void b() {
        if (this.f561a) {
            return;
        }
        this.a.f556a.edit().putLong(this.f560a, System.currentTimeMillis()).commit();
    }
}
