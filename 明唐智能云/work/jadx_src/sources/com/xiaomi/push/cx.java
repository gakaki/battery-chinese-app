package com.xiaomi.push;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
class cx extends cr {
    cr a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ cv f658a;
    final /* synthetic */ cr b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    cx(cv cvVar, String str, cr crVar) {
        super(str);
        this.f658a = cvVar;
        this.b = crVar;
        this.a = this.b;
        this.f644b = this.f644b;
        cr crVar2 = this.b;
        if (crVar2 != null) {
            this.f = crVar2.f;
        }
    }

    @Override // com.xiaomi.push.cr
    public synchronized ArrayList<String> a(boolean z) {
        ArrayList<String> arrayList;
        arrayList = new ArrayList<>();
        if (this.a != null) {
            arrayList.addAll(this.a.a(true));
        }
        synchronized (cv.b) {
            cr crVar = cv.b.get(this.f644b);
            if (crVar != null) {
                for (String str : crVar.a(true)) {
                    if (arrayList.indexOf(str) == -1) {
                        arrayList.add(str);
                    }
                }
                arrayList.remove(this.f644b);
                arrayList.add(this.f644b);
            }
        }
        return arrayList;
    }

    @Override // com.xiaomi.push.cr
    public synchronized void a(String str, cq cqVar) {
        if (this.a != null) {
            this.a.a(str, cqVar);
        }
    }

    @Override // com.xiaomi.push.cr
    public boolean b() {
        return false;
    }
}
