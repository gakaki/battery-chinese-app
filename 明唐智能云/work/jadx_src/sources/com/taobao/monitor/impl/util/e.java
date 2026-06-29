package com.taobao.monitor.impl.util;

/* JADX INFO: compiled from: SafeUtils.java */
/* JADX INFO: loaded from: classes2.dex */
public class e {
    public static String a(Object obj, String str) {
        if (obj instanceof String) {
            return (String) obj;
        }
        return obj != null ? obj.toString() : str;
    }
}
