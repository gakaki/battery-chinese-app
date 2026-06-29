package com.xiaomi.push;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class bh {
    public int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f599a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public Map<String, String> f600a = new HashMap();

    public String a() {
        return this.f599a;
    }

    public String toString() {
        return String.format("resCode = %1$d, headers = %2$s, response = %3$s", Integer.valueOf(this.a), this.f600a.toString(), this.f599a);
    }
}
