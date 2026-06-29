package com.amap.api.col.p1093sl;

import com.amap.api.maps.MapsInitializer;
import com.amap.api.maps.model.Tile;
import com.amap.api.maps.model.TileProvider;
import com.autonavi.base.amap.mapcore.MapConfig;
import java.io.IOException;
import java.util.Locale;
import java.util.Random;

/* JADX INFO: renamed from: com.amap.api.col.3sl.df */
/* JADX INFO: compiled from: BaseTileProvider.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0579df implements TileProvider {

    /* JADX INFO: renamed from: c */
    private MapConfig f649c;

    /* JADX INFO: renamed from: a */
    private final int f647a = 256;

    /* JADX INFO: renamed from: b */
    private final int f648b = 256;

    /* JADX INFO: renamed from: d */
    private final boolean f650d = false;

    @Override // com.amap.api.maps.model.TileProvider
    public final int getTileHeight() {
        return this.f648b;
    }

    @Override // com.amap.api.maps.model.TileProvider
    public final int getTileWidth() {
        return this.f647a;
    }

    public C0579df(MapConfig mapConfig) {
        this.f649c = mapConfig;
    }

    @Override // com.amap.api.maps.model.TileProvider
    public final Tile getTile(int i, int i2, int i3) {
        try {
            if (!this.f650d) {
                if (this.f649c.getMapLanguage().equals("zh_cn")) {
                    if (!MapsInitializer.isLoadWorldGridMap()) {
                        return NO_TILE;
                    }
                    if (i3 < 6 || C0591dr.m1474a(i, i2, i3)) {
                        return NO_TILE;
                    }
                } else if (!MapsInitializer.isLoadWorldGridMap() && i3 >= 6 && !C0591dr.m1474a(i, i2, i3)) {
                    return NO_TILE;
                }
            }
            MapConfig mapConfig = this.f649c;
            byte[] bArrM1419a = m1419a(i, i2, i3, mapConfig != null ? mapConfig.getMapLanguage() : "zh_cn");
            if (bArrM1419a == null) {
                return NO_TILE;
            }
            return Tile.obtain(this.f647a, this.f648b, bArrM1419a);
        } catch (IOException unused) {
            return NO_TILE;
        }
    }

    /* JADX INFO: renamed from: a */
    private byte[] m1419a(int i, int i2, int i3, String str) throws IOException {
        try {
            return new a(i, i2, i3, str).makeHttpRequestWithInterrupted();
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.df$a */
    /* JADX INFO: compiled from: BaseTileProvider.java */
    private class a extends AbstractC0580dg {

        /* JADX INFO: renamed from: a */
        Random f651a = new Random();

        /* JADX INFO: renamed from: c */
        private int f653c;

        /* JADX INFO: renamed from: d */
        private int f654d;

        /* JADX INFO: renamed from: e */
        private int f655e;

        /* JADX INFO: renamed from: f */
        private String f656f;

        /* JADX INFO: renamed from: g */
        private String f657g;

        public a(int i, int i2, int i3, String str) {
            this.f657g = "";
            this.f653c = i;
            this.f654d = i2;
            this.f655e = i3;
            this.f656f = str;
            this.f657g = m1420c();
        }

        /* JADX INFO: renamed from: c */
        private String m1420c() {
            if (C0591dr.m1474a(this.f653c, this.f654d, this.f655e) || this.f655e < 6) {
                return String.format(Locale.US, "http://wprd0%d.is.autonavi.com/appmaptile?", Integer.valueOf((this.f651a.nextInt(100000) % 4) + 1));
            }
            if (MapsInitializer.isLoadWorldGridMap()) {
                return "http://restsdk.amap.com/v4/gridmap?";
            }
            return null;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getURL() {
            StringBuffer stringBuffer = new StringBuffer("key=");
            stringBuffer.append(C0716ih.m2415f(C0495ac.f174a));
            stringBuffer.append("&channel=amapapi");
            if (C0591dr.m1474a(this.f653c, this.f654d, this.f655e) || this.f655e < 6) {
                stringBuffer.append("&z=").append(this.f655e).append("&x=").append(this.f653c).append("&y=").append(this.f654d).append("&lang=en&size=1&scale=1&style=7");
            } else if (MapsInitializer.isLoadWorldGridMap()) {
                stringBuffer.append("&x=").append(this.f653c);
                stringBuffer.append("&y=").append(this.f654d);
                stringBuffer.append("&z=").append(this.f655e);
                stringBuffer.append("&ds=0&dpitype=webrd&lang=");
                stringBuffer.append(this.f656f);
                stringBuffer.append("&scale=2");
            }
            return this.f657g + appendTsScode(stringBuffer.toString());
        }
    }
}
