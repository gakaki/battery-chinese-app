package io.dcloud.p044f;

import android.content.Context;
import io.dcloud.common.DHInterface.IConfusionMgr;
import io.dcloud.common.DHInterface.INativeAppInfo;

/* JADX INFO: renamed from: io.dcloud.f.a */
/* JADX INFO: loaded from: classes.dex */
public class C2084a {

    /* JADX INFO: renamed from: a */
    private static IConfusionMgr f5585a;

    /* JADX INFO: renamed from: a */
    public static void m5879a(INativeAppInfo iNativeAppInfo) {
        if (iNativeAppInfo != null) {
            f5585a = iNativeAppInfo.getCofusionMgr();
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m5882b(String str, boolean z, int i) {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.encodeString(str, z, i);
        }
        return null;
    }

    /* JADX INFO: renamed from: c */
    public static String m5883c() {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.getSK();
        }
        return null;
    }

    /* JADX INFO: renamed from: d */
    public static String m5884d() {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.getSPK();
        }
        return null;
    }

    /* JADX INFO: renamed from: e */
    public static String m5885e() {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.getSQK();
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public static String m5878a(String str, boolean z, int i) {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.decodeString(str, z, i);
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    public static String m5881b(String str) {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.decryptStr(str);
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public static String m5876a(Context context, byte[] bArr) {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.handleEncryption(context, bArr);
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    public static String m5880b() {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.getSIV();
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public static String m5877a(String str) {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.decodeString(str);
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public static String m5875a() {
        IConfusionMgr iConfusionMgr = f5585a;
        if (iConfusionMgr != null) {
            return iConfusionMgr.getS5DS();
        }
        return null;
    }
}
