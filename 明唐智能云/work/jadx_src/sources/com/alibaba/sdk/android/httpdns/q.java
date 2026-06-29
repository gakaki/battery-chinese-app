package com.alibaba.sdk.android.httpdns;

import android.content.Context;
import com.huawei.hms.framework.common.ContainerUtils;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
class q implements Callable<String[]> {
    private static Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private s f230a;
    private int d;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    private long f231d;
    private String[] e;
    private Map<String, String> extra;
    private String hostName;
    private boolean j;
    private String k;
    private String l;
    private static d hostManager = d.a();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final Object f229a = new Object();

    q(String str, s sVar) {
        this.d = 1;
        this.k = null;
        this.e = f.f213c;
        this.j = false;
        this.l = null;
        this.extra = new HashMap();
        this.f231d = 0L;
        this.hostName = str;
        this.f230a = sVar;
    }

    q(String str, s sVar, Map<String, String> map, String str2) {
        this.d = 1;
        this.k = null;
        this.e = f.f213c;
        this.j = false;
        this.l = null;
        HashMap map2 = new HashMap();
        this.extra = map2;
        this.f231d = 0L;
        this.hostName = str;
        this.f230a = sVar;
        this.l = str2;
        map2.putAll(map);
    }

    private boolean d(String str) {
        return str.matches("[a-zA-Z0-9\\-_]+");
    }

    private boolean e(String str) {
        return str.matches("[a-zA-Z0-9\\-_=]+");
    }

    private String getExtra() {
        boolean z;
        StringBuilder sb = new StringBuilder();
        Map<String, String> map = this.extra;
        boolean z2 = true;
        if (map != null) {
            z = true;
            for (Map.Entry<String, String> entry : map.entrySet()) {
                sb.append("&sdns-");
                sb.append(entry.getKey());
                sb.append(ContainerUtils.KEY_VALUE_DELIMITER);
                sb.append(URLEncoder.encode(entry.getValue(), "UTF-8"));
                if (!d(entry.getKey())) {
                    i.f("设置自定义参数失败，自定义key不合法：" + entry.getKey());
                    z2 = false;
                }
                if (!e(entry.getValue())) {
                    i.f("设置自定义参数失败，自定义value不合法：" + entry.getValue());
                    z = false;
                }
            }
        } else {
            z = true;
        }
        if (z2 && z) {
            String string = sb.toString();
            if (string.getBytes("UTF-8").length <= 1000) {
                return string;
            }
            i.f("设置自定义参数失败，自定义参数过长");
        }
        return "";
    }

    static void setContext(Context context) {
        a = context;
    }

    public void a(int i) {
        if (i >= 0) {
            this.d = i;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:82:0x03ef A[Catch: all -> 0x041e, TryCatch #6 {all -> 0x041e, blocks: (B:80:0x03e1, B:82:0x03ef, B:83:0x03f8), top: B:114:0x03e1 }] */
    /* JADX WARN: Removed duplicated region for block: B:83:0x03f8 A[Catch: all -> 0x041e, TRY_LEAVE, TryCatch #6 {all -> 0x041e, blocks: (B:80:0x03e1, B:82:0x03ef, B:83:0x03f8), top: B:114:0x03e1 }] */
    /* JADX WARN: Removed duplicated region for block: B:85:0x0400  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x0405 A[Catch: IOException -> 0x0409, TRY_ENTER, TryCatch #0 {IOException -> 0x0409, blocks: (B:66:0x03bc, B:68:0x03c1, B:87:0x0405, B:91:0x040d), top: B:108:0x0046 }] */
    /* JADX WARN: Removed duplicated region for block: B:91:0x040d A[Catch: IOException -> 0x0409, TRY_LEAVE, TryCatch #0 {IOException -> 0x0409, blocks: (B:66:0x03bc, B:68:0x03c1, B:87:0x0405, B:91:0x040d), top: B:108:0x0046 }] */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r3v48 */
    /* JADX WARN: Type inference failed for: r3v69 */
    /* JADX WARN: Type inference failed for: r3v70 */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r4v4 */
    /* JADX WARN: Type inference failed for: r4v5 */
    /* JADX WARN: Type inference failed for: r4v7 */
    @Override // java.util.concurrent.Callable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.String[] call() {
        /*
            Method dump skipped, instruction units count: 1078
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.sdk.android.httpdns.q.call():java.lang.String[]");
    }
}
