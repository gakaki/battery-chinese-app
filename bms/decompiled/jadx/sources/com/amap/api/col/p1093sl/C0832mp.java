package com.amap.api.col.p1093sl;

import android.util.Base64;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.net.NetWork;
import java.nio.charset.StandardCharsets;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mp */
/* JADX INFO: compiled from: CollectionUploader.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0832mp {
    /* JADX INFO: renamed from: a */
    public static boolean m3377a(byte[] bArr) {
        if (bArr == null) {
            return false;
        }
        try {
            C0866nw c0866nw = new C0866nw();
            c0866nw.f2643b.put(NetWork.CONTENT_TYPE, "application/octet-stream");
            c0866nw.f2643b.put("aps_c_src", Base64.encodeToString(C0866nw.m3593a().getBytes(), 2));
            c0866nw.f2643b.put("aps_c_key", Base64.encodeToString(C0866nw.m3594b().getBytes(), 2));
            c0866nw.f2645d = bArr;
            if (C0823mg.f2511a) {
                c0866nw.f2642a = "http://cgicol.amap.com/collection/collectData?src=baseCol&ver=v74&";
            } else {
                c0866nw.f2642a = (C0823mg.f2512b ? DeviceInfo.HTTPS_PROTOCOL : DeviceInfo.HTTP_PROTOCOL).concat("cgicol.amap.com/collection/collectData?src=baseCol&ver=v74&");
            }
            C0867nx c0867nxMo3595a = C0854nk.m3532b().mo3595a(c0866nw);
            byte[] bArr2 = (c0867nxMo3595a == null || c0867nxMo3595a.f2647a != 200) ? null : c0867nxMo3595a.f2649c;
            if (bArr2 != null) {
                return AbsoluteConst.TRUE.equals(new String(bArr2, StandardCharsets.UTF_8));
            }
            return false;
        } catch (Exception e) {
            C0865nv.m3591a(e);
            return false;
        }
    }
}
