package com.xtao.barcodescan.view;

import OooO.OooO;
import OooO0o.OooO0O0;
import OooO0o.OooO0OO;
import OooO0oo.AbstractC0170OooO0O0;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.WindowManager;
import com.xtao.barcodescan.R;
import io.dcloud.common.util.TitleNViewUtil;
import java.util.Random;

/* JADX INFO: loaded from: classes2.dex */
public final class ViewfinderView extends View {

    /* JADX INFO: renamed from: OooO, reason: collision with root package name */
    public String f596OooO;

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final Paint f597OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public final Paint f598OooO0O0;

    /* JADX INFO: renamed from: OooO0OO, reason: collision with root package name */
    public final Paint f599OooO0OO;

    /* JADX INFO: renamed from: OooO0Oo, reason: collision with root package name */
    public final Paint f600OooO0Oo;

    /* JADX INFO: renamed from: OooO0o, reason: collision with root package name */
    public int f601OooO0o;

    /* JADX INFO: renamed from: OooO0o0, reason: collision with root package name */
    public int f602OooO0o0;

    /* JADX INFO: renamed from: OooO0oO, reason: collision with root package name */
    public Rect f603OooO0oO;

    /* JADX INFO: renamed from: OooO0oo, reason: collision with root package name */
    public String f604OooO0oo;
    public int OooOO0;
    public int OooOO0O;
    public final int OooOO0o;
    public final int OooOOO;
    public int OooOOO0;
    public final int OooOOOO;
    public int OooOOOo;
    public OooO0O0 OooOOo;
    public int OooOOo0;
    public OooO0OO OooOOoo;
    public final boolean OooOo0;
    public ValueAnimator OooOo00;

    public ViewfinderView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f596OooO = TitleNViewUtil.TRANSPARENT_BUTTON_TEXT_COLOR;
        this.OooOO0 = 13;
        this.OooOO0O = 0;
        this.OooOOo = OooO0O0.Line;
        this.OooOo0 = true;
        this.f597OooO00o = new Paint(1);
        Paint paint = new Paint(1);
        Paint paint2 = new Paint(1);
        this.f598OooO0O0 = paint2;
        Paint paint3 = new Paint(1);
        Paint paint4 = new Paint(1);
        this.f599OooO0OO = paint4;
        Paint paint5 = new Paint(1);
        this.f600OooO0Oo = paint5;
        Resources resources = getResources();
        this.f602OooO0o0 = resources.getColor(R.color.mn_scan_viewfinder_mask);
        this.f601OooO0o = resources.getColor(R.color.mn_scan_viewfinder_laser);
        this.f604OooO0oo = "扫二维码/条形码";
        paint2.setColor(-1);
        paint2.setTextSize((int) ((this.OooOO0 * getContext().getResources().getDisplayMetrics().scaledDensity) + 0.5f));
        Paint.Align align = Paint.Align.CENTER;
        paint2.setTextAlign(align);
        paint3.setColor(this.f601OooO0o);
        paint3.setTextAlign(align);
        paint4.setColor(this.f601OooO0o);
        paint5.setColor(this.f601OooO0o);
        paint.setColor(this.f601OooO0o);
        this.OooOO0o = AbstractC0170OooO0O0.OooO00o(getContext(), 4.0f);
        this.OooOOO0 = AbstractC0170OooO0O0.OooO00o(getContext(), 4.0f);
        this.OooOOO = AbstractC0170OooO0O0.OooO00o(getContext(), 2.0f);
        this.OooOOOO = AbstractC0170OooO0O0.OooO00o(getContext(), 14.0f);
        this.OooOOOo = 24;
        try {
            ((WindowManager) getContext().getSystemService("window")).getDefaultDisplay().getMetrics(new DisplayMetrics());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public final void OooO00o() {
        ValueAnimator valueAnimator = this.OooOo00;
        if (valueAnimator != null) {
            valueAnimator.removeAllUpdateListeners();
            this.OooOo00.cancel();
            this.OooOo00.end();
            this.OooOo00 = null;
        }
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        Canvas canvas2;
        int width = canvas.getWidth();
        int height = canvas.getHeight();
        int iOooO00o = AbstractC0170OooO0O0.OooO00o(getContext(), 20.0f);
        float f = width;
        OooO0OO oooO0OO = this.OooOOoo;
        if (oooO0OO.OooOOo0 > 0.9d) {
            oooO0OO.OooOOo0 = 0.9f;
        }
        if (oooO0OO.OooOOo0 < 0.5d) {
            oooO0OO.OooOOo0 = 0.5f;
        }
        int i = (int) (oooO0OO.OooOOo0 * f);
        if (oooO0OO != null && oooO0OO.OooOOOO) {
            i = (width * 9) / 10;
        }
        int i2 = (width - i) / 2;
        int i3 = (height - i) / 2;
        Rect rect = new Rect(i2, i3, i2 + i, i + i3);
        this.f603OooO0oO = rect;
        int i4 = rect.right;
        int i5 = i4 - rect.left;
        int i6 = (height - i5) / 2;
        rect.top = i6;
        rect.bottom = i6 + i5;
        int i7 = (width - i5) / 2;
        rect.left = i7;
        rect.right = (i4 - i7) + i7;
        this.f599OooO0OO.setShader(null);
        int i8 = this.OooOOOO;
        int i9 = this.OooOOO;
        OooO0OO oooO0OO2 = this.OooOOoo;
        if (oooO0OO2 == null || !oooO0OO2.OooOOOO) {
            this.OooOOO0 = AbstractC0170OooO0O0.OooO00o(getContext(), 2.0f);
            this.f597OooO00o.setColor(this.f602OooO0o0);
            canvas.drawRect(0.0f, 0.0f, f, this.f603OooO0oO.top, this.f597OooO00o);
            Rect rect2 = this.f603OooO0oO;
            canvas.drawRect(0.0f, rect2.top, rect2.left, rect2.bottom + 1, this.f597OooO00o);
            Rect rect3 = this.f603OooO0oO;
            canvas.drawRect(rect3.right + 1, rect3.top, f, rect3.bottom + 1, this.f597OooO00o);
            canvas.drawRect(0.0f, this.f603OooO0oO.bottom + 1, f, height, this.f597OooO00o);
            Rect rect4 = this.f603OooO0oO;
            canvas.drawRect(rect4.left, rect4.top, r2 + i9, r1 + i8, this.f599OooO0OO);
            Rect rect5 = this.f603OooO0oO;
            canvas.drawRect(rect5.left, rect5.top, r2 + i8, r1 + i9, this.f599OooO0OO);
            Rect rect6 = this.f603OooO0oO;
            int i10 = rect6.right;
            canvas.drawRect(i10 - i9, rect6.top, i10 + 1, r1 + i8, this.f599OooO0OO);
            Rect rect7 = this.f603OooO0oO;
            int i11 = rect7.right;
            canvas.drawRect(i11 - i8, rect7.top, i11 + 1, r1 + i9, this.f599OooO0OO);
            Rect rect8 = this.f603OooO0oO;
            int i12 = rect8.left;
            int i13 = rect8.bottom;
            canvas.drawRect(i12, i13 - i8, i12 + i9, i13 + 1, this.f599OooO0OO);
            Rect rect9 = this.f603OooO0oO;
            int i14 = rect9.left;
            int i15 = rect9.bottom;
            canvas.drawRect(i14, i15 - i9, i14 + i8, i15 + 1, this.f599OooO0OO);
            Rect rect10 = this.f603OooO0oO;
            int i16 = rect10.right;
            int i17 = rect10.bottom;
            canvas.drawRect(i16 - i9, i17 - i8, i16 + 1, i17 + 1, this.f599OooO0OO);
            Rect rect11 = this.f603OooO0oO;
            int i18 = rect11.right;
            int i19 = rect11.bottom;
            canvas2 = canvas;
            canvas2.drawRect(i18 - i8, i19 - i9, i18 + 1, i19 + 1, this.f599OooO0OO);
        } else {
            this.f597OooO00o.setColor(0);
            canvas.drawRect(0.0f, 0.0f, f, height, this.f597OooO00o);
            this.OooOOO0 = AbstractC0170OooO0O0.OooO00o(getContext(), 4.0f);
            canvas2 = canvas;
        }
        String str = this.f604OooO0oo;
        int i20 = this.f603OooO0oO.bottom + iOooO00o;
        this.f598OooO0O0.getTextBounds(str, 0, str.length(), new Rect());
        canvas2.drawText(str, width / 2, r6.height() + i20, this.f598OooO0O0);
        if (this.OooOO0O <= 0) {
            this.OooOO0O = this.f603OooO0oO.top + this.OooOO0o;
        }
        OooO0O0 oooO0O0 = this.OooOOo;
        if (oooO0O0 == OooO0O0.Line) {
            Rect rect12 = this.f603OooO0oO;
            float f2 = rect12.left;
            int i21 = this.OooOO0O;
            this.f599OooO0OO.setShader(new LinearGradient(f2, i21, f2, i21 + this.OooOOO0, Integer.valueOf("01" + Integer.toHexString(this.f601OooO0o).substring(2), 16).intValue(), this.f601OooO0o, Shader.TileMode.MIRROR));
            int i22 = rect12.left;
            int i23 = this.OooOO0o;
            canvas2.drawOval(new RectF(i22 + i23, this.OooOO0O, rect12.right - i23, r7 + this.OooOOO0), this.f600OooO0Oo);
        } else if (oooO0O0 == OooO0O0.Grid) {
            Rect rect13 = this.f603OooO0oO;
            int i24 = this.OooOOo0;
            int i25 = i24 % 2;
            this.OooOOo0 = i24 + 1;
            if (i25 == 0) {
                if (this.OooOOOo <= 0) {
                    this.OooOOOo = 30;
                }
                int i26 = (rect13.right - rect13.left) / this.OooOOOo;
                Paint paint = new Paint();
                paint.setAntiAlias(true);
                paint.setStyle(Paint.Style.FILL);
                Random random = new Random();
                for (int i27 = 1; i27 < this.OooOOOo + 1; i27++) {
                    int i28 = (i26 * i27) + rect13.left;
                    for (int i29 = 1; i29 < this.OooOOOo + 1; i29++) {
                        int i30 = (i26 * i29) + rect13.top;
                        int iNextInt = random.nextInt(3);
                        if (iNextInt == 0) {
                            paint.setColor(-1);
                        } else {
                            paint.setColor(iNextInt == 1 ? -7829368 : -16777216);
                        }
                        canvas2.drawCircle(i28, i30, 3.0f, paint);
                    }
                }
            }
        }
        if (this.OooOo00 != null) {
            return;
        }
        Rect rect14 = this.f603OooO0oO;
        ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(rect14.top - 2, rect14.bottom + 2);
        this.OooOo00 = valueAnimatorOfInt;
        valueAnimatorOfInt.setRepeatCount(-1);
        this.OooOo00.setRepeatMode(1);
        this.OooOo00.setDuration(2400L);
        this.OooOo00.addUpdateListener(new OooO(this));
        this.OooOo00.start();
    }

    public void setGridScannerColumn(int i) {
        if (i > 0) {
            this.OooOOOo = i;
        }
    }

    public void setGridScannerHeight(int i) {
    }

    public void setLaserColor(int i) {
        this.f601OooO0o = i;
        this.f599OooO0OO.setColor(i);
        this.f600OooO0Oo.setColor(this.f601OooO0o);
    }

    public void setLaserStyle(OooO0O0 oooO0O0) {
        this.OooOOo = oooO0O0;
    }

    public void setMaskColor(int i) {
        this.f602OooO0o0 = i;
    }

    public void setScanConfig(OooO0OO oooO0OO) {
        this.OooOOoo = oooO0OO;
        String str = oooO0OO.f38OooO0o;
        String str2 = oooO0OO.f40OooO0oO;
        int i = oooO0OO.f41OooO0oo;
        if (TextUtils.isEmpty(str)) {
            str = "";
        }
        this.f604OooO0oo = str;
        if (!TextUtils.isEmpty(str2)) {
            this.f596OooO = str2;
        }
        if (i > 0) {
            this.OooOO0 = i;
        }
        this.f598OooO0O0.setColor(Color.parseColor(this.f596OooO));
        this.f598OooO0O0.setTextSize((int) ((this.OooOO0 * getContext().getResources().getDisplayMetrics().scaledDensity) + 0.5f));
        invalidate();
        if (!TextUtils.isEmpty(this.OooOOoo.f37OooO0Oo)) {
            setLaserColor(Color.parseColor(this.OooOOoo.f37OooO0Oo));
        }
        setLaserStyle(this.OooOOoo.f39OooO0o0);
        this.OooOOoo.getClass();
        if (!TextUtils.isEmpty(null)) {
            this.OooOOoo.getClass();
            setMaskColor(Color.parseColor(null));
        }
        setGridScannerColumn(this.OooOOoo.OooOO0o);
        setGridScannerHeight(this.OooOOoo.OooOOO0);
    }
}
