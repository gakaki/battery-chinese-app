package com.scwang.smartrefresh.layout.internal.pathview;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.drawable.Drawable;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class PathsDrawable extends Drawable {
    private boolean mCacheDirty;
    private Bitmap mCachedBitmap;
    protected List<Integer> mColors;
    protected int mOrginHeight;
    protected List<Path> mOrginPaths;
    protected List<String> mOrginSvgs;
    protected int mOrginWidth;
    protected Paint mPaint;
    protected List<Path> mPaths;
    protected static final Region REGION = new Region();
    protected static final Region MAX_CLIP = new Region(Integer.MIN_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MAX_VALUE);
    protected int mWidth = 1;
    protected int mHeight = 1;
    protected int mStartX = 0;
    protected int mStartY = 0;

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    public PathsDrawable() {
        Paint paint = new Paint();
        this.mPaint = paint;
        paint.setColor(-15614977);
        this.mPaint.setStyle(Paint.Style.FILL);
        this.mPaint.setAntiAlias(true);
    }

    protected void onMeasure() {
        Integer num;
        Integer numValueOf;
        Integer numValueOf2;
        List<Path> list = this.mPaths;
        Integer numValueOf3 = null;
        if (list != null) {
            Iterator<Path> it = list.iterator();
            Integer numValueOf4 = null;
            numValueOf = null;
            numValueOf2 = null;
            while (it.hasNext()) {
                REGION.setPath(it.next(), MAX_CLIP);
                Rect bounds = REGION.getBounds();
                numValueOf3 = Integer.valueOf(Math.min(numValueOf3 == null ? bounds.top : numValueOf3.intValue(), bounds.top));
                numValueOf4 = Integer.valueOf(Math.min(numValueOf4 == null ? bounds.left : numValueOf4.intValue(), bounds.left));
                numValueOf = Integer.valueOf(Math.max(numValueOf == null ? bounds.right : numValueOf.intValue(), bounds.right));
                numValueOf2 = Integer.valueOf(Math.max(numValueOf2 == null ? bounds.bottom : numValueOf2.intValue(), bounds.bottom));
            }
            num = numValueOf3;
            numValueOf3 = numValueOf4;
        } else {
            num = null;
            numValueOf = null;
            numValueOf2 = null;
        }
        this.mStartX = numValueOf3 == null ? 0 : numValueOf3.intValue();
        this.mStartY = num == null ? 0 : num.intValue();
        this.mWidth = numValueOf == null ? 0 : numValueOf.intValue() - this.mStartX;
        this.mHeight = numValueOf2 != null ? numValueOf2.intValue() - this.mStartY : 0;
        if (this.mOrginWidth == 0) {
            this.mOrginWidth = this.mWidth;
        }
        if (this.mOrginHeight == 0) {
            this.mOrginHeight = this.mHeight;
        }
        Rect bounds2 = getBounds();
        super.setBounds(bounds2.left, bounds2.top, bounds2.left + this.mWidth, bounds2.top + this.mHeight);
    }

    @Override // android.graphics.drawable.Drawable
    public void setBounds(int i, int i2, int i3, int i4) {
        int i5 = i3 - i;
        int i6 = i4 - i2;
        List<Path> list = this.mOrginPaths;
        if (list != null && list.size() > 0 && (i5 != this.mWidth || i6 != this.mHeight)) {
            this.mPaths = PathParser.transformScale((i5 * 1.0f) / this.mOrginWidth, (i6 * 1.0f) / this.mOrginHeight, this.mOrginPaths, this.mOrginSvgs);
            onMeasure();
        } else {
            super.setBounds(i, i2, i3, i4);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setBounds(Rect rect) {
        setBounds(rect.left, rect.top, rect.right, rect.bottom);
    }

    public void parserPaths(String... strArr) {
        this.mOrginHeight = 0;
        this.mOrginWidth = 0;
        this.mOrginSvgs = new ArrayList();
        ArrayList arrayList = new ArrayList();
        this.mOrginPaths = arrayList;
        this.mPaths = arrayList;
        for (String str : strArr) {
            this.mOrginSvgs.add(str);
            this.mOrginPaths.add(PathParser.createPathFromPathData(str));
        }
        onMeasure();
    }

    public void parserColors(int... iArr) {
        this.mColors = new ArrayList();
        for (int i : iArr) {
            this.mColors.add(Integer.valueOf(i));
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        Rect bounds = getBounds();
        int iWidth = bounds.width();
        int iHeight = bounds.height();
        if (this.mPaint.getAlpha() == 255) {
            canvas.save();
            canvas.translate(bounds.left - this.mStartX, bounds.top - this.mStartY);
            if (this.mPaths != null) {
                for (int i = 0; i < this.mPaths.size(); i++) {
                    List<Integer> list = this.mColors;
                    if (list != null && i < list.size()) {
                        this.mPaint.setColor(this.mColors.get(i).intValue());
                    }
                    canvas.drawPath(this.mPaths.get(i), this.mPaint);
                }
                this.mPaint.setAlpha(255);
            }
            canvas.restore();
            return;
        }
        createCachedBitmapIfNeeded(iWidth, iHeight);
        if (!canReuseCache()) {
            updateCachedBitmap(iWidth, iHeight);
            updateCacheStates();
        }
        canvas.drawBitmap(this.mCachedBitmap, bounds.left, bounds.top, this.mPaint);
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.mPaint.setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.mPaint.setColorFilter(colorFilter);
    }

    public int width() {
        return getBounds().width();
    }

    public int height() {
        return getBounds().height();
    }

    public void setGeometricWidth(int i) {
        Rect bounds = getBounds();
        float fWidth = (i * 1.0f) / bounds.width();
        setBounds((int) (bounds.left * fWidth), (int) (bounds.top * fWidth), (int) (bounds.right * fWidth), (int) (bounds.bottom * fWidth));
    }

    public void setGeometricHeight(int i) {
        Rect bounds = getBounds();
        float fHeight = (i * 1.0f) / bounds.height();
        setBounds((int) (bounds.left * fHeight), (int) (bounds.top * fHeight), (int) (bounds.right * fHeight), (int) (bounds.bottom * fHeight));
    }

    public Paint getPaint() {
        return this.mPaint;
    }

    public void updateCachedBitmap(int i, int i2) {
        this.mCachedBitmap.eraseColor(0);
        drawCachedBitmap(new Canvas(this.mCachedBitmap));
    }

    private void drawCachedBitmap(Canvas canvas) {
        canvas.translate(-this.mStartX, -this.mStartY);
        if (this.mPaths != null) {
            for (int i = 0; i < this.mPaths.size(); i++) {
                List<Integer> list = this.mColors;
                if (list != null && i < list.size()) {
                    this.mPaint.setColor(this.mColors.get(i).intValue());
                }
                canvas.drawPath(this.mPaths.get(i), this.mPaint);
            }
        }
    }

    public void createCachedBitmapIfNeeded(int i, int i2) {
        if (this.mCachedBitmap == null || !canReuseBitmap(i, i2)) {
            this.mCachedBitmap = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
            this.mCacheDirty = true;
        }
    }

    public boolean canReuseBitmap(int i, int i2) {
        return i == this.mCachedBitmap.getWidth() && i2 == this.mCachedBitmap.getHeight();
    }

    public boolean canReuseCache() {
        return !this.mCacheDirty;
    }

    public void updateCacheStates() {
        this.mCacheDirty = false;
    }
}
