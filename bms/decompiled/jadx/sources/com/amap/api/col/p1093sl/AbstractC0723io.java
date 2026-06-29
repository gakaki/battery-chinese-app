package com.amap.api.col.p1093sl;

import android.net.Uri;
import android.text.TextUtils;

/* JADX INFO: renamed from: com.amap.api.col.3sl.io */
/* JADX INFO: compiled from: IPV6Request.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0723io extends AbstractC0792lc {
    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public boolean isSupportIPV6() {
        return true;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public String getIPV6URL() {
        if (TextUtils.isEmpty(getURL())) {
            return getURL();
        }
        String url = getURL();
        Uri uri = Uri.parse(url);
        if (uri.getAuthority().startsWith("dualstack-")) {
            return url;
        }
        if (uri.getAuthority().startsWith("restsdk.amap.com")) {
            return uri.buildUpon().authority("dualstack-arestapi.amap.com").build().toString();
        }
        return uri.buildUpon().authority("dualstack-" + uri.getAuthority()).build().toString();
    }
}
