package c.t.m.g;

import c.t.m.g.y4;
import io.dcloud.common.util.Md5Utils;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class o4 {
    public static volatile c3 a;
    public static final HashMap<String, String> b = new HashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile y0 f152c = null;

    /* JADX INFO: compiled from: TML */
    public interface a {
        void a(String str);

        void a(byte[] bArr);
    }

    /* JADX INFO: compiled from: TML */
    public interface b {
        void a(int i, Map<String, Object> map);
    }

    /* JADX INFO: compiled from: TML */
    public interface c {
        void a(String str);

        void b(String str);
    }

    public static void a(String str, byte[] bArr, Object obj) {
        HashMap map = new HashMap();
        map.put("tmap-traceid", g5.q());
        b(str, bArr, map, obj);
    }

    public static void b(String str, byte[] bArr, Object obj) {
        HashMap map = new HashMap();
        map.put("tmap-traceid", g5.q());
        a(str, bArr, map, obj);
    }

    public static void a(String str, byte[] bArr, HashMap<String, String> map, Object obj) {
        if (bArr == null) {
            bArr = r3.a;
        }
        a(str, bArr, 1, true, map, obj);
    }

    public static void b(String str, byte[] bArr, HashMap<String, String> map, Object obj) {
        if (bArr == null) {
            bArr = r3.a;
        }
        a(str, bArr, 1, false, map, obj);
    }

    /* JADX WARN: Removed duplicated region for block: B:34:0x0078  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x0081  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static byte[] a(java.lang.String r16, java.lang.Object r17) {
        /*
            r0 = r17
            r1 = 0
            if (r0 == 0) goto Ld
            boolean r2 = r0 instanceof c.t.m.g.o4.c
            if (r2 == 0) goto Ld
            r2 = r0
            c.t.m.g.o4$c r2 = (c.t.m.g.o4.c) r2
            goto Le
        Ld:
            r2 = r1
        Le:
            if (r0 == 0) goto L17
            boolean r3 = r0 instanceof c.t.m.g.o4.a
            if (r3 == 0) goto L17
            r1 = r0
            c.t.m.g.o4$a r1 = (c.t.m.g.o4.a) r1
        L17:
            long r5 = java.lang.System.currentTimeMillis()
            r3 = 0
            byte[] r4 = new byte[r3]
            java.net.URL r0 = new java.net.URL     // Catch: java.lang.Throwable -> L65
            r9 = r16
            r0.<init>(r9)     // Catch: java.lang.Throwable -> L63
            java.net.URLConnection r0 = r0.openConnection()     // Catch: java.lang.Throwable -> L63
            java.net.HttpURLConnection r0 = (java.net.HttpURLConnection) r0     // Catch: java.lang.Throwable -> L63
            r0.connect()     // Catch: java.lang.Throwable -> L63
            java.io.InputStream r10 = r0.getInputStream()     // Catch: java.lang.Throwable -> L63
            byte[] r4 = a(r10)     // Catch: java.lang.Throwable -> L63
            int r10 = r0.getResponseCode()     // Catch: java.lang.Throwable -> L63
            if (r4 == 0) goto L48
            byte[] r11 = r9.getBytes()     // Catch: java.lang.Throwable -> L46
            int r11 = r11.length     // Catch: java.lang.Throwable -> L46
            long r11 = (long) r11     // Catch: java.lang.Throwable -> L46
            int r13 = r4.length     // Catch: java.lang.Throwable -> L46
            long r13 = (long) r13     // Catch: java.lang.Throwable -> L46
            r15 = 1
            goto L4d
        L46:
            r0 = move-exception
            goto L69
        L48:
            r11 = 0
            r13 = 0
            r15 = 0
        L4d:
            if (r1 == 0) goto L52
            r1.a(r4)     // Catch: java.lang.Throwable -> L46
        L52:
            if (r2 == 0) goto L5e
            java.lang.String r3 = new java.lang.String     // Catch: java.lang.Throwable -> L46
            java.lang.String r7 = "UTF-8"
            r3.<init>(r4, r7)     // Catch: java.lang.Throwable -> L46
            r2.b(r3)     // Catch: java.lang.Throwable -> L46
        L5e:
            r0.disconnect()     // Catch: java.lang.Throwable -> L46
            r8 = r15
            goto L8b
        L63:
            r0 = move-exception
            goto L68
        L65:
            r0 = move-exception
            r9 = r16
        L68:
            r10 = 0
        L69:
            byte[] r3 = r9.getBytes()
            int r3 = r3.length
            long r11 = (long) r3
            java.lang.String r3 = "HttpUtil"
            java.lang.String r7 = "getSync error."
            c.t.m.g.u4.a(r3, r7, r0)
            if (r1 == 0) goto L7f
            java.lang.String r3 = r0.toString()
            r1.a(r3)
        L7f:
            if (r2 == 0) goto L88
            java.lang.String r0 = r0.toString()
            r2.a(r0)
        L88:
            r8 = 0
            r13 = 0
        L8b:
            r0 = r4
            r7 = r10
            long r1 = java.lang.System.currentTimeMillis()
            long r1 = r1 - r5
            r4 = 1
            r3 = r9
            r9 = r1
            a(r3, r4, r5, r7, r8, r9, r11, r13)
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.o4.a(java.lang.String, java.lang.Object):byte[]");
    }

    /* JADX WARN: Removed duplicated region for block: B:103:0x0227 A[Catch: all -> 0x022f, TRY_LEAVE, TryCatch #4 {all -> 0x022f, blocks: (B:103:0x0227, B:101:0x0218), top: B:146:0x0218 }] */
    /* JADX WARN: Removed duplicated region for block: B:121:0x025c  */
    /* JADX WARN: Removed duplicated region for block: B:124:0x0271  */
    /* JADX WARN: Removed duplicated region for block: B:129:0x0290  */
    /* JADX WARN: Removed duplicated region for block: B:131:0x02b0  */
    /* JADX WARN: Removed duplicated region for block: B:134:0x02c0  */
    /* JADX WARN: Removed duplicated region for block: B:152:0x0197 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x01b9  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void a(java.lang.String r27, byte[] r28, int r29, boolean r30, java.util.HashMap<java.lang.String, java.lang.String> r31, java.lang.Object r32) {
        /*
            Method dump skipped, instruction units count: 727
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.o4.a(java.lang.String, byte[], int, boolean, java.util.HashMap, java.lang.Object):void");
    }

    public static void a(byte[] bArr, OutputStream outputStream) throws IOException {
        outputStream.write(bArr);
        outputStream.flush();
        outputStream.close();
    }

    public static byte[] a(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(256);
        byte[] bArrA = m3.a().a(512);
        while (true) {
            int i = inputStream.read(bArrA);
            if (i != -1) {
                byteArrayOutputStream.write(bArrA, 0, i);
            } else {
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                byteArrayOutputStream.close();
                inputStream.close();
                m3.a().a(bArrA);
                return byteArray;
            }
        }
    }

    public static String a(String str) {
        if (str == null) {
            return "GBK";
        }
        for (String str2 : str.split(com.alipay.sdk.m.y.j.b)) {
            String strTrim = str2.trim();
            int iIndexOf = strTrim.indexOf("charset=");
            if (-1 != iIndexOf) {
                return strTrim.substring(iIndexOf + 8);
            }
        }
        return "GBK";
    }

    public static void a(String str, boolean z, long j, int i, boolean z2, long j2, long j3, long j4) {
        if (a != null) {
            try {
                a.a(str, j, j3, j4, j2, z2);
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("HttpUtil", "onHttpRequestStatusDataChanged error.", th);
                }
            }
        }
        try {
            String strA = x4.a(str.getBytes(StandardCharsets.UTF_8), Md5Utils.ALGORITHM);
            if (strA == null || strA.length() < 8) {
                strA = str;
            }
            String strSubstring = (strA == null || strA.length() < 8) ? "def_url" : strA.substring(strA.length() - 8);
            HashMap<String, String> map = b;
            if (!map.containsKey(strSubstring)) {
                u4.d("HTTP", strSubstring + "," + str);
                map.put(strSubstring, str);
            }
            u4.d("HTTP", strSubstring + "," + str.substring(Math.max(0, str.length() - 10)) + "," + z + "," + j + "," + i + "," + z2 + "," + j2 + "," + j3 + "," + j4 + "," + y4.b());
            if (f152c != null) {
                f152c.a(z2, str, strSubstring, j3, j4, y4.c() == y4.a.NETWORK_WIFI);
                throw null;
            }
        } catch (Throwable th2) {
            if (u4.a()) {
                u4.a("HttpUtil", "httpInfoToCoreLog error.", th2);
            }
        }
    }

    public static void a(Object obj, int i, byte[] bArr, String str, String str2, Map<String, Object> map) {
        if (obj == null) {
            return;
        }
        c cVar = obj instanceof c ? (c) obj : null;
        a aVar = obj instanceof a ? (a) obj : null;
        b bVar = obj instanceof b ? (b) obj : null;
        if (i == 1) {
            if (aVar != null) {
                aVar.a(bArr);
            }
            if (cVar != null) {
                try {
                    cVar.b(new String(bArr, str));
                } catch (Throwable th) {
                    if (u4.a()) {
                        u4.a("HttpUtil", "str [" + str + "] onSuccesses failed.", th);
                    }
                }
            }
        } else if (i == 0) {
            if (aVar != null) {
                aVar.a(str2);
            }
            if (cVar != null) {
                cVar.a(str2);
            }
        }
        if (bVar == null || map == null) {
            return;
        }
        bVar.a(i, map);
    }
}
