package com.amap.api.col.p1093sl;

import android.text.TextUtils;
import androidx.core.app.NotificationManagerCompat;

/* JADX INFO: renamed from: com.amap.api.col.3sl.cw */
/* JADX INFO: compiled from: EngineStyleKeyItem.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0569cw {

    /* JADX INFO: renamed from: a */
    int f557a;

    /* JADX INFO: renamed from: b */
    int[] f558b;

    /* JADX INFO: renamed from: c */
    int f559c;

    /* JADX INFO: renamed from: d */
    int f560d;

    /* JADX INFO: renamed from: e */
    String f561e;

    /* JADX INFO: renamed from: f */
    String f562f;

    /* JADX INFO: renamed from: g */
    String f563g;

    public C0569cw(int i, int[] iArr, String str, String str2, String str3) {
        this.f557a = i;
        this.f558b = iArr;
        this.f561e = str;
        this.f562f = str2;
        this.f563g = str3;
        str = TextUtils.isEmpty(str) ? str2 : str;
        this.f559c = NotificationManagerCompat.IMPORTANCE_UNSPECIFIED;
        if ("regions".equals(str)) {
            this.f559c = 1001;
        } else if ("water".equals(str)) {
            this.f559c = 1002;
        } else if ("buildings".equals(str)) {
            this.f559c = 1003;
        } else if ("roads".equals(str)) {
            this.f559c = 1004;
        } else if ("labels".equals(str)) {
            this.f559c = 1005;
        } else if ("borders".equals(str)) {
            this.f559c = 1006;
        }
        this.f560d = (i * 1000) + iArr.hashCode();
    }
}
