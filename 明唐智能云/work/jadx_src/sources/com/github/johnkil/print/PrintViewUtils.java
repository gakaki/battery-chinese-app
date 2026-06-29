package com.github.johnkil.print;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import com.github.johnkil.print.PrintDrawable;

/* JADX INFO: loaded from: classes.dex */
class PrintViewUtils {
    static PrintDrawable initIcon(Context context, AttributeSet attributeSet, boolean z) {
        PrintDrawable.Builder builder = new PrintDrawable.Builder(context);
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.PrintView);
            if (typedArrayObtainStyledAttributes.hasValue(R.styleable.PrintView_iconText)) {
                builder.iconText(typedArrayObtainStyledAttributes.getString(R.styleable.PrintView_iconText));
            }
            if (!z && typedArrayObtainStyledAttributes.hasValue(R.styleable.PrintView_iconFont)) {
                builder.iconFont(TypefaceManager.load(context.getAssets(), typedArrayObtainStyledAttributes.getString(R.styleable.PrintView_iconFont)));
            }
            if (typedArrayObtainStyledAttributes.hasValue(R.styleable.PrintView_iconColor)) {
                builder.iconColor(typedArrayObtainStyledAttributes.getColorStateList(R.styleable.PrintView_iconColor));
            }
            builder.iconSize(0, typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.PrintView_iconSize, 0));
            typedArrayObtainStyledAttributes.recycle();
        }
        return builder.build();
    }

    private PrintViewUtils() {
    }
}
