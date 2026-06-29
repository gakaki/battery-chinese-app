package com.alibaba.sdk.android.feedback.xblink.c;

import anet.channel.util.HttpConstant;
import anetwork.channel.util.RequestConstant;
import com.alibaba.sdk.android.feedback.xblink.webview.t;
import java.net.HttpURLConnection;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class c {
    private static String a = "HttpConnector";
    private int b = 0;
    private b c = null;

    static {
        System.setProperty("http.keepAlive", RequestConstant.FALSE);
    }

    private void a(HttpURLConnection httpURLConnection, h hVar) {
        int iH = hVar.h() + 1;
        httpURLConnection.setConnectTimeout(hVar.e() * iH);
        httpURLConnection.setReadTimeout(hVar.f() * iH);
        httpURLConnection.setInstanceFollowRedirects(false);
        httpURLConnection.setRequestProperty("Host", hVar.a().getHost());
        httpURLConnection.setRequestProperty("Connection", "close");
        httpURLConnection.setRequestProperty(HttpConstant.ACCEPT_ENCODING, "gzip");
        String strA = t.a(httpURLConnection.getURL().toString());
        if (strA != null) {
            httpURLConnection.setRequestProperty(HttpConstant.COOKIE, strA);
        }
        Map mapD = hVar.d();
        if (mapD != null) {
            for (Map.Entry entry : mapD.entrySet()) {
                httpURLConnection.setRequestProperty((String) entry.getKey(), (String) entry.getValue());
            }
        }
        httpURLConnection.setUseCaches(false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Not initialized variable reg: 16, insn: 0x0515: MOVE (r6 I:??[OBJECT, ARRAY]) = (r16 I:??[OBJECT, ARRAY]), block:B:267:0x0512 */
    /* JADX WARN: Removed duplicated region for block: B:211:0x0415 A[Catch: all -> 0x0511, TryCatch #36 {all -> 0x0511, blocks: (B:209:0x040d, B:211:0x0415, B:212:0x042c, B:213:0x0448, B:255:0x04f2, B:257:0x04f6, B:258:0x04fe, B:262:0x0506, B:264:0x050a, B:265:0x0510), top: B:311:0x004c }] */
    /* JADX WARN: Removed duplicated region for block: B:219:0x0454 A[Catch: all -> 0x04e8, TryCatch #7 {all -> 0x04e8, blocks: (B:217:0x0450, B:219:0x0454, B:220:0x045c, B:248:0x04de, B:249:0x04e7, B:245:0x04db), top: B:290:0x0450, inners: #44 }] */
    /* JADX WARN: Removed duplicated region for block: B:222:0x0462  */
    /* JADX WARN: Removed duplicated region for block: B:257:0x04f6 A[Catch: all -> 0x0511, TryCatch #36 {all -> 0x0511, blocks: (B:209:0x040d, B:211:0x0415, B:212:0x042c, B:213:0x0448, B:255:0x04f2, B:257:0x04f6, B:258:0x04fe, B:262:0x0506, B:264:0x050a, B:265:0x0510), top: B:311:0x004c }] */
    /* JADX WARN: Removed duplicated region for block: B:264:0x050a A[Catch: all -> 0x0511, TryCatch #36 {all -> 0x0511, blocks: (B:209:0x040d, B:211:0x0415, B:212:0x042c, B:213:0x0448, B:255:0x04f2, B:257:0x04f6, B:258:0x04fe, B:262:0x0506, B:264:0x050a, B:265:0x0510), top: B:311:0x004c }] */
    /* JADX WARN: Removed duplicated region for block: B:288:0x0589  */
    /* JADX WARN: Removed duplicated region for block: B:297:0x051b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:307:0x0553 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:312:0x0537 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:318:0x04db A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:334:? A[Catch: all -> 0x0511, SYNTHETIC, TryCatch #36 {all -> 0x0511, blocks: (B:209:0x040d, B:211:0x0415, B:212:0x042c, B:213:0x0448, B:255:0x04f2, B:257:0x04f6, B:258:0x04fe, B:262:0x0506, B:264:0x050a, B:265:0x0510), top: B:311:0x004c }] */
    /* JADX WARN: Removed duplicated region for block: B:335:? A[Catch: all -> 0x0511, SYNTHETIC, TRY_LEAVE, TryCatch #36 {all -> 0x0511, blocks: (B:209:0x040d, B:211:0x0415, B:212:0x042c, B:213:0x0448, B:255:0x04f2, B:257:0x04f6, B:258:0x04fe, B:262:0x0506, B:264:0x050a, B:265:0x0510), top: B:311:0x004c }] */
    /* JADX WARN: Removed duplicated region for block: B:336:? A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v17 */
    /* JADX WARN: Type inference failed for: r11v21 */
    /* JADX WARN: Type inference failed for: r11v4 */
    /* JADX WARN: Type inference failed for: r11v46 */
    /* JADX WARN: Type inference failed for: r11v5 */
    /* JADX WARN: Type inference failed for: r11v7, types: [java.io.DataInputStream] */
    /* JADX WARN: Type inference failed for: r16v1 */
    /* JADX WARN: Type inference failed for: r16v15 */
    /* JADX WARN: Type inference failed for: r16v2 */
    /* JADX WARN: Type inference failed for: r16v26 */
    /* JADX WARN: Type inference failed for: r16v29 */
    /* JADX WARN: Type inference failed for: r16v30 */
    /* JADX WARN: Type inference failed for: r16v7, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r18v0, types: [com.alibaba.sdk.android.feedback.xblink.c.c] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.alibaba.sdk.android.feedback.xblink.c.i b(com.alibaba.sdk.android.feedback.xblink.c.h r19) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 1421
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.sdk.android.feedback.xblink.c.c.b(com.alibaba.sdk.android.feedback.xblink.c.h):com.alibaba.sdk.android.feedback.xblink.c.i");
    }

    public i a(h hVar) {
        return a(hVar, (b) null);
    }

    public i a(h hVar, b bVar) {
        String str;
        StringBuilder sb;
        if (hVar == null) {
            throw new NullPointerException("Http connect error, request is null");
        }
        this.c = bVar;
        int i = 0;
        this.b = 0;
        int iH = hVar.h();
        while (i < iH) {
            try {
                return b(hVar);
            } catch (d e) {
                e = e;
                str = a;
                sb = new StringBuilder();
                sb.append(e);
                sb.append("");
                com.alibaba.sdk.android.feedback.xblink.i.g.b(str, sb.toString());
                return new i();
            } catch (e e2) {
                e = e2;
                str = a;
                sb = new StringBuilder();
                sb.append(e);
                sb.append("");
                com.alibaba.sdk.android.feedback.xblink.i.g.b(str, sb.toString());
                return new i();
            } catch (f e3) {
                com.alibaba.sdk.android.feedback.xblink.i.g.b(a, e3 + "");
                if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
                    com.alibaba.sdk.android.feedback.xblink.i.g.a(a, "retryTime: " + i);
                }
                i++;
                try {
                    Thread.sleep(((long) (i * 2)) * 1000);
                } catch (InterruptedException unused) {
                    com.alibaba.sdk.android.feedback.xblink.i.g.b(a, "HttpConnector retry Sleep has been interrupted, go ahead");
                }
            } catch (g e4) {
                e = e4;
                str = a;
                sb = new StringBuilder();
                sb.append(e);
                sb.append("");
                com.alibaba.sdk.android.feedback.xblink.i.g.b(str, sb.toString());
                return new i();
            }
        }
        return new i();
    }
}
