package com.xiaomi.push;

import android.content.Context;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public abstract class cy {
    private int a;

    public cy(int i) {
        this.a = i;
    }

    public int a() {
        return this.a;
    }

    public abstract String a(Context context, String str, List<bi> list);

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m409a(Context context, String str, List<bi> list) {
        return true;
    }
}
