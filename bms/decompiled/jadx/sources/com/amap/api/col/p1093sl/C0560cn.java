package com.amap.api.col.p1093sl;

import android.os.RemoteException;
import com.amap.api.maps.MapsInitializer;
import com.amap.api.maps.model.TileOverlay;
import com.amap.api.maps.model.TileOverlayOptions;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;

/* JADX INFO: renamed from: com.amap.api.col.3sl.cn */
/* JADX INFO: compiled from: NativeBaseTileOverlay.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0560cn {

    /* JADX INFO: renamed from: a */
    private final IAMapDelegate f515a;

    /* JADX INFO: renamed from: b */
    private TileOverlay f516b;

    /* JADX INFO: renamed from: c */
    private TileOverlay f517c;

    /* JADX INFO: renamed from: d */
    private boolean f518d = false;

    /* JADX INFO: renamed from: e */
    private boolean f519e = false;

    public C0560cn(IAMapDelegate iAMapDelegate) {
        this.f515a = iAMapDelegate;
    }

    /* JADX INFO: renamed from: b */
    private void m1256b() {
        if (this.f516b == null) {
            TileOverlayOptions tileOverlayOptionsTileProvider = new TileOverlayOptions().tileProvider(new C0579df(this.f515a.getMapConfig()));
            tileOverlayOptionsTileProvider.memCacheSize(10485760);
            tileOverlayOptionsTileProvider.diskCacheSize(20480);
            tileOverlayOptionsTileProvider.visible(this.f518d);
            try {
                this.f516b = this.f515a.addTileOverlay(tileOverlayOptionsTileProvider);
                this.f517c = this.f515a.addTileOverlay(tileOverlayOptionsTileProvider);
            } catch (RemoteException e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1261a() {
        m1257c();
        m1258d();
    }

    /* JADX INFO: renamed from: c */
    private void m1257c() {
        boolean zM1259e = m1259e();
        if (zM1259e) {
            m1256b();
        }
        if (this.f518d != zM1259e) {
            this.f518d = zM1259e;
            TileOverlay tileOverlay = this.f516b;
            if (tileOverlay != null) {
                tileOverlay.setVisible(zM1259e);
            }
        }
    }

    /* JADX INFO: renamed from: d */
    private void m1258d() {
        boolean zM1260f = m1260f();
        if (zM1260f) {
            m1256b();
        }
        if (this.f519e != zM1260f) {
            this.f519e = zM1260f;
            TileOverlay tileOverlay = this.f517c;
            if (tileOverlay != null) {
                tileOverlay.setVisible(zM1260f);
            }
        }
    }

    /* JADX INFO: renamed from: e */
    private boolean m1259e() {
        IAMapDelegate iAMapDelegate = this.f515a;
        if (iAMapDelegate == null) {
            return false;
        }
        return iAMapDelegate.getMapConfig().getMapLanguage().equals("en");
    }

    /* JADX INFO: renamed from: f */
    private static boolean m1260f() {
        return MapsInitializer.isLoadWorldGridMap();
    }
}
