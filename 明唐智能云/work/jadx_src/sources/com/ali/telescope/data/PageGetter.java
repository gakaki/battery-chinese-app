package com.ali.telescope.data;

import android.app.Activity;
import com.ali.telescope.base.plugin.INameConverter;
import com.ali.telescope.util.h;

/* JADX INFO: loaded from: classes.dex */
public class PageGetter {
    public static String getPageName(Activity activity, INameConverter iNameConverter) {
        if (activity == null || iNameConverter == null) {
            return "";
        }
        String strConvert = iNameConverter.convert(activity);
        return h.isEmpty(strConvert) ? activity.getClass().getName() : strConvert;
    }

    public static String getPageHashCode(Activity activity) {
        return Integer.toHexString(activity.hashCode());
    }
}
