package com.amap.api.col.p0003l;

import android.util.Base64;
import anetwork.channel.util.RequestConstant;
import com.alibaba.sdk.android.oss.common.OSSConstants;
import java.nio.charset.StandardCharsets;

/* JADX INFO: compiled from: CollectionUploader.java */
/* JADX INFO: loaded from: classes.dex */
public final class jp {
    public static boolean a(byte[] bArr) {
        if (bArr == null) {
            return false;
        }
        byte[] bArr2 = null;
        try {
            kw kwVar = new kw();
            kwVar.b.put("Content-Type", OSSConstants.DEFAULT_OBJECT_CONTENT_TYPE);
            kwVar.b.put("aps_c_src", Base64.encodeToString(kw.a().getBytes(), 2));
            kwVar.b.put("aps_c_key", Base64.encodeToString(kw.b().getBytes(), 2));
            kwVar.d = bArr;
            if (jg.a) {
                kwVar.a = "http://cgicol.amap.com/collection/collectData?src=baseCol&ver=v74&";
            } else {
                kwVar.a = (jg.b ? "https://" : "http://") + "cgicol.amap.com/collection/collectData?src=baseCol&ver=v74&";
            }
            kx kxVarA = kk.b().a(kwVar);
            if (kxVarA != null && kxVarA.a == 200) {
                bArr2 = kxVarA.c;
            }
            if (bArr2 != null) {
                return RequestConstant.TRUE.equals(new String(bArr2, StandardCharsets.UTF_8));
            }
            return false;
        } catch (Exception e) {
            kv.a(e);
            return false;
        }
    }
}
