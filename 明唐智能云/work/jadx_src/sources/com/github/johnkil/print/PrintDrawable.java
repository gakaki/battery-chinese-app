package com.github.johnkil.print;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.util.TypedValue;

/* JADX INFO: loaded from: classes.dex */
public class PrintDrawable extends Drawable implements IPrint {
    private final Context mContext;
    private int mCurIconColor;
    private ColorStateList mIconColor;
    private Typeface mIconFont;
    private int mIconSize;
    private CharSequence mIconText;
    private final Paint mPaint;
    private final Path mPath;
    private final RectF mPathBounds;

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return true;
    }

    public static class Builder {
        private final Context context;
        private ColorStateList iconColor;
        private Typeface iconFont;
        private int iconSize;
        private CharSequence iconText;

        public Builder(Context context) {
            this.context = context;
        }

        public Builder iconText(int i) {
            return iconText(this.context.getString(i));
        }

        public Builder iconText(CharSequence charSequence) {
            this.iconText = charSequence;
            return this;
        }

        public Builder iconColor(int i) {
            return iconColor(this.context.getResources().getColorStateList(i));
        }

        public Builder iconColor(ColorStateList colorStateList) {
            if (colorStateList == null) {
                throw new IllegalArgumentException("Color must not be null.");
            }
            this.iconColor = colorStateList;
            return this;
        }

        public Builder iconFont(String str) {
            return iconFont(TypefaceManager.load(this.context.getAssets(), str));
        }

        public Builder iconFont(Typeface typeface) {
            if (typeface == null) {
                throw new IllegalArgumentException("Font must not be null.");
            }
            this.iconFont = typeface;
            return this;
        }

        public Builder iconSize(int i) {
            this.iconSize = this.context.getResources().getDimensionPixelSize(i);
            return this;
        }

        public Builder iconSize(int i, float f) {
            this.iconSize = (int) TypedValue.applyDimension(i, f, this.context.getResources().getDisplayMetrics());
            return this;
        }

        public PrintDrawable build() {
            if (this.iconFont == null) {
                PrintConfig printConfig = PrintConfig.get();
                if (printConfig.isFontSet()) {
                    this.iconFont = printConfig.getFont();
                } else {
                    Log.w("Print", "The iconic font is not set.");
                }
            }
            return new PrintDrawable(this.context, this.iconText, this.iconColor, this.iconFont, this.iconSize);
        }
    }

    private PrintDrawable(Context context, CharSequence charSequence, ColorStateList colorStateList, Typeface typeface, int i) {
        this.mContext = context;
        Paint paint = new Paint();
        this.mPaint = paint;
        paint.setFlags(paint.getFlags() | 1 | 128);
        this.mPath = new Path();
        this.mPathBounds = new RectF();
        this.mIconText = charSequence;
        this.mIconColor = colorStateList;
        this.mIconFont = typeface;
        this.mIconSize = i;
        this.mPaint.setTextSize(i);
        this.mPaint.setTypeface(this.mIconFont);
        updateIconColors();
    }

    @Override // com.github.johnkil.print.IPrint
    public void setIconText(int i) {
        setIconText(this.mContext.getText(i));
    }

    @Override // com.github.johnkil.print.IPrint
    public void setIconText(CharSequence charSequence) {
        this.mIconText = charSequence;
        invalidateSelf();
    }

    @Override // com.github.johnkil.print.IPrint
    public CharSequence getIconText() {
        return this.mIconText;
    }

    @Override // com.github.johnkil.print.IPrint
    public void setIconColor(int i) {
        setIconColor(this.mContext.getResources().getColorStateList(i));
    }

    @Override // com.github.johnkil.print.IPrint
    public void setIconColor(ColorStateList colorStateList) {
        if (colorStateList == null) {
            throw new IllegalArgumentException("Color must not be null.");
        }
        this.mIconColor = colorStateList;
        updateIconColors();
        invalidateSelf();
    }

    @Override // com.github.johnkil.print.IPrint
    public ColorStateList getIconColor() {
        return this.mIconColor;
    }

    @Override // com.github.johnkil.print.IPrint
    public void setIconFont(String str) {
        setIconFont(TypefaceManager.load(this.mContext.getAssets(), str));
    }

    @Override // com.github.johnkil.print.IPrint
    public void setIconFont(Typeface typeface) {
        if (typeface == null) {
            throw new IllegalArgumentException("Font must not be null.");
        }
        this.mIconFont = typeface;
        this.mPaint.setTypeface(typeface);
        invalidateSelf();
    }

    @Override // com.github.johnkil.print.IPrint
    public Typeface getIconFont() {
        return this.mIconFont;
    }

    @Override // com.github.johnkil.print.IPrint
    public void setIconSize(int i) {
        setIconSize(0, this.mContext.getResources().getDimensionPixelSize(i));
    }

    @Override // com.github.johnkil.print.IPrint
    public void setIconSize(int i, float f) {
        int iApplyDimension = (int) TypedValue.applyDimension(i, f, this.mContext.getResources().getDisplayMetrics());
        this.mIconSize = iApplyDimension;
        this.mPaint.setTextSize(iApplyDimension);
        invalidateSelf();
    }

    @Override // com.github.johnkil.print.IPrint
    public int getIconSize() {
        return this.mIconSize;
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        ColorStateList colorStateList = this.mIconColor;
        if (colorStateList != null && colorStateList.isStateful()) {
            updateIconColors();
            invalidateSelf();
        }
        return super.onStateChange(iArr);
    }

    private void updateIconColors() {
        int colorForState = this.mIconColor.getColorForState(getState(), 0);
        if (colorForState != this.mCurIconColor) {
            this.mCurIconColor = colorForState;
            this.mPaint.setColor(colorForState);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.mIconSize;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.mIconSize;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (this.mIconText != null) {
            Rect bounds = getBounds();
            this.mPaint.getTextPath(this.mIconText.toString(), 0, this.mIconText.length(), 0.0f, bounds.height(), this.mPath);
            this.mPath.computeBounds(this.mPathBounds, true);
            offsetIcon(bounds);
            this.mPath.close();
            canvas.drawPath(this.mPath, this.mPaint);
        }
    }

    private void offsetIcon(Rect rect) {
        this.mPath.offset((rect.centerX() - (this.mPathBounds.width() / 2.0f)) - this.mPathBounds.left, (rect.centerY() - (this.mPathBounds.height() / 2.0f)) - this.mPathBounds.top);
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.mPaint.setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.mPaint.setColorFilter(colorFilter);
    }
}
