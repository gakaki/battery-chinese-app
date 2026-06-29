package com.alibaba.sdk.android.feedback.util.a;

import android.text.TextUtils;
import com.alibaba.sdk.android.feedback.util.IWxCallback;
import com.alibaba.sdk.android.feedback.xblink.f.a.e;
import com.huawei.hms.framework.common.ContainerUtils;
import java.io.ByteArrayOutputStream;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class b extends a {
    private ByteArrayOutputStream c;
    private float d;
    private boolean e;

    public b(String str) {
        super(null, str);
        this.c = new ByteArrayOutputStream();
        this.d = 0.0f;
    }

    public b(Map map, IWxCallback iWxCallback, String str) {
        super(iWxCallback, a(str, map));
        this.c = new ByteArrayOutputStream();
        this.d = 0.0f;
    }

    private static String a(String str, Map map) {
        StringBuilder sb = new StringBuilder();
        String str2 = "";
        if (map != null) {
            boolean z = true;
            for (Map.Entry entry : map.entrySet()) {
                String str3 = (String) entry.getValue();
                if (!TextUtils.isEmpty(str3)) {
                    if ("deviceId".equals(entry.getKey())) {
                        str2 = (String) entry.getValue();
                    } else {
                        if (!z) {
                            sb.append("&");
                        }
                        z = false;
                        sb.append((String) entry.getKey());
                        sb.append(ContainerUtils.KEY_VALUE_DELIMITER);
                        sb.append(str3);
                    }
                }
            }
        }
        StringBuilder sb2 = new StringBuilder(str);
        try {
            StringBuilder sb3 = new StringBuilder(sb);
            sb3.append("&");
            sb3.append("deviceId");
            sb3.append(ContainerUtils.KEY_VALUE_DELIMITER);
            sb3.append(URLEncoder.encode(str2, "UTF-8"));
            String strA = e.a(sb + "&deviceId" + ContainerUtils.KEY_VALUE_DELIMITER + str2);
            if (!TextUtils.isEmpty(sb3.toString())) {
                sb2.append("?");
                sb2.append((CharSequence) sb3);
                if (!TextUtils.isEmpty(strA)) {
                    sb2.append("&");
                    sb2.append("sign");
                    sb2.append(ContainerUtils.KEY_VALUE_DELIMITER);
                    sb2.append(strA);
                }
            }
        } catch (UnsupportedEncodingException e) {
            e.printStackTrace();
        }
        return sb2.toString();
    }

    @Override // com.alibaba.sdk.android.feedback.util.a.a
    public byte[] a() {
        return b();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:108:0x0154 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:113:0x010e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:121:0x011c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:123:0x015b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:126:0x0115 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x0162 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:138:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:76:0x0122 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:77:0x0123  */
    /* JADX WARN: Type inference failed for: r3v12 */
    /* JADX WARN: Type inference failed for: r3v13 */
    /* JADX WARN: Type inference failed for: r3v18 */
    /* JADX WARN: Type inference failed for: r3v3, types: [byte[]] */
    /* JADX WARN: Type inference failed for: r3v7 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public byte[] b() throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 358
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.sdk.android.feedback.util.a.b.b():byte[]");
    }
}
