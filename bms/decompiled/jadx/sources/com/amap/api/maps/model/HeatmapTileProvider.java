package com.amap.api.maps.model;

import android.graphics.Bitmap;
import android.graphics.Color;
import android.util.Log;
import androidx.collection.LongSparseArray;
import com.amap.api.col.p1093sl.C0581dh;
import com.amap.api.maps.AMapException;
import com.autonavi.amap.mapcore.DPoint;
import com.facebook.imageutils.JfifUtil;
import java.io.ByteArrayOutputStream;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class HeatmapTileProvider implements TileProvider {
    public static final Gradient DEFAULT_GRADIENT;
    private static final int[] DEFAULT_GRADIENT_COLORS;
    private static final float[] DEFAULT_GRADIENT_START_POINTS;
    private static final int DEFAULT_MAX_ZOOM = 11;
    private static final int DEFAULT_MIN_ZOOM = 5;
    public static final double DEFAULT_OPACITY = 0.6d;
    public static final int DEFAULT_RADIUS = 12;
    private static final int MAX_RADIUS = 200;
    private static final int MAX_ZOOM_LEVEL = 21;
    private static final int MIN_RADIUS = 10;
    private static final int SCREEN_SIZE = 1280;
    private static final int TILE_DIM = 256;
    private C0581dh mBounds;
    private int[] mColorMap;
    private Collection<WeightedLatLng> mData;
    private Gradient mGradient;
    private double[] mKernel;
    private double[] mMaxIntensity;
    private double mOpacity;
    private int mRadius;
    private C0913a mTree;

    @Override // com.amap.api.maps.model.TileProvider
    public int getTileHeight() {
        return 256;
    }

    @Override // com.amap.api.maps.model.TileProvider
    public int getTileWidth() {
        return 256;
    }

    /* synthetic */ HeatmapTileProvider(Builder builder, byte b) {
        this(builder);
    }

    static {
        int[] iArr = {Color.rgb(102, JfifUtil.MARKER_APP1, 0), Color.rgb(255, 0, 0)};
        DEFAULT_GRADIENT_COLORS = iArr;
        float[] fArr = {0.2f, 1.0f};
        DEFAULT_GRADIENT_START_POINTS = fArr;
        DEFAULT_GRADIENT = new Gradient(iArr, fArr);
    }

    public static class Builder {
        private Collection<WeightedLatLng> data;
        private int radius = 12;
        private Gradient gradient = HeatmapTileProvider.DEFAULT_GRADIENT;
        private double opacity = 0.6d;

        public Builder gradient(Gradient gradient) {
            this.gradient = gradient;
            return this;
        }

        public Builder weightedData(Collection<WeightedLatLng> collection) {
            this.data = collection;
            return this;
        }

        public Builder data(Collection<LatLng> collection) {
            return weightedData(HeatmapTileProvider.m3867c(collection));
        }

        public Builder radius(int i) {
            this.radius = Math.max(10, Math.min(i, 200));
            return this;
        }

        public Builder transparency(double d) {
            this.opacity = Math.max(0.0d, Math.min(d, 1.0d));
            return this;
        }

        public HeatmapTileProvider build() {
            Collection<WeightedLatLng> collection = this.data;
            if (collection == null || collection.size() == 0) {
                try {
                    throw new AMapException("No input points.");
                } catch (AMapException e) {
                    Log.e("amap", e.getErrorMessage());
                    e.printStackTrace();
                    return null;
                }
            }
            try {
                return new HeatmapTileProvider(this, (byte) 0);
            } catch (Throwable th) {
                th.printStackTrace();
                return null;
            }
        }
    }

    private HeatmapTileProvider(Builder builder) {
        this.mData = builder.data;
        this.mRadius = builder.radius;
        Gradient gradient = builder.gradient;
        this.mGradient = gradient;
        if (gradient == null || !gradient.isAvailable()) {
            this.mGradient = DEFAULT_GRADIENT;
        }
        this.mOpacity = builder.opacity;
        int i = this.mRadius;
        double d = i;
        Double.isNaN(d);
        this.mKernel = m3864a(i, d / 3.0d);
        m3862a(this.mGradient);
        m3866b(this.mData);
    }

    /* JADX INFO: renamed from: b */
    private void m3866b(Collection<WeightedLatLng> collection) {
        try {
            ArrayList arrayList = new ArrayList();
            for (WeightedLatLng weightedLatLng : collection) {
                if (weightedLatLng.latLng.latitude < 85.0d && weightedLatLng.latLng.latitude > -85.0d) {
                    arrayList.add(weightedLatLng);
                }
            }
            this.mData = arrayList;
            C0581dh c0581dhM3868d = m3868d(arrayList);
            this.mBounds = c0581dhM3868d;
            this.mTree = new C0913a(c0581dhM3868d);
            Iterator<WeightedLatLng> it = this.mData.iterator();
            while (it.hasNext()) {
                this.mTree.m3908a(it.next());
            }
            this.mMaxIntensity = m3863a(this.mRadius);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public static Collection<WeightedLatLng> m3867c(Collection<LatLng> collection) {
        ArrayList arrayList = new ArrayList();
        Iterator<LatLng> it = collection.iterator();
        while (it.hasNext()) {
            arrayList.add(new WeightedLatLng(it.next()));
        }
        return arrayList;
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x00c1  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x00c4  */
    @Override // com.amap.api.maps.model.TileProvider
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Tile getTile(int i, int i2, int i3) {
        double d;
        double d2;
        C0581dh c0581dh;
        double dPow = 1.0d / Math.pow(2.0d, i3);
        int i4 = this.mRadius;
        double d3 = i4;
        Double.isNaN(d3);
        double d4 = (d3 * dPow) / 256.0d;
        double d5 = (i4 * 2) + 256;
        Double.isNaN(d5);
        double d6 = ((2.0d * d4) + dPow) / d5;
        double d7 = i;
        Double.isNaN(d7);
        double d8 = (d7 * dPow) - d4;
        double d9 = i + 1;
        Double.isNaN(d9);
        double d10 = (d9 * dPow) + d4;
        double d11 = i2;
        Double.isNaN(d11);
        double d12 = (d11 * dPow) - d4;
        double d13 = i2 + 1;
        Double.isNaN(d13);
        double d14 = (d13 * dPow) + d4;
        Collection<WeightedLatLng> arrayList = new ArrayList<>();
        if (d8 < 0.0d) {
            arrayList = this.mTree.m3907a(new C0581dh(d8 + 1.0d, 1.0d, d12, d14));
            d = -1.0d;
        } else {
            d = 1.0d;
            if (d10 > 1.0d) {
                arrayList = this.mTree.m3907a(new C0581dh(0.0d, d10 - 1.0d, d12, d14));
            } else {
                d2 = 0.0d;
                c0581dh = new C0581dh(d8, d10, d12, d14);
                if (c0581dh.m1425a(new C0581dh(this.mBounds.f658a - d4, this.mBounds.f660c + d4, this.mBounds.f659b - d4, this.mBounds.f661d + d4))) {
                    return TileProvider.NO_TILE;
                }
                Collection<WeightedLatLng> collectionM3907a = this.mTree.m3907a(c0581dh);
                if (collectionM3907a.isEmpty()) {
                    return TileProvider.NO_TILE;
                }
                int i5 = this.mRadius;
                double[][] dArr = (double[][]) Array.newInstance((Class<?>) Double.TYPE, (i5 * 2) + 256, (i5 * 2) + 256);
                for (Iterator<WeightedLatLng> it = collectionM3907a.iterator(); it.hasNext(); it = it) {
                    WeightedLatLng next = it.next();
                    DPoint point = next.getPoint();
                    int i6 = (int) ((point.f3974x - d8) / d6);
                    int i7 = (int) ((point.f3975y - d12) / d6);
                    double[] dArr2 = dArr[i6];
                    dArr2[i7] = dArr2[i7] + next.intensity;
                }
                for (Iterator<WeightedLatLng> it2 = arrayList.iterator(); it2.hasNext(); it2 = it2) {
                    WeightedLatLng next2 = it2.next();
                    DPoint point2 = next2.getPoint();
                    int i8 = (int) (((point2.f3974x + d2) - d8) / d6);
                    int i9 = (int) ((point2.f3975y - d12) / d6);
                    double[] dArr3 = dArr[i8];
                    dArr3[i9] = dArr3[i9] + next2.intensity;
                }
                return m3860a(m3859a(m3865a(dArr, this.mKernel), this.mColorMap, this.mMaxIntensity[i3]));
            }
        }
        d2 = d;
        c0581dh = new C0581dh(d8, d10, d12, d14);
        if (c0581dh.m1425a(new C0581dh(this.mBounds.f658a - d4, this.mBounds.f660c + d4, this.mBounds.f659b - d4, this.mBounds.f661d + d4))) {
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3862a(Gradient gradient) {
        this.mGradient = gradient;
        this.mColorMap = gradient.generateColorMap(this.mOpacity);
    }

    /* JADX INFO: renamed from: a */
    private double[] m3863a(int i) {
        int i2;
        double[] dArr = new double[21];
        int i3 = 5;
        while (true) {
            if (i3 >= 11) {
                break;
            }
            dArr[i3] = m3858a(this.mData, this.mBounds, i, (int) (Math.pow(2.0d, i3) * 1280.0d));
            if (i3 == 5) {
                for (int i4 = 0; i4 < i3; i4++) {
                    dArr[i4] = dArr[i3];
                }
            }
            i3++;
        }
        for (i2 = 11; i2 < 21; i2++) {
            dArr[i2] = dArr[10];
        }
        return dArr;
    }

    /* JADX INFO: renamed from: a */
    private static Tile m3860a(Bitmap bitmap) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        bitmap.compress(Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
        return Tile.obtain(256, 256, byteArrayOutputStream.toByteArray());
    }

    /* JADX INFO: renamed from: d */
    private static C0581dh m3868d(Collection<WeightedLatLng> collection) {
        Iterator<WeightedLatLng> it = collection.iterator();
        WeightedLatLng next = it.next();
        double d = next.getPoint().f3974x;
        double d2 = next.getPoint().f3974x;
        double d3 = d;
        double d4 = d2;
        double d5 = next.getPoint().f3975y;
        double d6 = next.getPoint().f3975y;
        while (it.hasNext()) {
            WeightedLatLng next2 = it.next();
            double d7 = next2.getPoint().f3974x;
            double d8 = next2.getPoint().f3975y;
            if (d7 < d3) {
                d3 = d7;
            }
            if (d7 > d4) {
                d4 = d7;
            }
            if (d8 < d5) {
                d5 = d8;
            }
            if (d8 > d6) {
                d6 = d8;
            }
        }
        return new C0581dh(d3, d4, d5, d6);
    }

    /* JADX INFO: renamed from: a */
    private static double[] m3864a(int i, double d) {
        double[] dArr = new double[(i * 2) + 1];
        for (int i2 = -i; i2 <= i; i2++) {
            double d2 = (-i2) * i2;
            Double.isNaN(d2);
            dArr[i2 + i] = Math.exp(d2 / ((2.0d * d) * d));
        }
        return dArr;
    }

    /* JADX INFO: renamed from: a */
    private static double[][] m3865a(double[][] dArr, double[] dArr2) {
        double length = dArr2.length;
        Double.isNaN(length);
        int iFloor = (int) Math.floor(length / 2.0d);
        int length2 = dArr.length;
        int i = length2 - (iFloor * 2);
        int i2 = iFloor + i;
        int i3 = i2 - 1;
        double[][] dArr3 = (double[][]) Array.newInstance((Class<?>) Double.TYPE, length2, length2);
        int i4 = 0;
        while (true) {
            double d = 0.0d;
            if (i4 >= length2) {
                break;
            }
            int i5 = 0;
            while (i5 < length2) {
                double d2 = dArr[i4][i5];
                if (d2 != d) {
                    int i6 = i4 + iFloor;
                    if (i3 < i6) {
                        i6 = i3;
                    }
                    int i7 = i6 + 1;
                    int i8 = i4 - iFloor;
                    for (int i9 = iFloor > i8 ? iFloor : i8; i9 < i7; i9++) {
                        double[] dArr4 = dArr3[i9];
                        dArr4[i5] = dArr4[i5] + (dArr2[i9 - i8] * d2);
                    }
                }
                i5++;
                d = 0.0d;
            }
            i4++;
        }
        double[][] dArr5 = (double[][]) Array.newInstance((Class<?>) Double.TYPE, i, i);
        for (int i10 = iFloor; i10 < i2; i10++) {
            for (int i11 = 0; i11 < length2; i11++) {
                double d3 = dArr3[i10][i11];
                if (d3 != 0.0d) {
                    int i12 = i11 + iFloor;
                    if (i3 < i12) {
                        i12 = i3;
                    }
                    int i13 = i12 + 1;
                    int i14 = i11 - iFloor;
                    for (int i15 = iFloor > i14 ? iFloor : i14; i15 < i13; i15++) {
                        double[] dArr6 = dArr5[i10 - iFloor];
                        int i16 = i15 - iFloor;
                        dArr6[i16] = dArr6[i16] + (dArr2[i15 - i14] * d3);
                    }
                }
            }
        }
        return dArr5;
    }

    /* JADX INFO: renamed from: a */
    private static Bitmap m3859a(double[][] dArr, int[] iArr, double d) {
        int i = iArr[iArr.length - 1];
        double length = iArr.length - 1;
        Double.isNaN(length);
        double d2 = length / d;
        int length2 = dArr.length;
        int[] iArr2 = new int[length2 * length2];
        for (int i2 = 0; i2 < length2; i2++) {
            for (int i3 = 0; i3 < length2; i3++) {
                double d3 = dArr[i3][i2];
                int i4 = (i2 * length2) + i3;
                int i5 = (int) (d3 * d2);
                if (d3 != 0.0d) {
                    if (i5 < iArr.length) {
                        iArr2[i4] = iArr[i5];
                    } else {
                        iArr2[i4] = i;
                    }
                } else {
                    iArr2[i4] = 0;
                }
            }
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(length2, length2, Bitmap.Config.ARGB_8888);
        bitmapCreateBitmap.setPixels(iArr2, 0, length2, 0, 0, length2, length2);
        return bitmapCreateBitmap;
    }

    /* JADX INFO: renamed from: a */
    private static double m3858a(Collection<WeightedLatLng> collection, C0581dh c0581dh, int i, int i2) {
        double d = c0581dh.f658a;
        double d2 = c0581dh.f660c;
        double d3 = c0581dh.f659b;
        double d4 = d2 - d;
        double d5 = c0581dh.f661d - d3;
        if (d4 <= d5) {
            d4 = d5;
        }
        double d6 = i2 / (i * 2);
        Double.isNaN(d6);
        double d7 = (int) (d6 + 0.5d);
        Double.isNaN(d7);
        double d8 = d7 / d4;
        LongSparseArray longSparseArray = new LongSparseArray();
        double dDoubleValue = 0.0d;
        for (WeightedLatLng weightedLatLng : collection) {
            double d9 = weightedLatLng.getPoint().f3974x;
            int i3 = (int) ((weightedLatLng.getPoint().f3975y - d3) * d8);
            long j = (int) ((d9 - d) * d8);
            LongSparseArray longSparseArray2 = (LongSparseArray) longSparseArray.get(j);
            if (longSparseArray2 == null) {
                longSparseArray2 = new LongSparseArray();
                longSparseArray.put(j, longSparseArray2);
            }
            long j2 = i3;
            Double dValueOf = (Double) longSparseArray2.get(j2);
            if (dValueOf == null) {
                dValueOf = Double.valueOf(0.0d);
            }
            LongSparseArray longSparseArray3 = longSparseArray;
            double d10 = d;
            Double dValueOf2 = Double.valueOf(dValueOf.doubleValue() + weightedLatLng.intensity);
            longSparseArray2.put(j2, dValueOf2);
            if (dValueOf2.doubleValue() > dDoubleValue) {
                dDoubleValue = dValueOf2.doubleValue();
            }
            longSparseArray = longSparseArray3;
            d = d10;
        }
        return dDoubleValue;
    }
}
