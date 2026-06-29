package com.alibaba.sdk.android.emas;

import java.util.List;

/* JADX INFO: compiled from: EmasLog.java */
/* JADX INFO: loaded from: classes.dex */
public class f {
    private final List<g> b;
    private final d c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private final String f189c;

    public f(List<g> list) {
        this(list, d.MEM_CACHE, null);
    }

    public f(List<g> list, d dVar, String str) {
        this.b = list;
        this.c = dVar;
        this.f189c = str;
    }

    public d a() {
        return this.c;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public List<g> m91a() {
        return this.b;
    }

    public String getLocation() {
        if (this.c == d.DISK_CACHE) {
            return this.f189c;
        }
        return null;
    }
}
