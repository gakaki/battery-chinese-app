package com.autonavi.aps.amapapi.restruct;

import android.net.wifi.WifiInfo;
import android.text.TextUtils;
import com.autonavi.aps.amapapi.utils.C1087j;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.j */
/* JADX INFO: compiled from: WifiInfoWrapper.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1066j {

    /* JADX INFO: renamed from: a */
    private WifiInfo f4180a;

    /* JADX INFO: renamed from: b */
    private String f4181b;

    /* JADX INFO: renamed from: c */
    private String f4182c;

    /* JADX INFO: renamed from: d */
    private int f4183d = -1;

    public C1066j(WifiInfo wifiInfo) {
        this.f4180a = wifiInfo;
    }

    /* JADX INFO: renamed from: a */
    public final String m4421a() {
        if (this.f4182c == null) {
            this.f4182c = C1064h.m4417a(this.f4180a);
        }
        return this.f4182c;
    }

    /* JADX INFO: renamed from: b */
    public final String m4422b() {
        if (this.f4181b == null) {
            this.f4181b = C1064h.m4418b(this.f4180a);
        }
        return this.f4181b;
    }

    /* JADX INFO: renamed from: c */
    public final int m4423c() {
        if (this.f4183d == -1) {
            this.f4183d = C1064h.m4419c(this.f4180a);
        }
        return this.f4183d;
    }

    /* JADX INFO: renamed from: d */
    public final boolean m4424d() {
        return (this.f4180a == null || TextUtils.isEmpty(m4422b()) || !C1087j.m4718a(m4421a())) ? false : true;
    }
}
