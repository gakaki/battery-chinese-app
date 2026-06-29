package com.autonavi.aps.amapapi.trans;

import android.text.TextUtils;
import com.amap.api.col.p1093sl.AbstractC0723io;
import java.util.Map;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.trans.b */
/* JADX INFO: compiled from: HttpRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1073b extends AbstractC0723io {

    /* JADX INFO: renamed from: a */
    Map<String, String> f4253a = null;

    /* JADX INFO: renamed from: b */
    Map<String, String> f4254b = null;

    /* JADX INFO: renamed from: c */
    String f4255c = "";

    /* JADX INFO: renamed from: d */
    byte[] f4256d = null;

    /* JADX INFO: renamed from: e */
    private String f4257e = null;

    /* JADX INFO: renamed from: a */
    public final void m4526a(String str) {
        this.f4255c = str;
    }

    /* JADX INFO: renamed from: a */
    public final void m4527a(Map<String, String> map) {
        this.f4253a = map;
    }

    /* JADX INFO: renamed from: a */
    public final void m4528a(byte[] bArr) {
        this.f4256d = bArr;
    }

    /* JADX INFO: renamed from: b */
    public final void m4529b(String str) {
        this.f4257e = str;
    }

    /* JADX INFO: renamed from: b */
    public final void m4530b(Map<String, String> map) {
        this.f4254b = map;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final byte[] getEntityBytes() {
        return this.f4256d;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        return this.f4254b;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getRequestHead() {
        return this.f4253a;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return this.f4255c;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0723io, com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getIPV6URL() {
        return !TextUtils.isEmpty(this.f4257e) ? this.f4257e : super.getIPV6URL();
    }
}
