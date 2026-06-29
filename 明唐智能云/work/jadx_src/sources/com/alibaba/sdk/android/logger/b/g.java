package com.alibaba.sdk.android.logger.b;

import com.taobao.accs.AccsClientConfig;

/* JADX INFO: loaded from: classes.dex */
public class g {
    private String a;

    public g(String str) {
        this.a = str;
        if (str == null) {
            this.a = AccsClientConfig.DEFAULT_CONFIGTAG;
        }
    }

    public String a(Object obj) {
        String simpleName;
        if (obj == null) {
            simpleName = "";
        } else if (obj instanceof Class) {
            simpleName = ((Class) obj).getSimpleName();
        } else if (obj instanceof String) {
            simpleName = (String) obj;
        } else {
            simpleName = obj.getClass().getSimpleName() + "@" + obj.hashCode();
        }
        return this.a + "_" + simpleName;
    }
}
