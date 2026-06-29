package com.g.gysdk;

import com.g.gysdk.a.ap;
import com.getui.gtc.dim.DimCallback;
import com.getui.gtc.dim.DimSource;

/* JADX INFO: loaded from: classes.dex */
public class SdkSource extends DimSource {
    public static final SdkSource INSTANCE = new SdkSource();

    private SdkSource() {
    }

    @Override // com.getui.gtc.dim.DimSource
    public <P, V> V get(P p, DimCallback<P, V> dimCallback) {
        ap.a("dim sys call from gy");
        if (dimCallback != null) {
            return dimCallback.get(p);
        }
        return null;
    }
}
