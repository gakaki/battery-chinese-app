package com.github.johnkil.print;

import android.content.res.ColorStateList;
import android.graphics.Typeface;

/* JADX INFO: loaded from: classes.dex */
interface IPrint {
    ColorStateList getIconColor();

    Typeface getIconFont();

    int getIconSize();

    CharSequence getIconText();

    void setIconColor(int i);

    void setIconColor(ColorStateList colorStateList);

    void setIconFont(Typeface typeface);

    void setIconFont(String str);

    void setIconSize(int i);

    void setIconSize(int i, float f);

    void setIconText(int i);

    void setIconText(CharSequence charSequence);
}
