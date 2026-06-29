package com.amap.api.col.p0003l;

import com.amap.api.col.p0003l.fr;
import com.amap.api.col.p0003l.id;
import com.amap.api.maps.MapsInitializer;
import java.util.Map;

/* JADX INFO: compiled from: AbstractAMapRequest.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class db extends id {
    protected boolean isPostFlag = true;

    @Override // com.amap.api.col.p0003l.id
    public Map<String, String> getParams() {
        return null;
    }

    protected ie makeHttpRequestNeedHeader() throws fi {
        if (ab.a != null && fr.a(ab.a, dx.a()).a != fr.c.SuccessCode) {
            return null;
        }
        setHttpProtocol(MapsInitializer.getProtocol() == 1 ? id.c.HTTP : id.c.HTTPS);
        ic.c();
        if (this.isPostFlag) {
            return ic.a(this);
        }
        return ic.e(this);
    }

    protected byte[] makeHttpRequest() throws fi {
        ie ieVarMakeHttpRequestNeedHeader = makeHttpRequestNeedHeader();
        if (ieVarMakeHttpRequestNeedHeader != null) {
            return ieVarMakeHttpRequestNeedHeader.a;
        }
        return null;
    }

    public byte[] makeHttpRequestWithInterrupted() throws fi {
        setDegradeAbility(id.a.INTERRUPT_IO);
        return makeHttpRequest();
    }
}
