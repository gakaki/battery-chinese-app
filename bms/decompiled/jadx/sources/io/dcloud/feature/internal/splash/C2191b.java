package io.dcloud.feature.internal.splash;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PaintFlagsDrawFilter;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Build;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.View;
import com.amap.api.maps.utils.SpatialRelationUtil;

/* JADX INFO: renamed from: io.dcloud.feature.internal.splash.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2191b extends View {

    /* JADX INFO: renamed from: a */
    private static float f5801a = 2.0f;

    /* JADX INFO: renamed from: A */
    RectF f5802A;

    /* JADX INFO: renamed from: B */
    Paint f5803B;

    /* JADX INFO: renamed from: C */
    Path f5804C;

    /* JADX INFO: renamed from: D */
    int f5805D;

    /* JADX INFO: renamed from: E */
    PaintFlagsDrawFilter f5806E;

    /* JADX INFO: renamed from: b */
    private DisplayMetrics f5807b;

    /* JADX INFO: renamed from: c */
    Bitmap f5808c;

    /* JADX INFO: renamed from: d */
    int f5809d;

    /* JADX INFO: renamed from: e */
    int f5810e;

    /* JADX INFO: renamed from: f */
    int f5811f;

    /* JADX INFO: renamed from: g */
    int f5812g;

    /* JADX INFO: renamed from: h */
    int f5813h;

    /* JADX INFO: renamed from: i */
    int f5814i;

    /* JADX INFO: renamed from: j */
    int f5815j;

    /* JADX INFO: renamed from: k */
    int f5816k;

    /* JADX INFO: renamed from: l */
    int f5817l;

    /* JADX INFO: renamed from: m */
    int f5818m;

    /* JADX INFO: renamed from: n */
    int f5819n;

    /* JADX INFO: renamed from: o */
    int f5820o;

    /* JADX INFO: renamed from: p */
    int f5821p;

    /* JADX INFO: renamed from: q */
    int f5822q;

    /* JADX INFO: renamed from: r */
    int f5823r;

    /* JADX INFO: renamed from: s */
    int f5824s;

    /* JADX INFO: renamed from: t */
    int f5825t;

    /* JADX INFO: renamed from: u */
    int f5826u;

    /* JADX INFO: renamed from: v */
    int f5827v;

    /* JADX INFO: renamed from: w */
    int f5828w;

    /* JADX INFO: renamed from: x */
    int f5829x;

    /* JADX INFO: renamed from: y */
    int f5830y;

    /* JADX INFO: renamed from: z */
    RectF f5831z;

    public C2191b(Context context, boolean z) {
        super(context);
        this.f5808c = null;
        this.f5803B = new Paint();
        this.f5804C = new Path();
        this.f5805D = 0;
        this.f5806E = null;
        if (z) {
            f5801a = 6.0f;
        }
        this.f5806E = new PaintFlagsDrawFilter(0, 3);
    }

    /* JADX INFO: renamed from: b */
    private void m6121b(Canvas canvas) {
        this.f5803B.reset();
        this.f5803B.setAntiAlias(true);
        this.f5803B.setStyle(Paint.Style.STROKE);
        this.f5803B.setStrokeWidth(this.f5814i);
        this.f5803B.setColor(this.f5829x);
        canvas.drawArc(this.f5802A, this.f5826u, this.f5827v, false, this.f5803B);
        int i = (int) (this.f5827v + f5801a);
        this.f5827v = i;
        if (i > 360) {
            this.f5827v = i - SpatialRelationUtil.A_CIRCLE_DEGREE;
        }
        invalidate();
    }

    /* JADX INFO: renamed from: c */
    private void m6122c(Canvas canvas) {
        this.f5803B.reset();
        Bitmap bitmap = this.f5808c;
        if (bitmap == null || bitmap.isRecycled()) {
            this.f5803B.setColor(-1118482);
            this.f5803B.setAntiAlias(true);
            this.f5803B.setStyle(Paint.Style.FILL);
            RectF rectF = this.f5831z;
            float fWidth = rectF.left + (rectF.width() / 2.0f);
            RectF rectF2 = this.f5831z;
            canvas.drawCircle(fWidth, rectF2.top + (rectF2.height() / 2.0f), this.f5831z.width() / 2.0f, this.f5803B);
            return;
        }
        canvas.save();
        try {
            canvas.clipPath(this.f5804C);
        } catch (Exception e) {
            e.printStackTrace();
        }
        this.f5803B.setAntiAlias(true);
        canvas.setDrawFilter(this.f5806E);
        canvas.drawBitmap(this.f5808c, (Rect) null, this.f5831z, this.f5803B);
        canvas.restore();
        this.f5803B.setStrokeWidth((this.f5813h * 4) + (Build.VERSION.SDK_INT > 19 ? 3 : 40));
        this.f5803B.setStyle(Paint.Style.STROKE);
        this.f5803B.setAntiAlias(true);
        this.f5803B.setColor(this.f5805D);
        RectF rectF3 = this.f5831z;
        float fWidth2 = rectF3.left + (rectF3.width() / 2.0f);
        RectF rectF4 = this.f5831z;
        canvas.drawCircle(fWidth2, rectF4.top + (rectF4.height() / 2.0f), ((this.f5831z.width() / 2.0f) + (r3 / 2)) - (r0 / 8), this.f5803B);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        m6122c(canvas);
        m6120a(canvas);
        m6121b(canvas);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        setMeasuredDimension(this.f5809d, this.f5810e);
    }

    @Override // android.view.View
    public void setBackgroundColor(int i) {
        super.setBackgroundColor(i);
        this.f5805D = i;
    }

    public void setBitmap(Bitmap bitmap) {
        Bitmap bitmap2 = this.f5808c;
        if (bitmap2 != null && !bitmap2.isRecycled()) {
            this.f5808c.recycle();
        }
        this.f5808c = bitmap;
    }

    /* JADX INFO: renamed from: a */
    float m6123a(float f) {
        if (this.f5807b == null) {
            this.f5807b = getResources().getDisplayMetrics();
        }
        return TypedValue.applyDimension(1, f, this.f5807b);
    }

    /* JADX INFO: renamed from: a */
    public void m6124a(Bitmap bitmap, int i, int i2, int i3, int i4, int i5) {
        int left = getLeft();
        int top = getTop();
        this.f5808c = bitmap;
        this.f5809d = i;
        this.f5810e = i2;
        this.f5813h = i3;
        int i6 = i3 * 8;
        int i7 = i - i6;
        this.f5811f = i7;
        int i8 = i2 - i6;
        this.f5812g = i8;
        this.f5818m = ((i - i7) / 2) + left;
        this.f5819n = ((i2 - i8) / 2) + top;
        this.f5831z = new RectF(this.f5818m, this.f5819n, r6 + this.f5811f, r8 + this.f5812g);
        this.f5804C.reset();
        this.f5804C.addRoundRect(this.f5831z, this.f5818m + (this.f5811f / 2), this.f5819n + (this.f5812g / 2), Path.Direction.CCW);
        int i9 = this.f5809d;
        int i10 = i9 / 2;
        int i11 = this.f5813h;
        this.f5817l = i10 - i11;
        this.f5829x = i5;
        this.f5830y = i4;
        this.f5815j = i10 + left;
        int i12 = this.f5810e;
        this.f5816k = (i12 / 2) + top;
        this.f5826u = 270;
        this.f5828w = 270;
        this.f5814i = i11;
        int i13 = (i11 - i11) / 2;
        int i14 = (left + i11) - i13;
        this.f5820o = i14;
        int i15 = (top + i11) - i13;
        this.f5821p = i15;
        int i16 = i11 * 2;
        int i17 = i13 * 2;
        int i18 = (i9 - i16) + i17;
        this.f5824s = i18;
        int i19 = (i12 - i16) + i17;
        this.f5825t = i19;
        this.f5822q = i14 + i18;
        this.f5823r = i15 + i19;
        this.f5802A = new RectF(this.f5820o, this.f5821p, this.f5822q, this.f5823r);
    }

    /* JADX INFO: renamed from: a */
    private void m6120a(Canvas canvas) {
        this.f5803B.reset();
        this.f5803B.setStrokeWidth(this.f5813h);
        this.f5803B.setStyle(Paint.Style.STROKE);
        this.f5803B.setAntiAlias(true);
        this.f5803B.setColor(this.f5830y);
        canvas.drawCircle(this.f5815j, this.f5816k, this.f5817l, this.f5803B);
    }
}
