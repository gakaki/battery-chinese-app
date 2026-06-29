package com.ali.telescope.base.plugin;

import android.app.Activity;

/* JADX INFO: loaded from: classes.dex */
public interface INameConverter {
    public static final INameConverter DEFAULT_CONVERTR = new INameConverter() { // from class: com.ali.telescope.base.plugin.INameConverter.1
        @Override // com.ali.telescope.base.plugin.INameConverter
        public String convert(Activity activity) {
            return activity == null ? "" : activity.getClass().getName();
        }
    };

    String convert(Activity activity);
}
