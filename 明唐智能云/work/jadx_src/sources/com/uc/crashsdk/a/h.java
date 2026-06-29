package com.uc.crashsdk.a;

import android.os.Build;
import android.os.Process;
import android.support.v4.media.session.PlaybackStateCompat;
import android.text.TextUtils;
import android.util.SparseArray;
import anet.channel.strategy.dispatch.DispatchConstants;
import anetwork.channel.util.RequestConstant;
import com.huawei.hms.framework.common.ContainerUtils;
import com.taobao.accs.ErrorCode;
import com.taobao.accs.common.Constants;
import com.uc.crashsdk.JNIBridge;
import com.umeng.analytics.pro.ak;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import kotlin.jvm.internal.ByteCompanionObject;
import org.android.agoo.message.MessageService;
import org.apache.commons.net.smtp.SMTPReply;

/* JADX INFO: compiled from: ProGuard */
/* JADX INFO: loaded from: classes2.dex */
public class h {
    static final /* synthetic */ boolean a = !h.class.desiredAssertionStatus();
    private static final Object b = new Object();
    private static final Map<String, String> c = new HashMap();
    private static int d = 0;
    private static final Map<String, a> e = new HashMap();
    private static final Object f = new Object();
    private static final Object g = new Object();
    private static final SparseArray<String> h = new SparseArray<>();
    private static boolean i = false;
    private static boolean j = false;
    private static final Object k = new Object();
    private static String l = null;

    static /* synthetic */ String a(long j2) {
        if (j2 < PlaybackStateCompat.ACTION_SET_SHUFFLE_MODE_ENABLED) {
            return "512M";
        }
        return String.format(Locale.US, "%dG", Long.valueOf(((j2 / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID) + 512) / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID));
    }

    static /* synthetic */ void a(StringBuilder sb, String str, long j2) {
        b(sb, str, String.valueOf(j2));
    }

    static /* synthetic */ void a(StringBuilder sb, Map map) {
        for (String str : map.keySet()) {
            b(sb, str, (String) map.get(str));
        }
    }

    static /* synthetic */ Map c(String str) {
        HashMap map = new HashMap();
        for (String str2 : str.split("`")) {
            if (str2.length() > 1) {
                String[] strArrSplit = str2.split(ContainerUtils.KEY_VALUE_DELIMITER, 3);
                if (strArrSplit.length == 2) {
                    map.put(strArrSplit[0], strArrSplit[1]);
                }
            }
        }
        return map;
    }

    /* JADX INFO: compiled from: ProGuard */
    private static class a {
        long a = 0;
        int b = 0;
        Map<String, String> c = new HashMap();
        private String d;
        private boolean e;
        private boolean f;

        a(String str, boolean z, boolean z2) {
            this.e = false;
            this.f = false;
            this.d = str;
            this.e = z;
            this.f = z2;
        }

        final void a(String str, String str2) {
            this.c.put(str, str2);
        }

        final void a(String str, long j) {
            long jD = d(str) + j;
            if (jD <= 100) {
                j = jD < 0 ? 0L : jD;
            }
            a(str, String.valueOf(j));
        }

        final boolean a(a aVar) {
            if (!this.f) {
                com.uc.crashsdk.a.a.a("crashsdk", String.format(Locale.US, "WaItem '%s' is not mergable!", this.d), null);
                return false;
            }
            for (String str : aVar.c.keySet()) {
                if (str.startsWith("c_")) {
                    a(str, aVar.a(str));
                } else {
                    long jD = aVar.d(str);
                    if (jD == 0) {
                        a(str, aVar.a(str));
                    } else if (jD < 100) {
                        a(str, jD);
                    }
                }
            }
            return true;
        }

        final String a(String str) {
            return this.c.get(str);
        }

        final String b(String str) {
            String strA = a(str);
            return strA == null ? "" : strA;
        }

        private long d(String str) {
            return g.a(a(str), true);
        }

        final String a(boolean z, boolean z2, boolean z3) {
            if (this.d == null) {
                return null;
            }
            StringBuilder sb = new StringBuilder();
            if (z) {
                h.b(sb, "lt", "uc");
                h.b(sb, RequestConstant.ENV_PRE, com.uc.crashsdk.g.e());
                h.b(sb, "pkg", com.uc.crashsdk.a.a);
                h.b(sb, "rom", Build.VERSION.RELEASE);
                h.b(sb, "brd", Build.BRAND);
                h.b(sb, Constants.KEY_MODEL, Build.MODEL);
                h.a(sb, "sdk", Build.VERSION.SDK_INT);
                h.b(sb, ak.w, com.uc.crashsdk.e.e());
                h.b(sb, "hdw", com.uc.crashsdk.e.f());
                long jO = h.o();
                h.a(sb, "ram", jO);
                h.b(sb, "aram", h.a(jO));
                h.b(sb, "cver", "3.3.1.1");
                h.b(sb, "cseq", "210916105822");
                h.b(sb, "ctag", "release");
                h.b(sb, "aver", com.uc.crashsdk.a.a());
                h.b(sb, "ver", com.uc.crashsdk.g.R());
                h.b(sb, "sver", com.uc.crashsdk.g.S());
                h.b(sb, "seq", com.uc.crashsdk.g.T());
                h.b(sb, "grd", com.uc.crashsdk.b.A() ? "fg" : "bg");
                h.b(sb, "os", DispatchConstants.ANDROID);
                h.b(sb, "dn", com.uc.crashsdk.e.q());
                String strZ = com.uc.crashsdk.g.Z();
                if (TextUtils.isEmpty(strZ)) {
                    strZ = com.uc.crashsdk.e.q();
                }
                h.b(sb, "k_uid", strZ);
                String strAa = com.uc.crashsdk.g.aa();
                if (!TextUtils.isEmpty(strAa)) {
                    h.b(sb, "k_channel", strAa);
                }
                sb.append("\n");
            }
            h.b(sb, "lt", this.d);
            h.a(sb, this.c);
            if (this.e && !z2) {
                long j = this.a;
                if (j != 0) {
                    h.b(sb, "up", String.valueOf(j));
                }
                if (z3) {
                    h.b(sb, "pid", String.format(Locale.US, "%d", Integer.valueOf(Process.myPid())));
                } else if (this.b != 0) {
                    h.b(sb, "pid", String.format(Locale.US, "%d", Integer.valueOf(this.b)));
                }
            }
            sb.append("\n");
            return sb.toString();
        }

        final boolean c(String str) {
            if (g.a(str)) {
                return false;
            }
            String str2 = null;
            long jA = 0;
            HashMap map = new HashMap();
            Map mapC = h.c(str);
            int iA = 0;
            for (String str3 : mapC.keySet()) {
                String str4 = (String) mapC.get(str3);
                if (str3.equals("lt")) {
                    str2 = str4;
                } else if (this.e && str3.equals("up")) {
                    jA = g.a(str4, true);
                } else if (this.e && str3.equals("pid")) {
                    iA = (int) g.a(str4, true);
                } else {
                    map.put(str3, str4);
                }
            }
            String str5 = this.d;
            if (str5 != null && !str5.equals(str2)) {
                return false;
            }
            this.a = jA;
            this.b = iA;
            this.d = str2;
            this.c = map;
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(StringBuilder sb, String str, String str2) {
        sb.append(str);
        sb.append(ContainerUtils.KEY_VALUE_DELIMITER);
        sb.append(str2);
        sb.append("`");
    }

    static void a(String str) {
        synchronized (b) {
            File file = new File(m());
            a aVar = new a("pv", true, true);
            String strC = g.c(file);
            com.uc.crashsdk.a.a.a("wa", "addAuthStat, read data: " + strC);
            if (!g.a(strC)) {
                aVar.c(strC);
            }
            aVar.a(str, 1L);
            aVar.a("aujv", 1L);
            String strA = aVar.a(false, false, false);
            com.uc.crashsdk.a.a.a("wa", "addAuthStat, save data: " + strA);
            g.a(file, strA);
        }
    }

    public static void a() {
        a(0, com.uc.crashsdk.b.H() ? 700000L : 70000L);
    }

    public static void b() {
        a(2, 0L);
    }

    public static void c() {
        a(3, 0L);
    }

    private static void a(int i2, long j2) {
        if (com.uc.crashsdk.b.F()) {
            f.a(0, new e(ErrorCode.DM_DEVICEID_INVALID, new Object[]{Integer.valueOf(i2)}), j2);
        }
    }

    public static void d() {
        b(2, 2000L);
        a(1, 70000L);
    }

    public static boolean a(String str, String str2) {
        try {
            String str3 = "c_" + str.replaceAll("[^0-9a-zA-Z-_]", com.xiaomi.mipush.sdk.Constants.ACCEPT_TIME_SEPARATOR_SERVER);
            String strReplaceAll = g.a(str2) ? "" : str2.replaceAll("[`=]", com.xiaomi.mipush.sdk.Constants.ACCEPT_TIME_SEPARATOR_SERVER);
            synchronized (c) {
                if (c.get(str3) == null) {
                    if (d >= 20) {
                        return false;
                    }
                    d++;
                }
                c.put(str3, strReplaceAll);
                return true;
            }
        } catch (Throwable th) {
            g.a(th);
            return false;
        }
    }

    private static void a(a aVar) {
        synchronized (c) {
            for (String str : c.keySet()) {
                aVar.a(str, c.get(str));
            }
        }
    }

    public static boolean e() {
        return j;
    }

    private static void b(int i2, long j2) {
        if (com.uc.crashsdk.g.O()) {
            f.a(1, new e(301, new Object[]{Integer.valueOf(i2)}), j2);
        }
    }

    public static void f() {
        b(1, 2000L);
    }

    public static void g() {
        b(3, 0L);
    }

    public static void h() {
        b(4, 0L);
    }

    public static void a(boolean z) {
        a(1, z);
    }

    public static boolean a(boolean z, String str) {
        if (!com.uc.crashsdk.b.d || z || !JNIBridge.nativeIsCrashing()) {
            return false;
        }
        com.uc.crashsdk.a.a.b("crashsdk", "Native is crashing, skip stat for " + str);
        return true;
    }

    private static void a(int i2, boolean z) {
        if (a(z, "crash rate")) {
            return;
        }
        String str = com.uc.crashsdk.g.U() + "cr.wa";
        com.uc.crashsdk.b.a(b, str, new e(351, new Object[]{str, Integer.valueOf(i2)}));
    }

    /* JADX WARN: Removed duplicated region for block: B:27:0x0049 A[Catch: all -> 0x0132, TryCatch #0 {, blocks: (B:17:0x001d, B:19:0x0028, B:21:0x002c, B:53:0x0130, B:22:0x002e, B:24:0x0038, B:26:0x0040, B:27:0x0049, B:29:0x0076, B:31:0x007b, B:38:0x00a4, B:39:0x00ab, B:44:0x00be, B:46:0x00ca, B:51:0x0103, B:52:0x0116, B:49:0x00f9, B:43:0x00b6), top: B:68:0x001d }] */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0076 A[Catch: all -> 0x0132, TryCatch #0 {, blocks: (B:17:0x001d, B:19:0x0028, B:21:0x002c, B:53:0x0130, B:22:0x002e, B:24:0x0038, B:26:0x0040, B:27:0x0049, B:29:0x0076, B:31:0x007b, B:38:0x00a4, B:39:0x00ab, B:44:0x00be, B:46:0x00ca, B:51:0x0103, B:52:0x0116, B:49:0x00f9, B:43:0x00b6), top: B:68:0x001d }] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x007b A[Catch: all -> 0x0132, TryCatch #0 {, blocks: (B:17:0x001d, B:19:0x0028, B:21:0x002c, B:53:0x0130, B:22:0x002e, B:24:0x0038, B:26:0x0040, B:27:0x0049, B:29:0x0076, B:31:0x007b, B:38:0x00a4, B:39:0x00ab, B:44:0x00be, B:46:0x00ca, B:51:0x0103, B:52:0x0116, B:49:0x00f9, B:43:0x00b6), top: B:68:0x001d }] */
    /* JADX WARN: Removed duplicated region for block: B:36:0x009f  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x00ca A[Catch: all -> 0x0132, TryCatch #0 {, blocks: (B:17:0x001d, B:19:0x0028, B:21:0x002c, B:53:0x0130, B:22:0x002e, B:24:0x0038, B:26:0x0040, B:27:0x0049, B:29:0x0076, B:31:0x007b, B:38:0x00a4, B:39:0x00ab, B:44:0x00be, B:46:0x00ca, B:51:0x0103, B:52:0x0116, B:49:0x00f9, B:43:0x00b6), top: B:68:0x001d }] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00f9 A[Catch: all -> 0x0132, TryCatch #0 {, blocks: (B:17:0x001d, B:19:0x0028, B:21:0x002c, B:53:0x0130, B:22:0x002e, B:24:0x0038, B:26:0x0040, B:27:0x0049, B:29:0x0076, B:31:0x007b, B:38:0x00a4, B:39:0x00ab, B:44:0x00be, B:46:0x00ca, B:51:0x0103, B:52:0x0116, B:49:0x00f9, B:43:0x00b6), top: B:68:0x001d }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static void a(int r12, java.lang.Object[] r13) {
        /*
            Method dump skipped, instruction units count: 350
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.uc.crashsdk.a.h.a(int, java.lang.Object[]):void");
    }

    static boolean b(int i2, Object[] objArr) {
        switch (i2) {
            case 351:
                if (!a && objArr == null) {
                    throw new AssertionError();
                }
                String str = (String) objArr[0];
                int iIntValue = ((Integer) objArr[1]).intValue();
                if (iIntValue == 1) {
                    if (j) {
                        return false;
                    }
                    j = true;
                }
                if (!com.uc.crashsdk.g.X()) {
                    com.uc.crashsdk.a.a.a("wa", "disable crp stat log");
                    return false;
                }
                File file = new File(str);
                ArrayList<a> arrayListA = a(file, "crp", 100);
                if (iIntValue != 4) {
                    a aVar = new a("crp", false, false);
                    if (iIntValue == 1) {
                        aVar.a("et", String.valueOf(com.uc.crashsdk.b.I()));
                        aVar.a("ete", String.valueOf(com.uc.crashsdk.b.J()));
                    } else if (iIntValue == 3) {
                        aVar.a("et", "1");
                        aVar.a("ete", "1");
                    } else if (iIntValue == 2) {
                        aVar.a("hpv", "1");
                    }
                    aVar.a("prc", com.uc.crashsdk.e.h());
                    aVar.a("imp", com.uc.crashsdk.b.F() ? "1" : MessageService.MSG_DB_READY_REPORT);
                    a(aVar);
                    arrayListA.add(0, aVar);
                }
                if (!arrayListA.isEmpty()) {
                    boolean zC = c(com.uc.crashsdk.e.q(), a((Iterable<a>) arrayListA, true, false).toString());
                    g.b(file);
                    if (!zC) {
                        g.a(file, a((Iterable<a>) arrayListA, false, true).toString());
                    }
                }
                return true;
            case 352:
                if (a || objArr != null) {
                    return d((String) objArr[0]);
                }
                throw new AssertionError();
            case 353:
                if (a || objArr != null) {
                    return b((String) objArr[0], (String) objArr[1], ((Boolean) objArr[2]).booleanValue(), ((Boolean) objArr[3]).booleanValue());
                }
                throw new AssertionError();
            case SMTPReply.START_MAIL_INPUT /* 354 */:
                if (!a && objArr == null) {
                    throw new AssertionError();
                }
                File file2 = new File((String) objArr[0]);
                boolean zC2 = c(com.uc.crashsdk.e.q(), a((Iterable<a>) a(file2, "cst", 30), true, false).toString());
                if (zC2) {
                    g.b(file2);
                }
                return zC2;
            default:
                return false;
        }
    }

    private static StringBuilder a(Iterable<a> iterable, boolean z, boolean z2) {
        StringBuilder sb = new StringBuilder();
        boolean z3 = true;
        for (a aVar : iterable) {
            if (z3) {
                sb.append(aVar.a(z, z, z2));
                z3 = false;
            } else {
                sb.append(aVar.a(false, z, z2));
            }
        }
        return sb;
    }

    public static void a(String str, int i2, int i3) {
        if (com.uc.crashsdk.g.O()) {
            synchronized (f) {
                a aVar = e.get(str);
                if (aVar == null) {
                    aVar = new a("cst", false, true);
                    e.put(str, aVar);
                    a(aVar);
                }
                synchronized (h) {
                    if (h.size() == 0) {
                        a(100, "pv");
                        a(102, "hpv");
                        a(1, "all");
                        a(2, "afg");
                        a(101, "abg");
                        a(3, "jfg");
                        a(4, "jbg");
                        a(7, "nfg");
                        a(8, "nbg");
                        a(27, "nafg");
                        a(28, "nabg");
                        a(9, "nho");
                        a(10, "uar");
                        a(29, "ulm");
                        a(30, "ukt");
                        a(31, "uet");
                        a(32, "urs");
                        a(11, "ufg");
                        a(12, "ubg");
                        a(40, "anf");
                        a(41, "anb");
                        a(42, "ancf");
                        a(43, "ancb");
                        a(13, "lup");
                        a(14, "luf");
                        a(15, "lef");
                        a(200, "ltf");
                        a(16, "laf");
                        a(22, "lac");
                        a(23, "lau");
                        a(17, "llf");
                        a(18, "lul");
                        a(19, "lub");
                        a(20, "luc");
                        a(21, "luu");
                        a(24, "lzc");
                        a(201, "lec");
                        a(25, "lrc");
                        a(26, "lss");
                    }
                }
                String str2 = h.get(i2);
                if (str2 == null) {
                    com.uc.crashsdk.a.a.a("crashsdk", "map key is not set with: " + i2, null);
                }
                aVar.a("prc", str);
                if (str2 != null) {
                    aVar.a(str2, String.valueOf(i3));
                }
            }
        }
    }

    public static void i() {
        if (com.uc.crashsdk.g.O()) {
            f.a(1, new e(ErrorCode.DM_APPKEY_INVALID));
        }
    }

    public static void b(boolean z) {
        if (a(z, "crash detail upload")) {
            return;
        }
        String str = com.uc.crashsdk.g.U() + "dt.wa";
        com.uc.crashsdk.b.a(f, str, new e(352, new Object[]{str}));
        String strN = n();
        com.uc.crashsdk.b.a(g, strN, new e(SMTPReply.START_MAIL_INPUT, new Object[]{strN}));
    }

    private static boolean d(String str) {
        boolean zC;
        File file = new File(str);
        for (a aVar : a(file, "cst", 30)) {
            String strA = aVar.a("prc");
            if (!g.a(strA)) {
                a aVar2 = e.get(strA);
                if (aVar2 != null) {
                    aVar2.a(aVar);
                } else {
                    e.put(strA, aVar);
                }
            }
        }
        StringBuilder sbA = a((Iterable<a>) e.values(), true, false);
        if (com.uc.crashsdk.g.Y()) {
            zC = b(com.uc.crashsdk.e.q(), sbA.toString());
        } else {
            zC = c(com.uc.crashsdk.e.q(), sbA.toString());
        }
        g.b(file);
        if (zC || g.a(file, a((Iterable<a>) e.values(), false, true).toString())) {
            e.clear();
        }
        return true;
    }

    private static boolean b(String str, String str2) {
        boolean z;
        byte[] bArrA;
        if (g.a(str2)) {
            return true;
        }
        com.uc.crashsdk.a.a.a("wa", "Reporting datas: " + str2);
        byte[] bytes = str2.getBytes();
        long jCurrentTimeMillis = System.currentTimeMillis();
        String strC = g.c(com.uc.crashsdk.g.e() + str + jCurrentTimeMillis + "AppChk#2014");
        try {
            bArrA = c.a(bytes, strC.substring(strC.length() - 16, strC.length()).getBytes());
        } catch (Throwable th) {
            g.a(th);
        }
        if (bArrA != null) {
            bytes = bArrA;
            z = true;
        } else {
            z = false;
        }
        String strSubstring = strC.substring(strC.length() - 8, strC.length());
        StringBuilder sb = new StringBuilder();
        sb.append(com.uc.crashsdk.g.P() ? "https://px-intl.ucweb.com" : "https://px.ucweb.com");
        sb.append("/api/v1/crashtrack/upload?chk=");
        sb.append(strSubstring);
        sb.append("&vno=");
        sb.append(jCurrentTimeMillis);
        sb.append("&uuid=");
        sb.append(str);
        sb.append("&app=");
        sb.append(com.uc.crashsdk.g.e());
        if (z) {
            sb.append("&enc=aes");
        }
        String string = sb.toString();
        com.uc.crashsdk.a.a.a("wa", "url: " + string);
        if (string == null) {
            return false;
        }
        byte[] bArrA2 = c.a(string, bytes, true);
        if (bArrA2 == null) {
            com.uc.crashsdk.a.a.a("wa", "px response is empty!");
            return false;
        }
        String str3 = new String(bArrA2);
        com.uc.crashsdk.a.a.a("wa", "px response: " + str3);
        return str3.contains("retcode=0");
    }

    public static boolean a(String str, String str2, boolean z, boolean z2) {
        if (!com.uc.crashsdk.g.O()) {
            return false;
        }
        return com.uc.crashsdk.b.a(g, n(), new e(353, new Object[]{str, str2, Boolean.valueOf(z), Boolean.valueOf(z2)}));
    }

    private static boolean b(String str, String str2, boolean z, boolean z2) {
        a aVar;
        File file = new File(n());
        ArrayList<a> arrayListA = a(file, "cst", 30);
        String str3 = str + str2;
        Iterator<a> it = arrayListA.iterator();
        while (true) {
            if (!it.hasNext()) {
                aVar = null;
                break;
            }
            aVar = it.next();
            if (str3.equals(aVar.b("prc") + aVar.b("typ"))) {
                break;
            }
        }
        if (aVar == null) {
            aVar = new a("cst", false, true);
            aVar.a("prc", str);
            aVar.a("typ", str2);
            a(aVar);
            arrayListA.add(aVar);
        }
        aVar.a("cnt", 1L);
        if (z) {
            aVar.a("lim", 1L);
        }
        if (z2) {
            aVar.a("syu", 1L);
        }
        return g.a(file, a((Iterable<a>) arrayListA, false, false).toString());
    }

    private static void a(int i2, String str) {
        h.put(i2, str);
    }

    private static ArrayList<a> a(File file, String str, int i2) {
        ArrayList<String> arrayListA = g.a(file, i2);
        ArrayList<a> arrayList = new ArrayList<>();
        for (String str2 : arrayListA) {
            a aVar = new a(str, false, false);
            if (aVar.c(str2)) {
                arrayList.add(aVar);
            }
        }
        return arrayList;
    }

    private static String m() {
        return com.uc.crashsdk.g.U() + "pv.wa";
    }

    private static String n() {
        return com.uc.crashsdk.g.U() + "cdt.wa";
    }

    private static boolean c(String str, String str2) {
        boolean z;
        String string;
        byte[] bArrA;
        byte[] bArrA2;
        if (g.a(str2)) {
            return true;
        }
        com.uc.crashsdk.a.a.a("wa", "Reporting datas: " + str2);
        byte[] bytes = str2.getBytes();
        try {
            byte[] bArr = new byte[16];
            c.a(bArr, 0, c.a());
            c.a(bArr, 4, j());
            c.a(bArr, 8, com.uc.crashsdk.a.f());
            c.a(bArr, 12, d.d());
            bArrA2 = c.a(bytes, bArr);
        } catch (Throwable th) {
            g.a(th);
        }
        if (bArrA2 != null) {
            bytes = bArrA2;
            z = true;
        } else {
            z = false;
        }
        if (str == null) {
            str = "unknown";
        }
        String str3 = com.uc.crashsdk.g.P() ? "4ea4e41a3993" : "28ef1713347d";
        String strValueOf = String.valueOf(System.currentTimeMillis());
        String strC = g.c(str3 + str + strValueOf + "AppChk#2014");
        if (strC == null) {
            string = null;
        } else {
            StringBuilder sb = new StringBuilder();
            sb.append(p());
            sb.append("?chk=");
            sb.append(strC.substring(strC.length() - 8, strC.length()));
            sb.append("&vno=");
            sb.append(strValueOf);
            sb.append("&uuid=");
            sb.append(str);
            sb.append("&app=");
            sb.append(str3);
            if (z) {
                sb.append("&enc=aes");
            }
            string = sb.toString();
        }
        com.uc.crashsdk.a.a.a("wa", "url: " + string);
        if (string == null || (bArrA = c.a(string, bytes, true)) == null) {
            return false;
        }
        String str4 = new String(bArrA);
        com.uc.crashsdk.a.a.a("wa", "wa response: " + str4);
        return str4.contains("retcode=0");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long o() {
        Iterator<String> it = g.a(new File("/proc/meminfo"), 2).iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            String next = it.next();
            if (next.contains("MemTotal:")) {
                try {
                    return Long.parseLong(next.replaceAll("\\D+", ""));
                } catch (NumberFormatException e2) {
                    g.a(e2);
                    return 0L;
                }
            }
        }
    }

    static byte[] j() {
        return new byte[]{ByteCompanionObject.MAX_VALUE, 100, 110, 31};
    }

    static void b(String str) {
        synchronized (k) {
            l = str;
            b.a(com.uc.crashsdk.b.k(), str + "\n");
        }
    }

    private static String p() {
        String strA = l;
        if (g.a(strA)) {
            synchronized (k) {
                strA = g.a(com.uc.crashsdk.b.k(), com.uc.crashsdk.g.P() ? "https://errlogos.umeng.com/api/crashsdk/logcollect" : "https://errlog.umeng.com/api/crashsdk/logcollect", true);
                l = strA;
            }
        }
        return strA;
    }

    public static void k() {
        synchronized (k) {
            l = null;
        }
    }
}
