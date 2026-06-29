package com.amap.api.col.p1093sl;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.text.TextUtils;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.URI;
import java.util.List;
import java.util.Locale;

/* JADX INFO: renamed from: com.amap.api.col.3sl.is */
/* JADX INFO: compiled from: ProxyUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0727is {
    /* JADX INFO: renamed from: a */
    public static Proxy m2626a(Context context) {
        try {
            return m2627a(context, new URI("http://restsdk.amap.com"));
        } catch (Throwable th) {
            C0759jx.m2895c(th, "pu", "gp");
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:100:0x0137 A[PHI: r11
      0x0137: PHI (r11v11 java.lang.String) = (r11v6 java.lang.String), (r11v13 java.lang.String) binds: [B:90:0x011e, B:87:0x0117] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:101:0x013a  */
    /* JADX WARN: Removed duplicated region for block: B:124:0x013e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:129:0x00d2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:131:0x00b7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:133:0x0149 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:50:0x00a9 A[PHI: r10 r11
      0x00a9: PHI (r10v11 int) = (r10v10 int), (r10v13 int) binds: [B:48:0x00a6, B:29:0x0074] A[DONT_GENERATE, DONT_INLINE]
      0x00a9: PHI (r11v30 java.lang.String) = (r11v26 java.lang.String), (r11v34 java.lang.String) binds: [B:48:0x00a6, B:29:0x0074] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x00b2  */
    /* JADX WARN: Removed duplicated region for block: B:77:0x00ed A[Catch: all -> 0x0167, TryCatch #2 {all -> 0x0167, blocks: (B:66:0x00c8, B:75:0x00e2, B:77:0x00ed, B:79:0x0101, B:81:0x0107, B:86:0x0113, B:89:0x011a, B:91:0x0120, B:93:0x0126, B:98:0x0132), top: B:126:0x0028 }] */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v15 */
    /* JADX WARN: Type inference failed for: r10v16 */
    /* JADX WARN: Type inference failed for: r10v17 */
    /* JADX WARN: Type inference failed for: r10v18 */
    /* JADX WARN: Type inference failed for: r10v19 */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Type inference failed for: r10v4 */
    /* JADX WARN: Type inference failed for: r10v7, types: [int] */
    /* JADX WARN: Type inference failed for: r10v8 */
    /* JADX WARN: Type inference failed for: r10v9 */
    /* JADX WARN: Type inference failed for: r17v0 */
    /* JADX WARN: Type inference failed for: r17v1 */
    /* JADX WARN: Type inference failed for: r17v10 */
    /* JADX WARN: Type inference failed for: r17v11 */
    /* JADX WARN: Type inference failed for: r17v12 */
    /* JADX WARN: Type inference failed for: r17v13 */
    /* JADX WARN: Type inference failed for: r17v14 */
    /* JADX WARN: Type inference failed for: r17v2 */
    /* JADX WARN: Type inference failed for: r17v3 */
    /* JADX WARN: Type inference failed for: r17v4 */
    /* JADX WARN: Type inference failed for: r17v5 */
    /* JADX WARN: Type inference failed for: r17v6 */
    /* JADX WARN: Type inference failed for: r17v7 */
    /* JADX WARN: Type inference failed for: r17v8 */
    /* JADX WARN: Type inference failed for: r17v9 */
    /* JADX WARN: Type inference failed for: r9v0, types: [android.content.ContentResolver, android.database.Cursor] */
    /* JADX INFO: renamed from: b */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Proxy m2629b(Context context) {
        Cursor cursorQuery;
        ?? r10;
        String strM2535l;
        Throwable th;
        ?? r102;
        int iM2628b;
        boolean z;
        boolean z2;
        if (m2630c(context)) {
            Uri uri = Uri.parse("content://telephony/carriers/preferapn");
            String strM2625a = null;
            boolean z3 = true;
            ?? r17 = 80;
            r17 = 80;
            r17 = 80;
            r17 = 80;
            r17 = 80;
            try {
                try {
                    cursorQuery = context.getContentResolver().query(uri, null, null, null, null);
                } finally {
                }
            } catch (SecurityException e) {
                e = e;
                cursorQuery = null;
                strM2625a = null;
            } catch (Throwable th2) {
                th = th2;
                cursorQuery = null;
                strM2625a = null;
            }
            if (cursorQuery != null) {
                try {
                } catch (SecurityException e2) {
                    e = e2;
                    strM2625a = null;
                    r10 = -1;
                    C0759jx.m2895c(e, "pu", "ghp");
                    strM2535l = C0720il.m2535l(context);
                    if (strM2535l != null) {
                    }
                    if (cursorQuery != null) {
                    }
                    r102 = r17;
                    if (strM2625a != null) {
                    }
                    return null;
                } catch (Throwable th3) {
                    th = th3;
                    strM2625a = null;
                    r10 = -1;
                    C0759jx.m2895c(th, "pu", "gPx1");
                    th.printStackTrace();
                    r102 = r10;
                    if (cursorQuery != null) {
                    }
                    if (strM2625a != null) {
                    }
                    return null;
                }
                if (cursorQuery.moveToFirst()) {
                    String string = cursorQuery.getString(cursorQuery.getColumnIndex("apn"));
                    String lowerCase = string;
                    r10 = uri;
                    if (string != null) {
                        Locale locale = Locale.US;
                        lowerCase = string.toLowerCase(locale);
                        r10 = locale;
                    }
                    try {
                        try {
                        } catch (SecurityException e3) {
                            e = e3;
                            strM2625a = null;
                            C0759jx.m2895c(e, "pu", "ghp");
                            strM2535l = C0720il.m2535l(context);
                            if (strM2535l != null) {
                                String lowerCase2 = strM2535l.toLowerCase(Locale.US);
                                String strM2624a = m2624a();
                                int iM2628b2 = m2628b();
                                if (lowerCase2.indexOf("ctwap") != -1) {
                                    if (TextUtils.isEmpty(strM2624a) || strM2624a.equals("null")) {
                                        z3 = false;
                                    } else {
                                        strM2625a = strM2624a;
                                    }
                                    if (!z3) {
                                        strM2625a = m2625a("QMTAuMC4wLjIwMA==");
                                    }
                                    if (iM2628b2 != -1) {
                                        r17 = iM2628b2;
                                    }
                                } else if (lowerCase2.indexOf("wap") != -1) {
                                    if (TextUtils.isEmpty(strM2624a) || strM2624a.equals("null")) {
                                        z3 = false;
                                    } else {
                                        strM2625a = strM2624a;
                                    }
                                    if (!z3) {
                                        strM2625a = m2625a("QMTAuMC4wLjE3Mg==");
                                    }
                                }
                                return null;
                            }
                            r17 = r10;
                            if (cursorQuery != null) {
                                try {
                                    cursorQuery.close();
                                } catch (Throwable th4) {
                                    th = th4;
                                    r17 = r17;
                                    C0759jx.m2895c(th, "pu", "gPx2");
                                }
                            }
                            r102 = r17;
                            if (strM2625a != null) {
                            }
                            return null;
                        } catch (Throwable th5) {
                            th = th5;
                            strM2625a = null;
                            C0759jx.m2895c(th, "pu", "gPx1");
                            th.printStackTrace();
                            r102 = r10;
                            if (cursorQuery != null) {
                                try {
                                    cursorQuery.close();
                                    r102 = r10;
                                } catch (Throwable th6) {
                                    C0759jx.m2895c(th6, "pu", "gPx2");
                                    r102 = r10;
                                }
                            }
                            if (strM2625a != null) {
                            }
                            return null;
                        }
                    } catch (SecurityException e4) {
                        e = e4;
                        C0759jx.m2895c(e, "pu", "ghp");
                        strM2535l = C0720il.m2535l(context);
                        if (strM2535l != null) {
                        }
                        if (cursorQuery != null) {
                        }
                        r102 = r17;
                        if (strM2625a != null) {
                        }
                        return null;
                    } catch (Throwable th7) {
                        th = th7;
                        C0759jx.m2895c(th, "pu", "gPx1");
                        th.printStackTrace();
                        r102 = r10;
                        if (cursorQuery != null) {
                        }
                        if (strM2625a != null) {
                        }
                        return null;
                    }
                    if (lowerCase == null || !lowerCase.contains("ctwap")) {
                        if (lowerCase == null || !lowerCase.contains("wap")) {
                            strM2625a = null;
                            r17 = -1;
                        } else {
                            String strM2624a2 = m2624a();
                            iM2628b = m2628b();
                            if (TextUtils.isEmpty(strM2624a2) || strM2624a2.equals("null")) {
                                strM2625a = null;
                                z = false;
                            } else {
                                strM2625a = strM2624a2;
                                z = true;
                            }
                            if (!z) {
                                strM2625a = m2625a("QMTAuMC4wLjE3Mg==");
                            }
                            if (iM2628b != -1) {
                                r17 = iM2628b;
                            }
                        }
                        if (cursorQuery != null) {
                            try {
                                cursorQuery.close();
                            } catch (Throwable th8) {
                                th = th8;
                                r17 = r17;
                                C0759jx.m2895c(th, "pu", "gPx2");
                            }
                        }
                        r102 = r17;
                        if (strM2625a != null) {
                            try {
                                if (strM2625a.length() > 0 && r102 != -1) {
                                    return new Proxy(Proxy.Type.HTTP, InetSocketAddress.createUnresolved(strM2625a, r102));
                                }
                            } catch (Throwable th9) {
                                C0756ju.m2870a(th9, "pu", "gp2");
                                th9.printStackTrace();
                            }
                        }
                    } else {
                        String strM2624a3 = m2624a();
                        iM2628b = m2628b();
                        if (TextUtils.isEmpty(strM2624a3) || strM2624a3.equals("null")) {
                            strM2625a = null;
                            z2 = false;
                        } else {
                            strM2625a = strM2624a3;
                            z2 = true;
                        }
                        if (!z2) {
                            strM2625a = m2625a("QMTAuMC4wLjIwMA==");
                        }
                        if (iM2628b != -1) {
                        }
                        if (cursorQuery != null) {
                        }
                        r102 = r17;
                        if (strM2625a != null) {
                        }
                    }
                }
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private static String m2625a(String str) {
        return C0729iu.m2670c(str);
    }

    /* JADX INFO: renamed from: a */
    private static String m2624a() {
        String defaultHost;
        try {
            defaultHost = android.net.Proxy.getDefaultHost();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "pu", "gdh");
            defaultHost = null;
        }
        return defaultHost == null ? "null" : defaultHost;
    }

    /* JADX INFO: renamed from: a */
    private static Proxy m2627a(Context context, URI uri) {
        Proxy proxy;
        if (m2630c(context)) {
            try {
                List<Proxy> listSelect = ProxySelector.getDefault().select(uri);
                if (listSelect == null || listSelect.isEmpty() || (proxy = listSelect.get(0)) == null) {
                    return null;
                }
                if (proxy.type() == Proxy.Type.DIRECT) {
                    return null;
                }
                return proxy;
            } catch (Throwable th) {
                C0759jx.m2895c(th, "pu", "gpsc");
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: c */
    private static boolean m2630c(Context context) {
        return C0720il.m2531j(context) == 0;
    }

    /* JADX INFO: renamed from: b */
    private static int m2628b() {
        try {
            return android.net.Proxy.getDefaultPort();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "pu", "gdp");
            return -1;
        }
    }
}
