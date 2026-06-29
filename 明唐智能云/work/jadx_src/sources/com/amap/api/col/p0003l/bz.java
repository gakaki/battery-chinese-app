package com.amap.api.col.p0003l;

import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import java.util.Hashtable;
import java.util.Map;

/* JADX INFO: compiled from: OfflineDownloadRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class bz extends db {
    private String a;

    @Override // com.amap.api.col.p0003l.db, com.amap.api.col.p0003l.id
    public final Map<String, String> getParams() {
        return null;
    }

    @Override // com.amap.api.col.p0003l.id
    public final boolean isSupportIPV6() {
        return false;
    }

    public bz(String str) {
        this.a = str;
    }

    @Override // com.amap.api.col.p0003l.id
    public final Map<String, String> getRequestHead() {
        Hashtable hashtable = new Hashtable(32);
        hashtable.put(HttpHeaders.USER_AGENT, "MAC=channel:amapapi");
        return hashtable;
    }

    @Override // com.amap.api.col.p0003l.id
    public final String getURL() {
        return this.a;
    }

    @Override // com.amap.api.col.p0003l.id
    public final String getIPV6URL() {
        return getURL();
    }
}
