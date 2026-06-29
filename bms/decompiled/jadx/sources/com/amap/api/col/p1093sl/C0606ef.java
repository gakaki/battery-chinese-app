package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.amap.api.maps.model.CameraPosition;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.taobao.weex.common.Constants;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ef */
/* JADX INFO: compiled from: CompassView.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0606ef extends LinearLayout {

    /* JADX INFO: renamed from: a */
    Bitmap f762a;

    /* JADX INFO: renamed from: b */
    Bitmap f763b;

    /* JADX INFO: renamed from: c */
    Bitmap f764c;

    /* JADX INFO: renamed from: d */
    ImageView f765d;

    /* JADX INFO: renamed from: e */
    IAMapDelegate f766e;

    /* JADX INFO: renamed from: f */
    Matrix f767f;

    /* JADX INFO: renamed from: a */
    public final void m1627a() {
        try {
            removeAllViews();
            Bitmap bitmap = this.f762a;
            if (bitmap != null) {
                C0598dy.m1538a(bitmap);
            }
            Bitmap bitmap2 = this.f763b;
            if (bitmap2 != null) {
                C0598dy.m1538a(bitmap2);
            }
            Bitmap bitmap3 = this.f764c;
            if (bitmap3 != null) {
                C0598dy.m1538a(bitmap3);
            }
            Matrix matrix = this.f767f;
            if (matrix != null) {
                matrix.reset();
                this.f767f = null;
            }
            this.f764c = null;
            this.f762a = null;
            this.f763b = null;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "CompassView", Constants.Event.SLOT_LIFECYCLE.DESTORY);
            th.printStackTrace();
        }
    }

    public C0606ef(Context context, IAMapDelegate iAMapDelegate) {
        super(context);
        this.f767f = new Matrix();
        this.f766e = iAMapDelegate;
        try {
            Bitmap bitmapM1522a = C0598dy.m1522a(context, "maps_dav_compass_needle_large.png");
            this.f764c = bitmapM1522a;
            this.f763b = C0598dy.m1523a(bitmapM1522a, C0883x.f2754a * 0.8f);
            Bitmap bitmapM1523a = C0598dy.m1523a(this.f764c, C0883x.f2754a * 0.7f);
            this.f764c = bitmapM1523a;
            Bitmap bitmap = this.f763b;
            if (bitmap != null && bitmapM1523a != null) {
                this.f762a = Bitmap.createBitmap(bitmap.getWidth(), this.f763b.getHeight(), Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(this.f762a);
                Paint paint = new Paint();
                paint.setAntiAlias(true);
                paint.setFilterBitmap(true);
                canvas.drawBitmap(this.f764c, (this.f763b.getWidth() - this.f764c.getWidth()) / 2.0f, (this.f763b.getHeight() - this.f764c.getHeight()) / 2.0f, paint);
                ImageView imageView = new ImageView(context);
                this.f765d = imageView;
                imageView.setScaleType(ImageView.ScaleType.MATRIX);
                this.f765d.setImageBitmap(this.f762a);
                this.f765d.setClickable(true);
                m1629b();
                this.f765d.setOnTouchListener(new View.OnTouchListener() { // from class: com.amap.api.col.3sl.ef.1
                    @Override // android.view.View.OnTouchListener
                    public final boolean onTouch(View view, MotionEvent motionEvent) {
                        try {
                            if (!C0606ef.this.f766e.isMaploaded()) {
                                return false;
                            }
                            if (motionEvent.getAction() == 0) {
                                C0606ef.this.f765d.setImageBitmap(C0606ef.this.f763b);
                            } else if (motionEvent.getAction() == 1) {
                                C0606ef.this.f765d.setImageBitmap(C0606ef.this.f762a);
                                CameraPosition cameraPosition = C0606ef.this.f766e.getCameraPosition();
                                C0606ef.this.f766e.animateCamera(C0505am.m845a(new CameraPosition(cameraPosition.target, cameraPosition.zoom, 0.0f, 0.0f)));
                            }
                        } catch (Throwable th) {
                            C0759jx.m2895c(th, "CompassView", "onTouch");
                            th.printStackTrace();
                        }
                        return false;
                    }
                });
                addView(this.f765d);
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "CompassView", "create");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1629b() {
        try {
            IAMapDelegate iAMapDelegate = this.f766e;
            if (iAMapDelegate == null || this.f765d == null) {
                return;
            }
            int engineIDWithType = iAMapDelegate.getGLMapEngine() != null ? this.f766e.getGLMapEngine().getEngineIDWithType(1) : 0;
            float cameraDegree = this.f766e.getCameraDegree(engineIDWithType);
            float mapAngle = this.f766e.getMapAngle(engineIDWithType);
            if (this.f767f == null) {
                this.f767f = new Matrix();
            }
            this.f767f.reset();
            this.f767f.postRotate(-mapAngle, this.f765d.getDrawable().getBounds().width() / 2.0f, this.f765d.getDrawable().getBounds().height() / 2.0f);
            Matrix matrix = this.f767f;
            double d = cameraDegree;
            Double.isNaN(d);
            matrix.postScale(1.0f, (float) Math.cos((d * 3.141592653589793d) / 180.0d), this.f765d.getDrawable().getBounds().width() / 2.0f, this.f765d.getDrawable().getBounds().height() / 2.0f);
            this.f765d.setImageMatrix(this.f767f);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "CompassView", "invalidateAngle");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1628a(boolean z) {
        if (z) {
            setVisibility(0);
            m1629b();
        } else {
            setVisibility(8);
        }
    }
}
