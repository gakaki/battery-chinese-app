package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.AbstractC0792lc;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.maps.MapsInitializer;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dc */
/* JADX INFO: compiled from: AbstractAMapRequest.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0576dc extends AbstractC0792lc {
    protected boolean isPostFlag = true;

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getParams() {
        return null;
    }

    protected C0793ld makeHttpRequestNeedHeader() throws C0715ig {
        if (C0495ac.f174a != null && C0725iq.m2596a(C0495ac.f174a, C0598dy.m1529a()).f1681a != C0725iq.c.SuccessCode) {
            return null;
        }
        setHttpProtocol(MapsInitializer.getProtocol() == 1 ? AbstractC0792lc.c.HTTP : AbstractC0792lc.c.HTTPS);
        C0791lb.m3166c();
        if (this.isPostFlag) {
            return C0791lb.m3057a(this);
        }
        return C0791lb.m3168e(this);
    }

    protected byte[] makeHttpRequest() throws C0715ig {
        C0793ld c0793ldMakeHttpRequestNeedHeader = makeHttpRequestNeedHeader();
        if (c0793ldMakeHttpRequestNeedHeader != null) {
            return c0793ldMakeHttpRequestNeedHeader.f2185a;
        }
        return null;
    }

    public byte[] makeHttpRequestWithInterrupted() throws C0715ig {
        setDegradeAbility(AbstractC0792lc.a.INTERRUPT_IO);
        return makeHttpRequest();
    }
}
