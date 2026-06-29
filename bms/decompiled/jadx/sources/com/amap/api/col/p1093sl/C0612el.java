package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.view.View;
import com.amap.api.services.core.AMapException;
import com.autonavi.amap.mapcore.DPoint;
import com.autonavi.amap.mapcore.IPoint;
import com.autonavi.amap.mapcore.VirtualEarthProjection;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import com.nostra13.dcloudimageloader.core.download.BaseImageDownloader;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import kotlin.time.DurationKt;

/* JADX INFO: renamed from: com.amap.api.col.3sl.el */
/* JADX INFO: compiled from: ScaleView.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0612el extends View {

    /* JADX INFO: renamed from: a */
    private String f844a;

    /* JADX INFO: renamed from: b */
    private int f845b;

    /* JADX INFO: renamed from: c */
    private IAMapDelegate f846c;

    /* JADX INFO: renamed from: d */
    private Paint f847d;

    /* JADX INFO: renamed from: e */
    private Paint f848e;

    /* JADX INFO: renamed from: f */
    private Rect f849f;

    /* JADX INFO: renamed from: g */
    private IPoint f850g;

    /* JADX INFO: renamed from: h */
    private float f851h;

    /* JADX INFO: renamed from: i */
    private final int[] f852i;

    /* JADX INFO: renamed from: a */
    private void m1718a(int i) {
        this.f845b = i;
    }

    /* JADX INFO: renamed from: a */
    private void m1719a(String str) {
        this.f844a = str;
    }

    /* JADX INFO: renamed from: a */
    public final void m1720a() {
        this.f847d = null;
        this.f848e = null;
        this.f849f = null;
        this.f844a = null;
        this.f850g = null;
    }

    public C0612el(Context context, IAMapDelegate iAMapDelegate) {
        super(context);
        this.f844a = "";
        this.f845b = 0;
        this.f851h = 0.0f;
        this.f852i = new int[]{10000000, 5000000, 2000000, DurationKt.NANOS_IN_MILLIS, 500000, 200000, 100000, 50000, HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT, BaseImageDownloader.DEFAULT_HTTP_READ_TIMEOUT, ADSim.INTISPLSH, 5000, AMapException.CODE_AMAP_SERVICE_TABLEID_NOT_EXIST, 1000, 500, 200, 100, 50, 25, 10, 5};
        this.f846c = iAMapDelegate;
        this.f847d = new Paint();
        this.f849f = new Rect();
        this.f847d.setAntiAlias(true);
        this.f847d.setColor(-16777216);
        this.f847d.setStrokeWidth(C0883x.f2754a * 2.0f);
        this.f847d.setStyle(Paint.Style.STROKE);
        Paint paint = new Paint();
        this.f848e = paint;
        paint.setAntiAlias(true);
        this.f848e.setColor(-16777216);
        this.f848e.setTextSize(C0883x.f2754a * 20.0f);
        this.f851h = C0592ds.m1477a(context, 1.0f);
        this.f850g = new IPoint();
    }

    @Override // android.view.View
    protected final void onDraw(Canvas canvas) {
        Point waterMarkerPositon;
        String str = this.f844a;
        if (str == null || "".equals(str) || this.f845b == 0 || (waterMarkerPositon = this.f846c.getWaterMarkerPositon()) == null) {
            return;
        }
        Paint paint = this.f848e;
        String str2 = this.f844a;
        paint.getTextBounds(str2, 0, str2.length(), this.f849f);
        int i = waterMarkerPositon.x;
        int iHeight = (waterMarkerPositon.y - this.f849f.height()) + 5;
        canvas.drawText(this.f844a, ((this.f845b - this.f849f.width()) / 2) + i, iHeight, this.f848e);
        float f = i;
        float fHeight = iHeight + (this.f849f.height() - 5);
        canvas.drawLine(f, fHeight - (this.f851h * 2.0f), f, fHeight + C0883x.f2754a, this.f847d);
        canvas.drawLine(f, fHeight, this.f845b + i, fHeight, this.f847d);
        int i2 = this.f845b;
        canvas.drawLine(i + i2, fHeight - (this.f851h * 2.0f), i + i2, fHeight + C0883x.f2754a, this.f847d);
    }

    /* JADX INFO: renamed from: a */
    public final void m1721a(boolean z) {
        if (z) {
            setVisibility(0);
            m1722b();
        } else {
            m1719a("");
            m1718a(0);
            setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1722b() {
        IAMapDelegate iAMapDelegate = this.f846c;
        if (iAMapDelegate == null) {
            return;
        }
        try {
            int engineIDWithType = iAMapDelegate.getGLMapEngine().getEngineIDWithType(1);
            float preciseLevel = this.f846c.getPreciseLevel(engineIDWithType);
            this.f846c.getGeoCenter(engineIDWithType, this.f850g);
            if (this.f850g == null) {
                return;
            }
            DPoint dPointPixelsToLatLong = VirtualEarthProjection.pixelsToLatLong(r0.x, this.f850g.y, 20);
            float mapZoomScale = this.f846c.getMapZoomScale();
            double dCos = (float) ((((Math.cos((dPointPixelsToLatLong.f3975y * 3.141592653589793d) / 180.0d) * 2.0d) * 3.141592653589793d) * 6378137.0d) / (Math.pow(2.0d, preciseLevel) * 256.0d));
            int i = this.f852i[(int) preciseLevel];
            double d = i;
            double d2 = mapZoomScale;
            Double.isNaN(dCos);
            Double.isNaN(d2);
            Double.isNaN(d);
            int i2 = (int) (d / (dCos * d2));
            String strM1531a = C0598dy.m1531a(i);
            m1718a(i2);
            m1719a(strM1531a);
            dPointPixelsToLatLong.recycle();
            invalidate();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImpGLSurfaceView", "changeScaleState");
            th.printStackTrace();
        }
    }
}
