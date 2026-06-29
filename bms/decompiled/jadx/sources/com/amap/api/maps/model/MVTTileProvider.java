package com.amap.api.maps.model;

import com.amap.api.col.p1093sl.AbstractC0580dg;

/* JADX INFO: loaded from: classes.dex */
public final class MVTTileProvider implements TileProvider {

    /* JADX INFO: renamed from: id */
    private String f3029id;
    private String key;
    private int tileSize = 256;
    private String url;

    public final String getId() {
        return this.f3029id;
    }

    public final String getKey() {
        return this.key;
    }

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

    public MVTTileProvider(String str, String str2, String str3) {
        this.url = str;
        this.key = str2;
        this.f3029id = str3;
    }

    @Override // com.amap.api.maps.model.TileProvider
    public final Tile getTile(int i, int i2, int i3) {
        byte[] bArrM3887a = m3887a(i3, i, i2);
        if (bArrM3887a == null) {
            return TileProvider.NO_TILE;
        }
        int i4 = this.tileSize;
        return new Tile(i4, i4, bArrM3887a, false);
    }

    /* JADX INFO: renamed from: a */
    private byte[] m3887a(int i, int i2, int i3) {
        try {
            return new C0910a(m3886a(i, i2, i3, this.tileSize)).makeHttpRequestWithInterrupted();
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private String m3886a(int i, int i2, int i3, int i4) {
        return String.format(this.url + "?z=%d&x=%d&y=%d&size=%d&key=" + this.key + "&id=" + this.f3029id, Integer.valueOf(i), Integer.valueOf(i2), Integer.valueOf(i3), Integer.valueOf(i4));
    }

    /* JADX INFO: renamed from: com.amap.api.maps.model.MVTTileProvider$a */
    private class C0910a extends AbstractC0580dg {

        /* JADX INFO: renamed from: a */
        String f3030a;

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getURL() {
            return this.f3030a;
        }

        public C0910a(String str) {
            this.isPostFlag = false;
            this.f3030a = str;
        }
    }
}
