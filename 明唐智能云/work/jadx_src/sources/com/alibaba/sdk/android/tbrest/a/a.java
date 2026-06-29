package com.alibaba.sdk.android.tbrest.a;

import com.alibaba.sdk.android.tbrest.utils.LogUtil;
import com.alibaba.sdk.android.tbrest.utils.MD5Utils;
import com.alibaba.sdk.android.tbrest.utils.RC4;
import com.umeng.analytics.pro.bz;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: RestBaseRequestAuthentication.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private String b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private byte[] f280b = null;
    private boolean f;
    private String l;

    public a(String str, String str2, boolean z) {
        this.f = false;
        this.b = null;
        this.l = null;
        this.b = str;
        this.l = str2;
        this.f = z;
    }

    public static String a(byte[] bArr, byte[] bArr2) throws Exception {
        Mac mac = Mac.getInstance("HmacSHA1");
        mac.init(new SecretKeySpec(bArr, mac.getAlgorithm()));
        return MD5Utils.toHexString(mac.doFinal(bArr2));
    }

    public String b(String str) {
        String str2;
        String strA;
        if (this.b == null || (str2 = this.l) == null) {
            LogUtil.e("There is no appkey,please check it!");
            return null;
        }
        if (str == null) {
            return null;
        }
        try {
            if (this.f) {
                strA = a(str2.getBytes(), str.getBytes());
            } else {
                strA = a(a(), str.getBytes());
            }
            return strA;
        } catch (Exception unused) {
            return "";
        }
    }

    private byte[] a() {
        if (this.f280b == null) {
            this.f280b = RC4.rc4(new byte[]{66, 37, 42, -119, 118, -104, -30, 4, -95, bz.m, -26, -12, -75, -102, 71, 23, -3, -120, -1, -57, 42, 99, -16, -101, 103, -74, 93, -114, 112, -26, -24, -24});
        }
        return this.f280b;
    }
}
