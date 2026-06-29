package com.github.johnkil.print;

import android.content.res.AssetManager;
import android.graphics.Typeface;

/* JADX INFO: loaded from: classes.dex */
public class PrintConfig {
    private static PrintConfig sInstance;
    private final Typeface mFont;
    private final boolean mIsFontSet;

    public static void initDefault(AssetManager assetManager, String str) {
        initDefault(TypefaceManager.load(assetManager, str));
    }

    public static void initDefault(Typeface typeface) {
        sInstance = new PrintConfig(typeface);
    }

    static PrintConfig get() {
        if (sInstance == null) {
            sInstance = new PrintConfig();
        }
        return sInstance;
    }

    private PrintConfig() {
        this(null);
    }

    private PrintConfig(Typeface typeface) {
        this.mFont = typeface;
        this.mIsFontSet = typeface != null;
    }

    Typeface getFont() {
        return this.mFont;
    }

    boolean isFontSet() {
        return this.mIsFontSet;
    }
}
