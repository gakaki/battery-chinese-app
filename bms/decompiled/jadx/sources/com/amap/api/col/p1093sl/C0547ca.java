package com.amap.api.col.p1093sl;

import io.dcloud.common.DHInterface.IWebview;
import java.util.Hashtable;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ca */
/* JADX INFO: compiled from: OfflineDownloadRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0547ca extends AbstractC0576dc {

    /* JADX INFO: renamed from: a */
    private String f491a;

    @Override // com.amap.api.col.p1093sl.AbstractC0576dc, com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return this.f491a;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final boolean isSupportIPV6() {
        return false;
    }

    public C0547ca(String str) {
        this.f491a = str;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getRequestHead() {
        Hashtable hashtable = new Hashtable(32);
        hashtable.put(IWebview.USER_AGENT, "MAC=channel:amapapi");
        return hashtable;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getIPV6URL() {
        return getURL();
    }
}
