package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Bitmap;
import android.os.RemoteException;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.amap.api.col.p1093sl.C0609ei;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;

/* JADX INFO: renamed from: com.amap.api.col.3sl.en */
/* JADX INFO: compiled from: ZoomControllerView.java */
/* JADX INFO: loaded from: classes.dex */
final class C0614en extends LinearLayout {

    /* JADX INFO: renamed from: a */
    private Bitmap f879a;

    /* JADX INFO: renamed from: b */
    private Bitmap f880b;

    /* JADX INFO: renamed from: c */
    private Bitmap f881c;

    /* JADX INFO: renamed from: d */
    private Bitmap f882d;

    /* JADX INFO: renamed from: e */
    private Bitmap f883e;

    /* JADX INFO: renamed from: f */
    private Bitmap f884f;

    /* JADX INFO: renamed from: g */
    private Bitmap f885g;

    /* JADX INFO: renamed from: h */
    private Bitmap f886h;

    /* JADX INFO: renamed from: i */
    private Bitmap f887i;

    /* JADX INFO: renamed from: j */
    private Bitmap f888j;

    /* JADX INFO: renamed from: k */
    private Bitmap f889k;

    /* JADX INFO: renamed from: l */
    private Bitmap f890l;

    /* JADX INFO: renamed from: m */
    private ImageView f891m;

    /* JADX INFO: renamed from: n */
    private ImageView f892n;

    /* JADX INFO: renamed from: o */
    private IAMapDelegate f893o;

    /* JADX INFO: renamed from: a */
    public final void m1751a() {
        try {
            removeAllViews();
            C0598dy.m1538a(this.f879a);
            C0598dy.m1538a(this.f880b);
            C0598dy.m1538a(this.f881c);
            C0598dy.m1538a(this.f882d);
            C0598dy.m1538a(this.f883e);
            C0598dy.m1538a(this.f884f);
            this.f879a = null;
            this.f880b = null;
            this.f881c = null;
            this.f882d = null;
            this.f883e = null;
            this.f884f = null;
            Bitmap bitmap = this.f885g;
            if (bitmap != null) {
                C0598dy.m1538a(bitmap);
                this.f885g = null;
            }
            Bitmap bitmap2 = this.f886h;
            if (bitmap2 != null) {
                C0598dy.m1538a(bitmap2);
                this.f886h = null;
            }
            Bitmap bitmap3 = this.f887i;
            if (bitmap3 != null) {
                C0598dy.m1538a(bitmap3);
                this.f887i = null;
            }
            Bitmap bitmap4 = this.f888j;
            if (bitmap4 != null) {
                C0598dy.m1538a(bitmap4);
                this.f885g = null;
            }
            Bitmap bitmap5 = this.f889k;
            if (bitmap5 != null) {
                C0598dy.m1538a(bitmap5);
                this.f889k = null;
            }
            Bitmap bitmap6 = this.f890l;
            if (bitmap6 != null) {
                C0598dy.m1538a(bitmap6);
                this.f890l = null;
            }
            this.f891m = null;
            this.f892n = null;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "ZoomControllerView", "destory");
            th.printStackTrace();
        }
    }

    public C0614en(Context context, IAMapDelegate iAMapDelegate) {
        super(context);
        this.f893o = iAMapDelegate;
        try {
            Bitmap bitmapM1522a = C0598dy.m1522a(context, "zoomin_selected.png");
            this.f885g = bitmapM1522a;
            this.f879a = C0598dy.m1523a(bitmapM1522a, C0883x.f2754a);
            Bitmap bitmapM1522a2 = C0598dy.m1522a(context, "zoomin_unselected.png");
            this.f886h = bitmapM1522a2;
            this.f880b = C0598dy.m1523a(bitmapM1522a2, C0883x.f2754a);
            Bitmap bitmapM1522a3 = C0598dy.m1522a(context, "zoomout_selected.png");
            this.f887i = bitmapM1522a3;
            this.f881c = C0598dy.m1523a(bitmapM1522a3, C0883x.f2754a);
            Bitmap bitmapM1522a4 = C0598dy.m1522a(context, "zoomout_unselected.png");
            this.f888j = bitmapM1522a4;
            this.f882d = C0598dy.m1523a(bitmapM1522a4, C0883x.f2754a);
            Bitmap bitmapM1522a5 = C0598dy.m1522a(context, "zoomin_pressed.png");
            this.f889k = bitmapM1522a5;
            this.f883e = C0598dy.m1523a(bitmapM1522a5, C0883x.f2754a);
            Bitmap bitmapM1522a6 = C0598dy.m1522a(context, "zoomout_pressed.png");
            this.f890l = bitmapM1522a6;
            this.f884f = C0598dy.m1523a(bitmapM1522a6, C0883x.f2754a);
            ImageView imageView = new ImageView(context);
            this.f891m = imageView;
            imageView.setImageBitmap(this.f879a);
            this.f891m.setClickable(true);
            ImageView imageView2 = new ImageView(context);
            this.f892n = imageView2;
            imageView2.setImageBitmap(this.f881c);
            this.f892n.setClickable(true);
            this.f891m.setOnTouchListener(new View.OnTouchListener() { // from class: com.amap.api.col.3sl.en.1
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view, MotionEvent motionEvent) {
                    try {
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                    if (C0614en.this.f893o.getZoomLevel() < C0614en.this.f893o.getMaxZoomLevel() && C0614en.this.f893o.isMaploaded()) {
                        if (motionEvent.getAction() == 0) {
                            C0614en.this.f891m.setImageBitmap(C0614en.this.f883e);
                        } else if (motionEvent.getAction() == 1) {
                            C0614en.this.f891m.setImageBitmap(C0614en.this.f879a);
                            try {
                                C0614en.this.f893o.animateCamera(C0505am.m840a());
                            } catch (RemoteException e) {
                                C0759jx.m2895c(e, "ZoomControllerView", "zoomin ontouch");
                                e.printStackTrace();
                            }
                        }
                        return false;
                    }
                    return false;
                }
            });
            this.f892n.setOnTouchListener(new View.OnTouchListener() { // from class: com.amap.api.col.3sl.en.2
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view, MotionEvent motionEvent) {
                    try {
                    } catch (Throwable th) {
                        C0759jx.m2895c(th, "ZoomControllerView", "zoomout ontouch");
                        th.printStackTrace();
                    }
                    if (C0614en.this.f893o.getZoomLevel() > C0614en.this.f893o.getMinZoomLevel() && C0614en.this.f893o.isMaploaded()) {
                        if (motionEvent.getAction() == 0) {
                            C0614en.this.f892n.setImageBitmap(C0614en.this.f884f);
                        } else if (motionEvent.getAction() == 1) {
                            C0614en.this.f892n.setImageBitmap(C0614en.this.f881c);
                            C0614en.this.f893o.animateCamera(C0505am.m851b());
                        }
                        return false;
                    }
                    return false;
                }
            });
            this.f891m.setPadding(0, 0, 20, -2);
            this.f892n.setPadding(0, 0, 20, 20);
            setOrientation(1);
            addView(this.f891m);
            addView(this.f892n);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "ZoomControllerView", "create");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1752a(float f) {
        try {
            if (f < this.f893o.getMaxZoomLevel() && f > this.f893o.getMinZoomLevel()) {
                this.f891m.setImageBitmap(this.f879a);
                this.f892n.setImageBitmap(this.f881c);
            } else if (f == this.f893o.getMinZoomLevel()) {
                this.f892n.setImageBitmap(this.f882d);
                this.f891m.setImageBitmap(this.f879a);
            } else if (f == this.f893o.getMaxZoomLevel()) {
                this.f891m.setImageBitmap(this.f880b);
                this.f892n.setImageBitmap(this.f881c);
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "ZoomControllerView", "setZoomBitmap");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1753a(int i) {
        try {
            C0609ei.a aVar = (C0609ei.a) getLayoutParams();
            if (i == 1) {
                aVar.f837e = 16;
            } else if (i == 2) {
                aVar.f837e = 80;
            }
            setLayoutParams(aVar);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "ZoomControllerView", "setZoomPosition");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1754a(boolean z) {
        if (z) {
            setVisibility(0);
        } else {
            setVisibility(8);
        }
    }
}
