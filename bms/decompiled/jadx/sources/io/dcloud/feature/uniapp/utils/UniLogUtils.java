package io.dcloud.feature.uniapp.utils;

import com.taobao.weex.utils.WXLogUtils;

/* JADX INFO: loaded from: classes2.dex */
public class UniLogUtils extends WXLogUtils {
    public static final String UNI_PERF_TAG = "uni_perf";
    public static final String UNI_TAG = "uni";

    /* JADX INFO: renamed from: d */
    public static void m6383d(String str) {
        WXLogUtils.m5034d(UNI_TAG, str);
    }

    /* JADX INFO: renamed from: d */
    public static void m6384d(String str, byte[] bArr) {
        WXLogUtils.m5034d(str, new String(bArr));
    }

    /* JADX INFO: renamed from: e */
    public static void m6385e(String str) {
        WXLogUtils.m5038e(UNI_TAG, str);
    }

    /* JADX INFO: renamed from: e */
    public static void m6386e(String str, byte[] bArr) {
        WXLogUtils.m5038e(str, new String(bArr));
    }

    /* JADX INFO: renamed from: i */
    public static void m6387i(String str) {
        WXLogUtils.m5042i(UNI_TAG, str);
    }

    /* JADX INFO: renamed from: i */
    public static void m6388i(String str, byte[] bArr) {
        WXLogUtils.m5042i(str, new String(bArr));
    }

    public static void info(String str) {
        WXLogUtils.m5042i(UNI_TAG, str);
    }

    /* JADX INFO: renamed from: v */
    public static void m6389v(String str) {
        WXLogUtils.m5048v(UNI_TAG, str);
    }

    /* JADX INFO: renamed from: w */
    public static void m6390w(String str) {
        WXLogUtils.m5051w(UNI_TAG, str);
    }

    /* JADX INFO: renamed from: w */
    public static void m6391w(String str, byte[] bArr) {
        WXLogUtils.m5051w(str, new String(bArr));
    }
}
