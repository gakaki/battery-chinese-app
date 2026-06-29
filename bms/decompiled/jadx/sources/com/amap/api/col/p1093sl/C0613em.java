package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.view.View;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import java.io.File;
import java.io.InputStream;

/* JADX INFO: renamed from: com.amap.api.col.3sl.em */
/* JADX INFO: compiled from: WaterMarkerView.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0613em extends View {

    /* JADX INFO: renamed from: a */
    private Bitmap f853a;

    /* JADX INFO: renamed from: b */
    private Bitmap f854b;

    /* JADX INFO: renamed from: c */
    private Bitmap f855c;

    /* JADX INFO: renamed from: d */
    private Bitmap f856d;

    /* JADX INFO: renamed from: e */
    private Bitmap f857e;

    /* JADX INFO: renamed from: f */
    private Bitmap f858f;

    /* JADX INFO: renamed from: g */
    private Bitmap f859g;

    /* JADX INFO: renamed from: h */
    private Paint f860h;

    /* JADX INFO: renamed from: i */
    private boolean f861i;

    /* JADX INFO: renamed from: j */
    private int f862j;

    /* JADX INFO: renamed from: k */
    private int f863k;

    /* JADX INFO: renamed from: l */
    private int f864l;

    /* JADX INFO: renamed from: m */
    private int f865m;

    /* JADX INFO: renamed from: n */
    private int f866n;

    /* JADX INFO: renamed from: o */
    private int f867o;

    /* JADX INFO: renamed from: p */
    private int f868p;

    /* JADX INFO: renamed from: q */
    private int f869q;

    /* JADX INFO: renamed from: r */
    private boolean f870r;

    /* JADX INFO: renamed from: s */
    private boolean f871s;

    /* JADX INFO: renamed from: t */
    private Context f872t;

    /* JADX INFO: renamed from: u */
    private boolean f873u;

    /* JADX INFO: renamed from: v */
    private float f874v;

    /* JADX INFO: renamed from: w */
    private float f875w;

    /* JADX INFO: renamed from: x */
    private boolean f876x;

    /* JADX INFO: renamed from: y */
    private boolean f877y;

    /* JADX INFO: renamed from: e */
    private Bitmap m1726e() {
        Bitmap bitmap;
        Bitmap bitmap2;
        Bitmap bitmap3;
        return (!this.f877y || (bitmap3 = this.f857e) == null) ? this.f861i ? (!this.f871s || (bitmap2 = this.f856d) == null) ? this.f854b : bitmap2 : (!this.f871s || (bitmap = this.f855c) == null) ? this.f853a : bitmap : bitmap3;
    }

    /* JADX INFO: renamed from: c */
    public final void m1740c(boolean z) {
        this.f873u = z;
    }

    /* JADX INFO: renamed from: d */
    public final float m1741d(int i) {
        float f;
        if (!this.f873u) {
            return 0.0f;
        }
        if (i == 0) {
            return this.f874v;
        }
        if (i == 1) {
            f = this.f874v;
        } else {
            if (i != 2) {
                return 0.0f;
            }
            f = this.f875w;
        }
        return 1.0f - f;
    }

    /* JADX INFO: renamed from: d */
    public final boolean m1743d() {
        return this.f861i;
    }

    /* JADX INFO: renamed from: a */
    public final void m1730a() {
        try {
            Bitmap bitmap = this.f853a;
            if (bitmap != null) {
                C0598dy.m1538a(bitmap);
                this.f853a = null;
            }
            Bitmap bitmap2 = this.f854b;
            if (bitmap2 != null) {
                C0598dy.m1538a(bitmap2);
                this.f854b = null;
            }
            this.f853a = null;
            this.f854b = null;
            Bitmap bitmap3 = this.f858f;
            if (bitmap3 != null) {
                C0598dy.m1538a(bitmap3);
                this.f858f = null;
            }
            Bitmap bitmap4 = this.f859g;
            if (bitmap4 != null) {
                C0598dy.m1538a(bitmap4);
                this.f859g = null;
            }
            Bitmap bitmap5 = this.f855c;
            if (bitmap5 != null) {
                C0598dy.m1538a(bitmap5);
            }
            this.f855c = null;
            Bitmap bitmap6 = this.f856d;
            if (bitmap6 != null) {
                C0598dy.m1538a(bitmap6);
            }
            this.f856d = null;
            Bitmap bitmap7 = this.f857e;
            if (bitmap7 != null) {
                bitmap7.recycle();
            }
            this.f860h = null;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "WaterMarkerView", "destory");
            th.printStackTrace();
        }
    }

    public C0613em(Context context) {
        InputStream inputStream;
        super(context);
        this.f860h = new Paint();
        this.f861i = false;
        this.f862j = 0;
        this.f863k = 0;
        this.f864l = 0;
        this.f865m = 10;
        this.f866n = 0;
        this.f867o = 0;
        this.f868p = 10;
        this.f869q = 8;
        this.f870r = false;
        this.f871s = false;
        this.f873u = true;
        this.f874v = 0.0f;
        this.f875w = 0.0f;
        this.f876x = true;
        this.f877y = false;
        InputStream inputStreamOpen = null;
        try {
            this.f872t = context.getApplicationContext();
            InputStream inputStreamOpen2 = C0592ds.m1478a(context).open("ap.data");
            try {
                Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen2);
                this.f858f = bitmapDecodeStream;
                this.f853a = C0598dy.m1523a(bitmapDecodeStream, C0883x.f2754a);
                inputStreamOpen2.close();
                inputStreamOpen = C0592ds.m1478a(context).open("ap1.data");
                Bitmap bitmapDecodeStream2 = BitmapFactory.decodeStream(inputStreamOpen);
                this.f859g = bitmapDecodeStream2;
                this.f854b = C0598dy.m1523a(bitmapDecodeStream2, C0883x.f2754a);
                inputStreamOpen.close();
                this.f863k = this.f854b.getWidth();
                this.f862j = this.f854b.getHeight();
                this.f860h.setAntiAlias(true);
                this.f860h.setColor(-16777216);
                this.f860h.setStyle(Paint.Style.STROKE);
                AMapEngineUtils.LOGO_CUSTOM_ICON_DAY_NAME = context.getFilesDir() + "/icon_web_day.data";
                AMapEngineUtils.LOGO_CUSTOM_ICON_NIGHT_NAME = context.getFilesDir() + "/icon_web_night.data";
                C0596dw.m1505a().m1508a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.em.1
                    @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                    public final void runTask() {
                        C0613em.this.m1733a(AMapEngineUtils.LOGO_CUSTOM_ICON_DAY_NAME, 0);
                        C0613em.this.m1733a(AMapEngineUtils.LOGO_CUSTOM_ICON_NIGHT_NAME, 1);
                        if ("".equals(C0588do.m1452a(C0613em.this.f872t, "amap_web_logo", "md5_day", ""))) {
                            if (C0613em.this.f855c == null || C0613em.this.f856d == null) {
                                C0588do.m1453a(C0613em.this.f872t, "amap_web_logo", "md5_day", (Object) "0b718b5f291b09d2b62be725dfb977b3");
                                C0588do.m1453a(C0613em.this.f872t, "amap_web_logo", "md5_night", (Object) "4b1405462a5c910de0e0723ffd96c018");
                                return;
                            }
                            C0588do.m1453a(C0613em.this.f872t, "amap_web_logo", "md5_day", (Object) C0724ip.m2588a(AMapEngineUtils.LOGO_CUSTOM_ICON_DAY_NAME));
                            String strM2588a = C0724ip.m2588a(AMapEngineUtils.LOGO_CUSTOM_ICON_NIGHT_NAME);
                            if (!"".equals(strM2588a)) {
                                C0588do.m1453a(C0613em.this.f872t, "amap_web_logo", "md5_night", (Object) strM2588a);
                            }
                            C0613em.this.m1742d(true);
                        }
                    }
                });
                if (inputStreamOpen2 != null) {
                    try {
                        inputStreamOpen2.close();
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
                if (inputStreamOpen != null) {
                    try {
                        inputStreamOpen.close();
                    } catch (Throwable th2) {
                        th2.printStackTrace();
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                inputStream = inputStreamOpen;
                inputStreamOpen = inputStreamOpen2;
                try {
                    C0759jx.m2895c(th, "WaterMarkerView", "create");
                    if (inputStreamOpen != null) {
                        try {
                            inputStreamOpen.close();
                        } catch (Throwable th4) {
                            th4.printStackTrace();
                        }
                    }
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th5) {
                            th5.printStackTrace();
                        }
                    }
                } finally {
                }
            }
        } catch (Throwable th6) {
            th = th6;
            inputStream = null;
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1734a(boolean z) {
        if (this.f873u) {
            try {
                this.f861i = z;
                if (z) {
                    this.f860h.setColor(-1);
                } else {
                    this.f860h.setColor(-16777216);
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "WaterMarkerView", "changeBitmap");
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public final Point m1735b() {
        return new Point(this.f865m, this.f866n - 2);
    }

    /* JADX INFO: renamed from: a */
    public final void m1731a(int i) {
        this.f867o = 0;
        this.f864l = i;
        m1738c();
    }

    /* JADX INFO: renamed from: b */
    public final void m1736b(int i) {
        this.f867o = 1;
        this.f869q = i;
        m1738c();
    }

    /* JADX INFO: renamed from: c */
    public final void m1739c(int i) {
        this.f867o = 1;
        this.f868p = i;
        m1738c();
    }

    /* JADX INFO: renamed from: a */
    public final void m1732a(int i, float f) {
        if (this.f873u) {
            this.f867o = 2;
            float fMax = Math.max(0.0f, Math.min(f, 1.0f));
            if (i == 0) {
                this.f874v = fMax;
                this.f876x = true;
            } else if (i == 1) {
                this.f874v = 1.0f - fMax;
                this.f876x = false;
            } else if (i == 2) {
                this.f875w = 1.0f - fMax;
            }
            m1738c();
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m1738c() {
        if (getWidth() == 0 || getHeight() == 0) {
            return;
        }
        m1727f();
        postInvalidate();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        try {
            if (!this.f873u || getWidth() == 0 || getHeight() == 0 || this.f854b == null) {
                return;
            }
            if (!this.f870r) {
                m1727f();
                this.f870r = true;
            }
            canvas.drawBitmap(m1726e(), this.f865m, this.f866n, this.f860h);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "WaterMarkerView", "onDraw");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: f */
    private void m1727f() {
        int i = this.f867o;
        if (i == 0) {
            m1729h();
        } else if (i == 2) {
            m1728g();
        }
        this.f865m = this.f868p;
        int height = (getHeight() - this.f869q) - this.f862j;
        this.f866n = height;
        if (this.f865m < 0) {
            this.f865m = 0;
        }
        if (height < 0) {
            this.f866n = 0;
        }
    }

    /* JADX INFO: renamed from: g */
    private void m1728g() {
        if (this.f876x) {
            this.f868p = (int) (getWidth() * this.f874v);
        } else {
            this.f868p = (int) ((getWidth() * this.f874v) - this.f863k);
        }
        this.f869q = (int) (getHeight() * this.f875w);
    }

    /* JADX INFO: renamed from: h */
    private void m1729h() {
        int i = this.f864l;
        if (i == 1) {
            this.f868p = (getWidth() - this.f863k) / 2;
        } else if (i == 2) {
            this.f868p = (getWidth() - this.f863k) - 10;
        } else {
            this.f868p = 10;
        }
        this.f869q = 8;
    }

    /* JADX INFO: renamed from: a */
    public final void m1733a(String str, int i) {
        try {
            if (this.f873u && new File(str).exists()) {
                if (i == 0) {
                    Bitmap bitmap = this.f855c;
                    Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(str);
                    this.f858f = bitmapDecodeFile;
                    this.f855c = C0598dy.m1523a(bitmapDecodeFile, C0883x.f2754a);
                    if (bitmap == null || bitmap.isRecycled()) {
                        return;
                    }
                    C0598dy.m1538a(bitmap);
                    return;
                }
                if (i == 1) {
                    Bitmap bitmap2 = this.f856d;
                    Bitmap bitmapDecodeFile2 = BitmapFactory.decodeFile(str);
                    this.f858f = bitmapDecodeFile2;
                    this.f856d = C0598dy.m1523a(bitmapDecodeFile2, C0883x.f2754a);
                    if (bitmap2 == null || bitmap2.isRecycled()) {
                        return;
                    }
                    C0598dy.m1538a(bitmap2);
                }
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "WaterMarkerView", "create");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1737b(boolean z) {
        if (this.f873u) {
            this.f877y = z;
            if (!z) {
                this.f863k = this.f853a.getWidth();
                this.f862j = this.f853a.getHeight();
                return;
            }
            Bitmap bitmap = this.f857e;
            if (bitmap != null) {
                this.f863k = bitmap.getWidth();
                this.f862j = this.f857e.getHeight();
            }
        }
    }

    /* JADX INFO: renamed from: d */
    public final void m1742d(boolean z) {
        if (this.f873u && this.f871s != z) {
            this.f871s = z;
            if (!z) {
                this.f863k = this.f853a.getWidth();
                this.f862j = this.f853a.getHeight();
                return;
            }
            if (this.f861i) {
                Bitmap bitmap = this.f856d;
                if (bitmap != null) {
                    this.f863k = bitmap.getWidth();
                    this.f862j = this.f856d.getHeight();
                    return;
                }
                return;
            }
            Bitmap bitmap2 = this.f855c;
            if (bitmap2 != null) {
                this.f863k = bitmap2.getWidth();
                this.f862j = this.f855c.getHeight();
            }
        }
    }
}
