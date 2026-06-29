package com.amap.api.col.p1093sl;

import com.amap.api.maps.MapsInitializer;
import com.amap.api.maps.model.Tile;
import com.amap.api.maps.model.TileOverlaySource;
import com.amap.api.maps.model.TileProvider;
import com.autonavi.base.p001ae.gmap.bean.TileSourceProvider;
import com.autonavi.base.p001ae.gmap.bean.TileSourceReq;
import com.taobao.weex.p023el.parse.Operators;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ag */
/* JADX INFO: compiled from: TerrainTileSourceProvider.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0499ag implements TileSourceProvider {

    /* JADX INFO: renamed from: a */
    private int f196a = 256;

    /* JADX INFO: renamed from: b */
    private final TileOverlaySource f197b;

    /* JADX INFO: renamed from: c */
    private final TileOverlaySource f198c;

    @Override // com.autonavi.base.p001ae.gmap.bean.TileSourceProvider
    public final void cancel(TileSourceReq tileSourceReq) {
    }

    @Override // com.amap.api.maps.model.TileProvider
    public final Tile getTile(int i, int i2, int i3) {
        return null;
    }

    @Override // com.amap.api.maps.model.TileProvider
    public final int getTileHeight() {
        return this.f196a;
    }

    @Override // com.amap.api.maps.model.TileProvider
    public final int getTileWidth() {
        return this.f196a;
    }

    public C0499ag(TileOverlaySource tileOverlaySource, TileOverlaySource tileOverlaySource2) {
        this.f197b = tileOverlaySource;
        this.f198c = tileOverlaySource2;
    }

    @Override // com.autonavi.base.p001ae.gmap.bean.TileSourceProvider
    public final Tile getTile(TileSourceReq tileSourceReq) {
        String url;
        if (tileSourceReq == null) {
            return TileProvider.NO_TILE;
        }
        Tile tileM830a = TileProvider.NO_TILE;
        try {
            if (tileSourceReq.sourceType == this.f198c.getId()) {
                url = this.f198c.getUrl();
            } else {
                url = this.f197b.getUrl();
            }
            if (url == null) {
                return TileProvider.NO_TILE;
            }
            if (MapsInitializer.TERRAIN_LOCAL_DEM_SOURCE_PATH != null) {
                tileM830a = m830a(tileSourceReq);
            }
            if (tileM830a != TileProvider.NO_TILE) {
                return tileM830a;
            }
            int i = this.f196a;
            return new Tile(i, i, m831a(tileSourceReq.f4414x, tileSourceReq.f4415y, tileSourceReq.zoom, url), true);
        } catch (Exception e) {
            Tile tile = TileProvider.NO_TILE;
            e.printStackTrace();
            return tile;
        }
    }

    /* JADX INFO: renamed from: a */
    private Tile m830a(TileSourceReq tileSourceReq) {
        String str = MapsInitializer.TERRAIN_LOCAL_DEM_SOURCE_PATH;
        try {
            FileInputStream fileInputStream = new FileInputStream(new File(str + tileSourceReq.zoom + "/" + (tileSourceReq.f4414x > 0 ? tileSourceReq.f4414x / 10 : tileSourceReq.f4414x) + "/" + (tileSourceReq.f4415y > 0 ? tileSourceReq.f4415y / 10 : tileSourceReq.f4415y) + "/" + tileSourceReq.f4414x + "_" + tileSourceReq.f4415y + ".png"));
            byte[] bArr = new byte[fileInputStream.available()];
            fileInputStream.read(bArr);
            int i = this.f196a;
            Tile tile = new Tile(i, i, bArr, true);
            fileInputStream.close();
            return tile;
        } catch (FileNotFoundException unused) {
            int i2 = tileSourceReq.f4414x >> (tileSourceReq.zoom - 6);
            int i3 = tileSourceReq.f4415y >> (tileSourceReq.zoom - 6);
            if (i2 >= 51 && i2 <= 53 && i3 >= 28 && i3 <= 31) {
                try {
                    FileInputStream fileInputStream2 = new FileInputStream(new File(str + "default.png"));
                    byte[] bArr2 = new byte[fileInputStream2.available()];
                    fileInputStream2.read(bArr2);
                    int i4 = this.f196a;
                    Tile tile2 = new Tile(i4, i4, bArr2, true);
                    fileInputStream2.close();
                    return tile2;
                } catch (Exception e) {
                    e.printStackTrace();
                    return TileProvider.NO_TILE;
                }
            }
            return TileProvider.NO_TILE;
        } catch (IOException unused2) {
            return TileProvider.NO_TILE;
        }
    }

    /* JADX INFO: renamed from: a */
    private byte[] m831a(int i, int i2, int i3, String str) {
        try {
            return new a(i, i2, i3, str).makeHttpRequestWithInterrupted();
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ag$a */
    /* JADX INFO: compiled from: TerrainTileSourceProvider.java */
    private class a extends AbstractC0580dg {

        /* JADX INFO: renamed from: b */
        private String f200b;

        /* JADX INFO: renamed from: c */
        private String f201c;

        public a(int i, int i2, int i3, String str) {
            this.f200b = "";
            this.f201c = "";
            String str2 = String.format(str, Integer.valueOf(i3), Integer.valueOf(i), Integer.valueOf(i2));
            if (!str2.contains(Operators.CONDITION_IF_STRING)) {
                this.f200b = str2 + Operators.CONDITION_IF_STRING;
                return;
            }
            String[] strArrSplit = str2.split("\\?");
            if (strArrSplit.length > 1) {
                this.f200b = strArrSplit[0] + Operators.CONDITION_IF_STRING;
                this.f201c = strArrSplit[1];
            }
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0580dg, com.amap.api.col.p1093sl.AbstractC0792lc
        public final Map<String, String> getRequestHead() {
            return super.getRequestHead();
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getURL() {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append(this.f201c);
            stringBuffer.append("&key=").append(C0716ih.m2415f(C0495ac.f174a));
            stringBuffer.append("&channel=amapapi");
            return this.f200b + appendTsScode(stringBuffer.toString());
        }
    }
}
