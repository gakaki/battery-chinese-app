package com.getui.gtc.dim;

import android.text.TextUtils;
import com.getui.gtc.dim.b.c;
import com.getui.gtc.dim.b.d;
import com.getui.gtc.dim.b.g;
import com.getui.gtc.dim.e.b;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class a {
    private final c a;
    private final d b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final g f491c;
    private final Map<String, Object> d;
    private final Map<String, List<String>> e;
    private final Map<String, Boolean> f;
    private final Map<String, Boolean> g;

    /* JADX INFO: renamed from: com.getui.gtc.dim.a$a, reason: collision with other inner class name */
    public static class C0063a {
        private static final a a = new a(0);
    }

    private a() {
        this.d = new ConcurrentHashMap();
        HashMap map = new HashMap();
        this.e = map;
        this.f = new HashMap();
        this.g = new HashMap();
        this.a = c.a();
        this.b = d.a.a;
        this.f491c = g.d();
        map.put("dim-2-1-21-4", Arrays.asList("dim-2-1-21-5", "dim-2-1-21-3", "dim-2-1-21-1", "dim-2-1-21-2"));
    }

    /* synthetic */ a(byte b) {
        this();
    }

    private void a(String str, int i) {
        this.f.put(str, Boolean.valueOf(i != 0));
        b.a("dim use expired enable set: " + str + " : " + i);
    }

    private boolean a(String str) {
        Boolean bool = this.f.get(str);
        if (bool == null) {
            bool = this.f.get("dim-2-2-0-1");
        }
        boolean zB = b(str);
        boolean zBooleanValue = bool != null ? bool.booleanValue() : zB;
        b.a("dim use expired enable check for " + str + ", dycValue = " + bool + ", localValue = " + zB + ", use " + zBooleanValue);
        return zBooleanValue;
    }

    private void b(String str, int i) {
        this.g.put(str, Boolean.valueOf(i != 0));
        b.a("dim skip cache enable set: " + str + " : " + i);
    }

    private static boolean b(String str) {
        str.hashCode();
        switch (str) {
            case "dim-2-1-1-1":
            case "dim-2-1-1-3":
            case "dim-2-1-1-4":
            case "dim-2-1-2-1":
            case "dim-2-1-2-3":
            case "dim-2-1-2-4":
            case "dim-2-1-3-1":
            case "dim-2-1-3-2":
            case "dim-2-1-4-1":
            case "dim-2-1-5-1":
            case "dim-2-1-6-1":
            case "dim-2-1-6-3":
            case "dim-2-1-6-4":
            case "dim-2-1-7-1":
            case "dim-2-1-8-1":
                return true;
            default:
                return false;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:4:0x0019  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.util.List<java.lang.String> c(java.lang.String r16) {
        /*
            Method dump skipped, instruction units count: 1248
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.a.c(java.lang.String):java.util.List");
    }

    private void c(String str, String str2) {
        if (TextUtils.isEmpty(str2)) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        this.e.put(str, arrayList);
        for (String str3 : str2.split(",")) {
            arrayList.add(str3.trim().toLowerCase());
        }
        b.a("dim complex policy set: " + str + " : " + str2);
    }

    /* JADX WARN: Removed duplicated region for block: B:62:0x0189 A[Catch: all -> 0x02b1, TryCatch #0 {, blocks: (B:32:0x0094, B:34:0x009c, B:36:0x00a6, B:38:0x00b2, B:40:0x00b8, B:42:0x00db, B:44:0x0102, B:49:0x0111, B:51:0x0119, B:53:0x011f, B:55:0x0127, B:47:0x010b, B:56:0x014d, B:59:0x0159, B:60:0x0165, B:61:0x0186, B:68:0x01b4, B:62:0x0189, B:64:0x0191, B:66:0x0199, B:67:0x01b2, B:70:0x01b6, B:72:0x01bc, B:74:0x01c4, B:75:0x01e6, B:76:0x01e9, B:78:0x0210, B:81:0x0218, B:83:0x0220, B:85:0x0249, B:87:0x0251, B:88:0x0278, B:90:0x0282), top: B:98:0x0094 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object a(com.getui.gtc.dim.DimRequest r9, boolean r10) {
        /*
            Method dump skipped, instruction units count: 696
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.a.a(com.getui.gtc.dim.DimRequest, boolean):java.lang.Object");
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:103:0x0200 A[Catch: all -> 0x022d, TryCatch #11 {all -> 0x022d, blocks: (B:97:0x01e6, B:99:0x01f2, B:101:0x01f8, B:103:0x0200, B:105:0x0208, B:106:0x0216, B:108:0x021c), top: B:325:0x01e6, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:115:0x023d A[Catch: all -> 0x0293, TryCatch #14 {all -> 0x0293, blocks: (B:113:0x0231, B:115:0x023d, B:117:0x0243, B:119:0x024b, B:121:0x0253, B:122:0x025e, B:124:0x0261, B:125:0x0265, B:127:0x026b), top: B:331:0x0231, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:119:0x024b A[Catch: all -> 0x0293, TryCatch #14 {all -> 0x0293, blocks: (B:113:0x0231, B:115:0x023d, B:117:0x0243, B:119:0x024b, B:121:0x0253, B:122:0x025e, B:124:0x0261, B:125:0x0265, B:127:0x026b), top: B:331:0x0231, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:135:0x02a3 A[Catch: all -> 0x02e5, TryCatch #7 {all -> 0x02e5, blocks: (B:133:0x0297, B:135:0x02a3, B:137:0x02ab, B:139:0x02b3, B:140:0x02c7, B:142:0x02cd, B:143:0x02d9), top: B:317:0x0297, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:149:0x02f5 A[Catch: all -> 0x0305, TryCatch #6 {all -> 0x0305, blocks: (B:147:0x02e9, B:149:0x02f5, B:151:0x02fb), top: B:315:0x02e9, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:157:0x0315 A[Catch: all -> 0x0323, TryCatch #4 {all -> 0x0323, blocks: (B:155:0x0309, B:157:0x0315, B:159:0x031b), top: B:311:0x0309, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:165:0x0333 A[Catch: all -> 0x037d, TryCatch #21 {all -> 0x037d, blocks: (B:163:0x0327, B:165:0x0333, B:167:0x0339, B:168:0x0341, B:170:0x0347, B:172:0x0357, B:173:0x035f, B:174:0x0369, B:176:0x036f), top: B:344:0x0327, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:170:0x0347 A[Catch: all -> 0x037d, TryCatch #21 {all -> 0x037d, blocks: (B:163:0x0327, B:165:0x0333, B:167:0x0339, B:168:0x0341, B:170:0x0347, B:172:0x0357, B:173:0x035f, B:174:0x0369, B:176:0x036f), top: B:344:0x0327, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:182:0x038d A[Catch: all -> 0x03cf, TryCatch #12 {all -> 0x03cf, blocks: (B:180:0x0381, B:182:0x038d, B:184:0x0395, B:186:0x039d, B:187:0x03b1, B:189:0x03b7, B:190:0x03c3), top: B:327:0x0381, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:196:0x03df A[Catch: all -> 0x041d, TryCatch #20 {all -> 0x041d, blocks: (B:194:0x03d3, B:196:0x03df, B:198:0x03e7, B:200:0x03ef, B:201:0x0403, B:203:0x0409, B:204:0x0413), top: B:342:0x03d3, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:210:0x042d A[Catch: all -> 0x046b, TryCatch #10 {all -> 0x046b, blocks: (B:208:0x0421, B:210:0x042d, B:212:0x0435, B:214:0x043d, B:215:0x0451, B:217:0x0457, B:218:0x0461), top: B:323:0x0421, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:224:0x047b A[Catch: all -> 0x04b6, TryCatch #17 {all -> 0x04b6, blocks: (B:222:0x046f, B:224:0x047b, B:226:0x0481, B:228:0x0489, B:230:0x0491, B:231:0x049f, B:233:0x04a5), top: B:337:0x046f, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:228:0x0489 A[Catch: all -> 0x04b6, TryCatch #17 {all -> 0x04b6, blocks: (B:222:0x046f, B:224:0x047b, B:226:0x0481, B:228:0x0489, B:230:0x0491, B:231:0x049f, B:233:0x04a5), top: B:337:0x046f, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:240:0x04c6 A[Catch: all -> 0x04d6, TryCatch #16 {all -> 0x04d6, blocks: (B:238:0x04ba, B:240:0x04c6, B:242:0x04cc), top: B:335:0x04ba, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:248:0x04e6 A[Catch: all -> 0x0520, TryCatch #1 {all -> 0x0520, blocks: (B:246:0x04da, B:248:0x04e6, B:250:0x04ee, B:252:0x04f6, B:253:0x0504, B:255:0x050a, B:256:0x0518), top: B:305:0x04da, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:262:0x0530 A[Catch: all -> 0x0540, TryCatch #0 {all -> 0x0540, blocks: (B:260:0x0524, B:262:0x0530, B:264:0x0536), top: B:303:0x0524, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:270:0x0550 A[Catch: all -> 0x05a1, TryCatch #2 {all -> 0x05a1, blocks: (B:268:0x0544, B:270:0x0550, B:272:0x0558, B:274:0x0566), top: B:307:0x0544, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:280:0x05b1 A[Catch: all -> 0x0615, TryCatch #15 {all -> 0x0615, blocks: (B:20:0x0057, B:278:0x05a5, B:280:0x05b1, B:282:0x05b7, B:284:0x05bf, B:286:0x05da, B:287:0x05e4, B:289:0x05ea, B:290:0x05f7, B:291:0x05fa, B:292:0x05fe, B:294:0x0604), top: B:333:0x0057, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:392:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:64:0x0134 A[Catch: all -> 0x0183, TryCatch #5 {all -> 0x0183, blocks: (B:58:0x0116, B:60:0x0122, B:62:0x0128, B:64:0x0134, B:66:0x0141), top: B:313:0x0116 }] */
    /* JADX WARN: Removed duplicated region for block: B:80:0x0195 A[Catch: all -> 0x01e2, TryCatch #3 {all -> 0x01e2, blocks: (B:78:0x0189, B:80:0x0195, B:82:0x019b, B:84:0x01a3, B:86:0x01ab, B:88:0x01b7, B:89:0x01bf, B:90:0x01c9, B:92:0x01cf), top: B:309:0x0189, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:84:0x01a3 A[Catch: all -> 0x01e2, TryCatch #3 {all -> 0x01e2, blocks: (B:78:0x0189, B:80:0x0195, B:82:0x019b, B:84:0x01a3, B:86:0x01ab, B:88:0x01b7, B:89:0x01bf, B:90:0x01c9, B:92:0x01cf), top: B:309:0x0189, outer: #19 }] */
    /* JADX WARN: Removed duplicated region for block: B:99:0x01f2 A[Catch: all -> 0x022d, TryCatch #11 {all -> 0x022d, blocks: (B:97:0x01e6, B:99:0x01f2, B:101:0x01f8, B:103:0x0200, B:105:0x0208, B:106:0x0216, B:108:0x021c), top: B:325:0x01e6, outer: #19 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void a(java.lang.String r20, java.lang.String r21) {
        /*
            Method dump skipped, instruction units count: 1586
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.a.a(java.lang.String, java.lang.String):void");
    }

    /* JADX WARN: Code restructure failed: missing block: B:106:0x01bf, code lost:
    
        if (r9.equals("dim-2-3-10-1") != false) goto L107;
     */
    /* JADX WARN: Code restructure failed: missing block: B:95:0x013f, code lost:
    
        if (r9.equals("dim-2-3-10-2") != false) goto L96;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:98:0x016e A[Catch: all -> 0x01d0, TryCatch #0 {all -> 0x01d0, blocks: (B:3:0x0005, B:4:0x0009, B:6:0x000e, B:96:0x0141, B:98:0x016e, B:100:0x0174, B:102:0x017a, B:9:0x0018, B:107:0x01c1, B:12:0x0022, B:15:0x002c, B:18:0x0036, B:21:0x0040, B:24:0x004a, B:27:0x0054, B:30:0x005e, B:33:0x0068, B:36:0x0072, B:39:0x007c, B:42:0x0086, B:45:0x0090, B:48:0x009a, B:51:0x00a4, B:54:0x00ae, B:57:0x00b8, B:60:0x00c2, B:63:0x00cc, B:66:0x00d6, B:69:0x00df, B:72:0x00e9, B:75:0x00f2, B:78:0x00fc, B:81:0x0105, B:84:0x010f, B:86:0x0117, B:88:0x0126, B:91:0x012f, B:94:0x0139, B:105:0x01b9), top: B:112:0x0005 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final boolean a(java.lang.String r9, java.lang.String r10, java.lang.String r11) {
        /*
            Method dump skipped, instruction units count: 596
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.a.a(java.lang.String, java.lang.String, java.lang.String):boolean");
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final Serializable b(String str, String str2) {
        try {
            switch (str.hashCode()) {
                case 378146557:
                    if (!str.equals("dim-2-3-10-1")) {
                        return null;
                    }
                    return this.f491c.b(str, str2);
                case 378146558:
                    if (!str.equals("dim-2-3-10-2")) {
                        return null;
                    }
                    return this.b.a(str, str2);
                case 378147518:
                    if (str.equals("dim-2-3-11-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 378147519:
                    if (str.equals("dim-2-3-11-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 378148479:
                    if (str.equals("dim-2-3-12-1")) {
                        return Boolean.valueOf(this.f491c.a(str, str2));
                    }
                    return null;
                case 378149440:
                    if (str.equals("dim-2-3-13-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 378149441:
                    if (str.equals("dim-2-3-13-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 378150401:
                    if (str.equals("dim-2-3-14-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 378150402:
                    if (str.equals("dim-2-3-14-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 378151362:
                    if (str.equals("dim-2-3-15-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 378151363:
                    if (str.equals("dim-2-3-15-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 378152323:
                    if (str.equals("dim-2-3-16-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 378152324:
                    if (str.equals("dim-2-3-16-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 1674766171:
                    if (str.equals("dim-2-3-1-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 1674766172:
                    if (str.equals("dim-2-3-1-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 1674767132:
                    if (str.equals("dim-2-3-2-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 1674767133:
                    if (str.equals("dim-2-3-2-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 1674768093:
                    if (str.equals("dim-2-3-3-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 1674768094:
                    if (str.equals("dim-2-3-3-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 1674769054:
                    if (str.equals("dim-2-3-4-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 1674769055:
                    if (str.equals("dim-2-3-4-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 1674770015:
                    if (str.equals("dim-2-3-5-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 1674770016:
                    if (str.equals("dim-2-3-5-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 1674770976:
                    if (str.equals("dim-2-3-6-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 1674770977:
                    if (str.equals("dim-2-3-6-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 1674771937:
                    if (str.equals("dim-2-3-7-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 1674771938:
                    if (str.equals("dim-2-3-7-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 1674772898:
                    if (str.equals("dim-2-3-8-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 1674772899:
                    if (str.equals("dim-2-3-8-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                case 1674773859:
                    if (str.equals("dim-2-3-9-1")) {
                        return this.f491c.b(str, str2);
                    }
                    return null;
                case 1674773860:
                    if (str.equals("dim-2-3-9-2")) {
                        return this.b.a(str, str2);
                    }
                    return null;
                default:
                    return null;
            }
        } catch (Throwable th) {
            b.b(th);
            return null;
        }
    }
}
