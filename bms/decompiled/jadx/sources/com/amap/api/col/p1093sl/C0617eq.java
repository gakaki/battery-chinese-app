package com.amap.api.col.p1093sl;

import com.amap.api.maps.interfaces.IGlOverlayLayer;
import com.amap.api.maps.model.BaseOverlay;
import java.lang.ref.WeakReference;

/* JADX INFO: renamed from: com.amap.api.col.3sl.eq */
/* JADX INFO: compiled from: ContourLineOverlay.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0617eq extends BaseOverlay {

    /* JADX INFO: renamed from: a */
    private C0616ep f905a;

    /* JADX INFO: renamed from: b */
    private WeakReference<IGlOverlayLayer> f906b;

    public C0617eq(IGlOverlayLayer iGlOverlayLayer, C0616ep c0616ep, String str) {
        super(str);
        this.f906b = new WeakReference<>(iGlOverlayLayer);
        this.f905a = c0616ep;
    }
}
