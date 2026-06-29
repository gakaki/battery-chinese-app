package com.xiaomi.mipush.sdk;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes2.dex */
class x {
    int a = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    String f549a = "";

    public boolean equals(Object obj) {
        if (obj == null || !(obj instanceof x)) {
            return false;
        }
        x xVar = (x) obj;
        return !TextUtils.isEmpty(xVar.f549a) && xVar.f549a.equals(this.f549a);
    }
}
