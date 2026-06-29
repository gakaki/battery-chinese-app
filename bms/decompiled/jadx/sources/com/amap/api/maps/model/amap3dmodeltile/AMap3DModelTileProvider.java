package com.amap.api.maps.model.amap3dmodeltile;

import com.amap.api.col.p1093sl.AbstractC0580dg;
import com.amap.api.col.p1093sl.C0495ac;
import com.amap.api.col.p1093sl.C0716ih;
import com.amap.api.maps.model.Tile;
import com.amap.api.maps.model.TileProvider;
import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: loaded from: classes.dex */
public final class AMap3DModelTileProvider implements TileProvider {
    private static final String DEFAULT_URL = "https://lbs-3dtiles-service.amap.com/basemap/tiles/staging?compose=building@1669011850923&compose=tree@1668678765481&z=%d&x=%d&y=%d";
    private int tileSize = 256;
    private String url;

    @Override // com.amap.api.maps.model.TileProvider
    public final int getTileHeight() {
        return this.tileSize;
    }

    @Override // com.amap.api.maps.model.TileProvider
    public final int getTileWidth() {
        return this.tileSize;
    }

    public final String getUrl() {
        return this.url;
    }

    public final void setUrl(String str) {
        this.url = str;
    }

    @Override // com.amap.api.maps.model.TileProvider
    public final Tile getTile(int i, int i2, int i3) {
        byte[] bArrM3912a = m3912a(i3, i, i2);
        if (bArrM3912a == null) {
            return TileProvider.NO_TILE;
        }
        int i4 = this.tileSize;
        return new Tile(i4, i4, bArrM3912a, false);
    }

    /* JADX INFO: renamed from: a */
    private byte[] m3912a(int i, int i2, int i3) {
        try {
            return new AMap3DModelRequest(m3913b(i, i2, i3)).makeHttpRequestWithInterrupted();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private String m3913b(int i, int i2, int i3) {
        String str = this.url;
        if (str == null) {
            str = DEFAULT_URL;
        }
        return String.format(str, Integer.valueOf(i), Integer.valueOf(i2), Integer.valueOf(i3));
    }

    public static class AMap3DModelRequest extends AbstractC0580dg {
        private String baseQueryStr;
        private String baseUrl;

        public AMap3DModelRequest(String str) {
            this.baseUrl = "";
            this.baseQueryStr = "";
            this.isPostFlag = false;
            if (!str.contains(Operators.CONDITION_IF_STRING)) {
                this.baseUrl = str + Operators.CONDITION_IF_STRING;
                return;
            }
            String[] strArrSplit = str.split("\\?");
            if (strArrSplit.length > 1) {
                this.baseUrl = strArrSplit[0] + Operators.CONDITION_IF_STRING;
                this.baseQueryStr = strArrSplit[1];
            }
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public String getURL() {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append(this.baseQueryStr);
            stringBuffer.append("&key=").append(C0716ih.m2415f(C0495ac.f174a));
            return this.baseUrl + appendTsScode(stringBuffer.toString());
        }
    }
}
