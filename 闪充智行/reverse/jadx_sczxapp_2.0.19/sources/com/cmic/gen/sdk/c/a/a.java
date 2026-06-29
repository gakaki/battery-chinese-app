package com.cmic.gen.sdk.c.a;

import com.cmic.gen.sdk.c.b.e;
import com.cmic.gen.sdk.c.b.g;
import com.taobao.weex.el.parse.Operators;
import java.io.Closeable;
import java.io.IOException;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSocketFactory;

/* JADX INFO: loaded from: classes.dex */
public class a implements b {
    private static com.cmic.gen.sdk.c.c a;

    private String a() {
        return com.cmic.gen.sdk.b.a[0] + Operators.DOT_STR + com.cmic.gen.sdk.b.a[2] + Operators.DOT_STR + com.cmic.gen.sdk.b.a[4] + Operators.DOT_STR + com.cmic.gen.sdk.b.a[6];
    }

    private void a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    public synchronized SSLSocketFactory a(g gVar, com.cmic.gen.sdk.a aVar) {
        if (gVar instanceof e) {
            com.cmic.gen.sdk.c.c cVar = new com.cmic.gen.sdk.c.c(HttpsURLConnection.getDefaultSSLSocketFactory(), aVar);
            if (a == null) {
                a = cVar;
            }
            return cVar;
        }
        if (a == null) {
            a = new com.cmic.gen.sdk.c.c(HttpsURLConnection.getDefaultSSLSocketFactory(), aVar);
        }
        return a;
    }

    /* JADX WARN: Can't wrap try/catch for region: R(38:0|2|(5:176|3|4|172|5)|(32:9|(1:11)|13|(1:15)(1:16)|17|18|170|19|(4:166|21|(3:24|25|22)|179)|30|(1:(1:37)(1:38))|39|40|(1:42)|43|44|(3:46|168|47)(1:53)|164|54|162|55|56|174|57|(2:58|(4:60|61|160|62)(1:178))|63|64|(1:66)|67|(1:69)(1:70)|71|(2:80|81)(3:77|78|79))|12|13|(0)(0)|17|18|170|19|(0)|30|(2:32|(0)(0))|39|40|(0)|43|44|(0)(0)|164|54|162|55|56|174|57|(3:58|(0)(0)|62)|63|64|(0)|67|(0)(0)|71|(1:73)|80|81|(1:(0))) */
    /* JADX WARN: Code restructure failed: missing block: B:100:0x0217, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:86:0x01f6, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Code restructure failed: missing block: B:88:0x01fb, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:89:0x01fc, code lost:
    
        r16 = r13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:90:0x0201, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Code restructure failed: missing block: B:92:0x0205, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:93:0x0206, code lost:
    
        r16 = r13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:94:0x020b, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Code restructure failed: missing block: B:96:0x020f, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:98:0x0213, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Removed duplicated region for block: B:119:0x0256  */
    /* JADX WARN: Removed duplicated region for block: B:120:0x025a  */
    /* JADX WARN: Removed duplicated region for block: B:123:0x0261 A[Catch: all -> 0x02b4, TryCatch #10 {all -> 0x02b4, blocks: (B:121:0x025d, B:123:0x0261, B:125:0x0269, B:127:0x0271), top: B:156:0x025d }] */
    /* JADX WARN: Removed duplicated region for block: B:130:0x0280  */
    /* JADX WARN: Removed duplicated region for block: B:133:0x029d  */
    /* JADX WARN: Removed duplicated region for block: B:134:0x02a0  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x02c2  */
    /* JADX WARN: Removed duplicated region for block: B:145:0x02df  */
    /* JADX WARN: Removed duplicated region for block: B:146:0x02e2  */
    /* JADX WARN: Removed duplicated region for block: B:149:0x02f4  */
    /* JADX WARN: Removed duplicated region for block: B:154:0x0304  */
    /* JADX WARN: Removed duplicated region for block: B:15:0x006b A[Catch: all -> 0x021b, Exception -> 0x021d, TryCatch #14 {Exception -> 0x021d, all -> 0x021b, blocks: (B:5:0x0045, B:7:0x004b, B:13:0x0065, B:15:0x006b, B:17:0x0096, B:16:0x0083, B:9:0x004f, B:11:0x0059), top: B:172:0x0045 }] */
    /* JADX WARN: Removed duplicated region for block: B:166:0x009f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0083 A[Catch: all -> 0x021b, Exception -> 0x021d, TryCatch #14 {Exception -> 0x021d, all -> 0x021b, blocks: (B:5:0x0045, B:7:0x004b, B:13:0x0065, B:15:0x006b, B:17:0x0096, B:16:0x0083, B:9:0x004f, B:11:0x0059), top: B:172:0x0045 }] */
    /* JADX WARN: Removed duplicated region for block: B:178:0x018e A[EDGE_INSN: B:178:0x018e->B:63:0x018e BREAK  A[LOOP:0: B:58:0x0178->B:62:0x0183], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00d7 A[Catch: all -> 0x00c3, Exception -> 0x00c6, TryCatch #17 {Exception -> 0x00c6, all -> 0x00c3, blocks: (B:21:0x009f, B:22:0x00a7, B:24:0x00ad, B:32:0x00cd, B:34:0x00d1, B:37:0x00d7, B:38:0x0113, B:42:0x013f, B:46:0x0152), top: B:166:0x009f }] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x0113 A[Catch: all -> 0x00c3, Exception -> 0x00c6, TRY_LEAVE, TryCatch #17 {Exception -> 0x00c6, all -> 0x00c3, blocks: (B:21:0x009f, B:22:0x00a7, B:24:0x00ad, B:32:0x00cd, B:34:0x00d1, B:37:0x00d7, B:38:0x0113, B:42:0x013f, B:46:0x0152), top: B:166:0x009f }] */
    /* JADX WARN: Removed duplicated region for block: B:42:0x013f A[Catch: all -> 0x00c3, Exception -> 0x00c6, TRY_ENTER, TRY_LEAVE, TryCatch #17 {Exception -> 0x00c6, all -> 0x00c3, blocks: (B:21:0x009f, B:22:0x00a7, B:24:0x00ad, B:32:0x00cd, B:34:0x00d1, B:37:0x00d7, B:38:0x0113, B:42:0x013f, B:46:0x0152), top: B:166:0x009f }] */
    /* JADX WARN: Removed duplicated region for block: B:46:0x0152 A[Catch: all -> 0x00c3, Exception -> 0x00c6, TRY_ENTER, TRY_LEAVE, TryCatch #17 {Exception -> 0x00c6, all -> 0x00c3, blocks: (B:21:0x009f, B:22:0x00a7, B:24:0x00ad, B:32:0x00cd, B:34:0x00d1, B:37:0x00d7, B:38:0x0113, B:42:0x013f, B:46:0x0152), top: B:166:0x009f }] */
    /* JADX WARN: Removed duplicated region for block: B:53:0x016b  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x017e A[Catch: all -> 0x01f6, Exception -> 0x01fb, TRY_LEAVE, TryCatch #13 {Exception -> 0x01fb, all -> 0x01f6, blocks: (B:57:0x0176, B:58:0x0178, B:60:0x017e), top: B:174:0x0176 }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x01a5  */
    /* JADX WARN: Removed duplicated region for block: B:69:0x01c2  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x01c5  */
    @Override // com.cmic.gen.sdk.c.a.b
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.cmic.gen.sdk.c.c.c r23, com.cmic.gen.sdk.c.d.c r24, com.cmic.gen.sdk.a r25) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 777
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.cmic.gen.sdk.c.a.a.a(com.cmic.gen.sdk.c.c.c, com.cmic.gen.sdk.c.d.c, com.cmic.gen.sdk.a):void");
    }
}
