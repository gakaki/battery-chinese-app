package com.amap.api.col.p0003l;

import android.net.Uri;
import android.text.TextUtils;

/* JADX INFO: compiled from: IPV6Request.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class fp extends id {
    @Override // com.amap.api.col.p0003l.id
    public boolean isSupportIPV6() {
        return true;
    }

    @Override // com.amap.api.col.p0003l.id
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
