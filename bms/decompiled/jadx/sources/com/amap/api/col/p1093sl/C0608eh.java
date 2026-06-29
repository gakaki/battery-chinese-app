package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Bitmap;
import android.location.Location;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.amap.api.maps.model.LatLng;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.taobao.weex.common.Constants;

/* JADX INFO: renamed from: com.amap.api.col.3sl.eh */
/* JADX INFO: compiled from: LocationView.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0608eh extends LinearLayout {

    /* JADX INFO: renamed from: a */
    Bitmap f797a;

    /* JADX INFO: renamed from: b */
    Bitmap f798b;

    /* JADX INFO: renamed from: c */
    Bitmap f799c;

    /* JADX INFO: renamed from: d */
    Bitmap f800d;

    /* JADX INFO: renamed from: e */
    Bitmap f801e;

    /* JADX INFO: renamed from: f */
    Bitmap f802f;

    /* JADX INFO: renamed from: g */
    ImageView f803g;

    /* JADX INFO: renamed from: h */
    IAMapDelegate f804h;

    /* JADX INFO: renamed from: i */
    boolean f805i;

    /* JADX INFO: renamed from: a */
    public final void m1664a() {
        try {
            removeAllViews();
            Bitmap bitmap = this.f797a;
            if (bitmap != null) {
                C0598dy.m1538a(bitmap);
            }
            Bitmap bitmap2 = this.f798b;
            if (bitmap2 != null) {
                C0598dy.m1538a(bitmap2);
            }
            if (this.f798b != null) {
                C0598dy.m1538a(this.f799c);
            }
            this.f797a = null;
            this.f798b = null;
            this.f799c = null;
            Bitmap bitmap3 = this.f800d;
            if (bitmap3 != null) {
                C0598dy.m1538a(bitmap3);
                this.f800d = null;
            }
            Bitmap bitmap4 = this.f801e;
            if (bitmap4 != null) {
                C0598dy.m1538a(bitmap4);
                this.f801e = null;
            }
            Bitmap bitmap5 = this.f802f;
            if (bitmap5 != null) {
                C0598dy.m1538a(bitmap5);
                this.f802f = null;
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "LocationView", Constants.Event.SLOT_LIFECYCLE.DESTORY);
            th.printStackTrace();
        }
    }

    public C0608eh(Context context, IAMapDelegate iAMapDelegate) {
        super(context);
        this.f805i = false;
        this.f804h = iAMapDelegate;
        try {
            Bitmap bitmapM1522a = C0598dy.m1522a(context, "location_selected.png");
            this.f800d = bitmapM1522a;
            this.f797a = C0598dy.m1523a(bitmapM1522a, C0883x.f2754a);
            Bitmap bitmapM1522a2 = C0598dy.m1522a(context, "location_pressed.png");
            this.f801e = bitmapM1522a2;
            this.f798b = C0598dy.m1523a(bitmapM1522a2, C0883x.f2754a);
            Bitmap bitmapM1522a3 = C0598dy.m1522a(context, "location_unselected.png");
            this.f802f = bitmapM1522a3;
            this.f799c = C0598dy.m1523a(bitmapM1522a3, C0883x.f2754a);
            ImageView imageView = new ImageView(context);
            this.f803g = imageView;
            imageView.setImageBitmap(this.f797a);
            this.f803g.setClickable(true);
            this.f803g.setPadding(0, 20, 20, 0);
            this.f803g.setOnTouchListener(new View.OnTouchListener() { // from class: com.amap.api.col.3sl.eh.1
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view, MotionEvent motionEvent) {
                    if (!C0608eh.this.f805i) {
                        return false;
                    }
                    if (motionEvent.getAction() == 0) {
                        C0608eh.this.f803g.setImageBitmap(C0608eh.this.f798b);
                    } else if (motionEvent.getAction() == 1) {
                        try {
                            C0608eh.this.f803g.setImageBitmap(C0608eh.this.f797a);
                            C0608eh.this.f804h.setMyLocationEnabled(true);
                            Location myLocation = C0608eh.this.f804h.getMyLocation();
                            if (myLocation == null) {
                                return false;
                            }
                            LatLng latLng = new LatLng(myLocation.getLatitude(), myLocation.getLongitude());
                            C0608eh.this.f804h.showMyLocationOverlay(myLocation);
                            C0608eh.this.f804h.moveCamera(C0505am.m847a(latLng, C0608eh.this.f804h.getZoomLevel()));
                        } catch (Throwable th) {
                            C0759jx.m2895c(th, "LocationView", "onTouch");
                            th.printStackTrace();
                        }
                    }
                    return false;
                }
            });
            addView(this.f803g);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "LocationView", "create");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1665a(boolean z) {
        this.f805i = z;
        try {
            if (z) {
                this.f803g.setImageBitmap(this.f797a);
            } else {
                this.f803g.setImageBitmap(this.f799c);
            }
            this.f803g.invalidate();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "LocationView", "showSelect");
            th.printStackTrace();
        }
    }
}
