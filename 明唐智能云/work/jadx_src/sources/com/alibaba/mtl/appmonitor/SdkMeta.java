package com.alibaba.mtl.appmonitor;

import android.content.Context;
import com.alibaba.mtl.log.d.i;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class SdkMeta {
    public static final String SDK_VERSION = "2.6.4.10_for_bc";
    private static final Map<String, String> d;

    public static Map<String, String> getSDKMetaData() {
        com.alibaba.mtl.log.a.getContext();
        if (!d.containsKey("sdk-version")) {
            d.put("sdk-version", SDK_VERSION);
        }
        return d;
    }

    static {
        HashMap map = new HashMap();
        d = map;
        map.put("sdk-version", SDK_VERSION);
    }

    public static void setExtra(Map<String, String> map) {
        if (map != null) {
            d.putAll(map);
        }
    }

    public static String getString(Context context, String str) {
        if (context == null) {
            return null;
        }
        int identifier = 0;
        try {
            identifier = context.getResources().getIdentifier(str, "string", context.getPackageName());
        } catch (Throwable th) {
            i.a("SdkMeta", "getString Id error", th);
        }
        if (identifier != 0) {
            return context.getString(identifier);
        }
        return null;
    }
}
