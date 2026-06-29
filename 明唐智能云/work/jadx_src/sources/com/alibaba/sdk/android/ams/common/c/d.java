package com.alibaba.sdk.android.ams.common.c;

import com.alibaba.sdk.android.ams.common.logger.AmsLogger;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class d {
    private static final AmsLogger a = AmsLogger.getLogger("ServiceLoader");
    private static final String b = com.alibaba.sdk.android.push.e.a.c.class.getName();

    public static <T> List<T> a(Class<T> cls, ClassLoader classLoader) {
        String name = cls.getName();
        try {
            ArrayList arrayList = new ArrayList();
            arrayList.add(cls.cast(classLoader.loadClass(b).newInstance()));
            return arrayList;
        } catch (Exception e) {
            throw new IllegalStateException("Fail to load ams-spi-services for " + name, e);
        }
    }
}
