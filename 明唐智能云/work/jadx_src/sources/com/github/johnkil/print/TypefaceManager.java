package com.github.johnkil.print;

import android.content.res.AssetManager;
import android.graphics.Typeface;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
class TypefaceManager {
    private static final HashMap<String, Typeface> sTypefaces = new HashMap<>();

    static Typeface load(AssetManager assetManager, String str) {
        Typeface typefaceCreateFromAsset;
        synchronized (sTypefaces) {
            if (sTypefaces.containsKey(str)) {
                typefaceCreateFromAsset = sTypefaces.get(str);
            } else {
                typefaceCreateFromAsset = Typeface.createFromAsset(assetManager, str);
                sTypefaces.put(str, typefaceCreateFromAsset);
            }
        }
        return typefaceCreateFromAsset;
    }

    private TypefaceManager() {
    }
}
