package com.getui.gtc.dim.b;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.Process;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Base64;
import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.util.CommonUtil;
import com.getui.gtc.dim.b.d;
import com.taobao.weex.el.parse.Operators;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.io.Writer;
import java.util.Calendar;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class b {
    private static final b i = new b();
    private long j = 0;
    long a = 10;
    long b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    long f493c = 3600;
    long d = -1;
    long e = -1;
    private long l = -1;
    boolean f = false;
    boolean g = false;
    boolean h = true;
    private boolean m = true;
    private final Map<String, a> k = new HashMap(4);

    public static class a {
        public String a;
        public long b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f494c;
        public String d;
        public int e;
        public int f;
        public int g;
        public int h;

        public final String toString() {
            return "Config{key='" + this.a + "', sdkTotalRuntimeCondition=" + this.b + ", timeRangeStart='" + this.f494c + "', timeRangeEnd='" + this.d + "', timeRangeState=" + this.e + ", weekState=" + this.f + ", sdkAccessCountCondition=" + this.g + ", installDurationDayCondition=" + this.h + Operators.BLOCK_END;
        }
    }

    /* JADX INFO: renamed from: com.getui.gtc.dim.b.b$b, reason: collision with other inner class name */
    static class C0064b {
        static Calendar a(long j, String str) {
            String[] strArrSplit = str.split(":");
            int i = Integer.parseInt(strArrSplit[0]);
            int i2 = Integer.parseInt(strArrSplit[1]);
            int i3 = Integer.parseInt(strArrSplit[2]);
            Calendar calendar = Calendar.getInstance();
            calendar.setTimeInMillis(j);
            calendar.set(11, i);
            calendar.set(12, i2);
            calendar.set(13, i3);
            calendar.set(14, 0);
            return calendar;
        }

        public static boolean a(long j) {
            Calendar calendar = Calendar.getInstance();
            calendar.setTimeInMillis(j);
            int i = calendar.get(7);
            return i == 1 || i == 7;
        }
    }

    private b() {
    }

    public static b a() {
        return i;
    }

    private static boolean a(Context context) {
        try {
            if (!CommonUtil.isAppForeground()) {
                Intent intentRegisterReceiver = context.registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
                return intentRegisterReceiver == null || intentRegisterReceiver.getExtras() == null || intentRegisterReceiver.getExtras().getInt("plugged") == 2;
            }
            boolean z = Settings.Secure.getInt(context.getContentResolver(), "adb_enabled", 0) > 0;
            Intent intentRegisterReceiver2 = context.registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
            if (intentRegisterReceiver2 != null && intentRegisterReceiver2.getExtras() != null) {
                return z && intentRegisterReceiver2.getExtras().getInt("plugged") == 2;
            }
            return true;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.b(th);
            return true;
        }
    }

    static boolean a(boolean z, boolean z2) {
        if (z) {
            try {
                if (CommonUtil.isAppDebugEnable()) {
                    com.getui.gtc.dim.e.b.b("check safe f: debuggable");
                    return false;
                }
            } catch (Throwable th) {
                com.getui.gtc.dim.e.b.b(th);
                return false;
            }
        }
        if (z && a(GtcProvider.context())) {
            com.getui.gtc.dim.e.b.b("check safe f: u-model");
            return false;
        }
        if (z2 && c()) {
            com.getui.gtc.dim.e.b.b("check safe f: xp");
            return false;
        }
        String str = Build.FINGERPRINT;
        if (!str.contains("generic") && !str.contains("unknown") && !str.contains("generic_x86") && !str.contains("vbox")) {
            String str2 = Build.MODEL;
            if (!str2.contains("google_sdk") && !str2.contains("Emulator") && !str2.contains("Android SDK built for x86") && !Build.MANUFACTURER.contains("Genymotion")) {
                String str3 = Build.HARDWARE;
                if (!"goldfish".equals(str3) && !"ranchu".equals(str3)) {
                    com.getui.gtc.dim.e.b.a("check safe s");
                    return true;
                }
            }
        }
        com.getui.gtc.dim.e.b.b("check safe f: emulator");
        return false;
    }

    private long b() {
        long j;
        synchronized (this) {
            if (this.l < 0) {
                this.l = b("dim-key-sdk-sync-install-time");
            }
            j = this.l;
        }
        return j;
    }

    static long b(String str) {
        try {
            d unused = d.a.a;
            h hVarA = d.a(str);
            Object obj = hVarA != null ? hVarA.a : null;
            j = obj instanceof String ? Long.parseLong((String) obj) : -1L;
            com.getui.gtc.dim.e.b.a("dim sys get " + str + " from db: " + j);
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.b(th);
        }
        if (j < 0) {
            return 0L;
        }
        return j;
    }

    private static boolean c() {
        HashSet<String> hashSet;
        BufferedReader bufferedReader;
        if (e(f("ZGUucm9idi5hbmRyb2lkLnhwb3NlZC5pbnN0YWxsZXI=")) || e(f("Y29tLnNhdXJpay5zdWJzdHJhdGU="))) {
            return true;
        }
        try {
            ClassLoader.getSystemClassLoader().loadClass(f("ZGUucm9idi5hbmRyb2lkLnhwb3NlZC5YcG9zZWRIZWxwZXJz"));
            return true;
        } catch (Exception e) {
            String strF = f("ZGUucm9idi5hbmRyb2lkLnhwb3NlZC5YcG9zZWRCcmlkZ2U=");
            String strF2 = f("bWFpbg==");
            String strF3 = f("aGFuZGxlSG9va2VkTWV0aG9k");
            for (StackTraceElement stackTraceElement : e.getStackTrace()) {
                if (stackTraceElement.getClassName().equals(strF) && (stackTraceElement.getMethodName().equals(strF2) || stackTraceElement.getMethodName().equals(strF3))) {
                    return true;
                }
            }
            StringWriter stringWriter = new StringWriter();
            PrintWriter printWriter = new PrintWriter((Writer) stringWriter, true);
            e.printStackTrace(printWriter);
            printWriter.flush();
            stringWriter.flush();
            if (stringWriter.toString().contains(f("eHBvc2Vk"))) {
                return true;
            }
            try {
                hashSet = new HashSet();
                bufferedReader = new BufferedReader(new FileReader("/proc/" + Process.myPid() + "/maps"));
            } catch (Throwable th) {
                com.getui.gtc.dim.e.b.b(th);
                return false;
            }
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    if (line.endsWith(".so") || line.endsWith(".jar")) {
                        hashSet.add(line.substring(line.lastIndexOf(Operators.SPACE_STR) + 1));
                    }
                } finally {
                    try {
                        return false;
                    } finally {
                    }
                }
                return false;
            }
            String strF4 = f("Y29tLnNhdXJpay5zdWJzdHJhdGU=");
            String strF5 = f("WHBvc2VkQnJpZGdlLmphcg==");
            for (String str : hashSet) {
                if (str.contains(strF4)) {
                    return true;
                }
                if (str.contains(strF5)) {
                    return true;
                }
            }
            return false;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:29:0x00a9  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.util.List<com.getui.gtc.dim.b.b.a> d(java.lang.String r19) {
        /*
            java.util.ArrayList r1 = new java.util.ArrayList
            r1.<init>()
            java.lang.String r0 = ","
            r2 = r19
            java.lang.String[] r2 = r2.split(r0)     // Catch: java.lang.Throwable -> Lb6
            int r3 = r2.length     // Catch: java.lang.Throwable -> Lb6
            r4 = 0
            r5 = 0
        L10:
            if (r5 >= r3) goto Lba
            r0 = r2[r5]     // Catch: java.lang.Throwable -> Lb6
            boolean r6 = android.text.TextUtils.isEmpty(r0)     // Catch: java.lang.Throwable -> Lb6
            if (r6 != 0) goto La9
            java.lang.String r6 = "\\|"
            java.lang.String[] r0 = r0.split(r6)     // Catch: java.lang.Throwable -> Lb6
            int r6 = r0.length     // Catch: java.lang.Throwable -> Lb6
            r7 = 6
            if (r6 != r7) goto La9
            r6 = r0[r4]     // Catch: java.lang.Throwable -> La0
            r7 = 1
            r8 = r0[r7]     // Catch: java.lang.Throwable -> La0
            long r8 = java.lang.Long.parseLong(r8)     // Catch: java.lang.Throwable -> La0
            r10 = 2
            r10 = r0[r10]     // Catch: java.lang.Throwable -> La0
            java.lang.String r11 = "^\\d{2}:\\d{2}:\\d{2}-\\d{2}:\\d{2}:\\d{2}#[0-3]$"
            java.util.regex.Pattern r11 = java.util.regex.Pattern.compile(r11)     // Catch: java.lang.Throwable -> La0
            java.util.regex.Matcher r11 = r11.matcher(r10)     // Catch: java.lang.Throwable -> La0
            boolean r11 = r11.matches()     // Catch: java.lang.Throwable -> La0
            if (r11 != 0) goto L41
            goto La9
        L41:
            java.lang.String r11 = "#"
            java.lang.String[] r10 = r10.split(r11)     // Catch: java.lang.Throwable -> La0
            r11 = r10[r4]     // Catch: java.lang.Throwable -> La0
            java.lang.String r12 = "-"
            java.lang.String[] r11 = r11.split(r12)     // Catch: java.lang.Throwable -> La0
            r12 = r11[r4]     // Catch: java.lang.Throwable -> La0
            r11 = r11[r7]     // Catch: java.lang.Throwable -> La0
            r7 = r10[r7]     // Catch: java.lang.Throwable -> La0
            int r7 = java.lang.Integer.parseInt(r7)     // Catch: java.lang.Throwable -> La0
            r10 = 3
            r10 = r0[r10]     // Catch: java.lang.Throwable -> La0
            int r10 = java.lang.Integer.parseInt(r10)     // Catch: java.lang.Throwable -> La0
            r13 = 4
            r13 = r0[r13]     // Catch: java.lang.Throwable -> La0
            int r13 = java.lang.Integer.parseInt(r13)     // Catch: java.lang.Throwable -> La0
            r14 = 5
            r0 = r0[r14]     // Catch: java.lang.Throwable -> La0
            int r0 = java.lang.Integer.parseInt(r0)     // Catch: java.lang.Throwable -> La0
            long r14 = (long) r13     // Catch: java.lang.Throwable -> La0
            com.getui.gtc.dim.b.b r4 = com.getui.gtc.dim.b.b.i     // Catch: java.lang.Throwable -> La0
            r16 = r2
            r17 = r3
            long r2 = r4.a     // Catch: java.lang.Throwable -> L9e
            int r18 = (r14 > r2 ? 1 : (r14 == r2 ? 0 : -1))
            if (r18 <= 0) goto L7d
            r4.a = r14     // Catch: java.lang.Throwable -> L9e
        L7d:
            long r2 = r4.f493c     // Catch: java.lang.Throwable -> L9e
            int r14 = (r8 > r2 ? 1 : (r8 == r2 ? 0 : -1))
            if (r14 <= 0) goto L85
            r4.f493c = r8     // Catch: java.lang.Throwable -> L9e
        L85:
            com.getui.gtc.dim.b.b$a r2 = new com.getui.gtc.dim.b.b$a     // Catch: java.lang.Throwable -> L9e
            r2.<init>()     // Catch: java.lang.Throwable -> L9e
            r2.a = r6     // Catch: java.lang.Throwable -> L9e
            r2.b = r8     // Catch: java.lang.Throwable -> L9e
            r2.f494c = r12     // Catch: java.lang.Throwable -> L9e
            r2.d = r11     // Catch: java.lang.Throwable -> L9e
            r2.e = r7     // Catch: java.lang.Throwable -> L9e
            r2.f = r10     // Catch: java.lang.Throwable -> L9e
            r2.g = r13     // Catch: java.lang.Throwable -> L9e
            r2.h = r0     // Catch: java.lang.Throwable -> L9e
            r1.add(r2)     // Catch: java.lang.Throwable -> L9e
            goto Lad
        L9e:
            r0 = move-exception
            goto La5
        La0:
            r0 = move-exception
            r16 = r2
            r17 = r3
        La5:
            com.getui.gtc.dim.e.b.b(r0)     // Catch: java.lang.Throwable -> Lb6
            goto Lad
        La9:
            r16 = r2
            r17 = r3
        Lad:
            int r5 = r5 + 1
            r2 = r16
            r3 = r17
            r4 = 0
            goto L10
        Lb6:
            r0 = move-exception
            com.getui.gtc.dim.e.b.b(r0)
        Lba:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.b.b.d(java.lang.String):java.util.List");
    }

    private static boolean e(String str) {
        try {
            com.getui.gtc.dim.e.d.a(str, 0);
            com.getui.gtc.dim.e.b.a("specific " + str + " p info hit success");
            return true;
        } catch (Throwable unused) {
            com.getui.gtc.dim.e.b.a("specific " + str + " p info hit failed");
            return false;
        }
    }

    private static String f(String str) {
        return new String(Base64.decode(str, 0));
    }

    public final void a(long j) {
        if (this.m) {
            this.j = j;
            synchronized (this) {
                if (b() == 0) {
                    try {
                        this.l = System.currentTimeMillis() + j;
                        d unused = d.a.a;
                        d.a("dim-key-sdk-sync-install-time", (Object) String.valueOf(this.l));
                        com.getui.gtc.dim.e.b.a("dim sys server install time set: " + this.l);
                    } catch (Throwable th) {
                        com.getui.gtc.dim.e.b.b(th);
                    }
                }
            }
        }
        com.getui.gtc.dim.e.b.a("dim sys syncTime set: " + j + ", syncTime: " + this.m);
    }

    public final void a(String str) {
        try {
            for (String str2 : str.split(",")) {
                String[] strArrSplit = str2.split(":");
                String str3 = strArrSplit[0];
                boolean z = true;
                if (Integer.parseInt(strArrSplit[1]) != 1) {
                    z = false;
                }
                if ("dim".equals(str3)) {
                    this.f = z;
                } else if ("xp".equals(str3)) {
                    this.g = z;
                } else if ("du".equals(str3)) {
                    this.h = z;
                } else if ("st".equals(str3)) {
                    this.m = z;
                }
            }
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.b(th);
        }
        com.getui.gtc.dim.e.b.a("dim sys globalHC policy set: ".concat(String.valueOf(str)));
    }

    public final void a(String str, a aVar) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.k.put(str, aVar);
        com.getui.gtc.dim.e.b.a("dim sys globalHC set: " + str + " : " + aVar);
    }

    /* JADX WARN: Code restructure failed: missing block: B:29:0x009c, code lost:
    
        if (r2.f <= 0) goto L58;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x00a1, code lost:
    
        if (r2.f > 3) goto L58;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x00a5, code lost:
    
        if (r2.f != 1) goto L36;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x00ab, code lost:
    
        if (com.getui.gtc.dim.b.b.C0064b.a(r3) != false) goto L58;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00b0, code lost:
    
        if (r2.f != 2) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00b6, code lost:
    
        if (com.getui.gtc.dim.b.b.C0064b.a(r3) != false) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x00bc, code lost:
    
        if (r2.g <= 0) goto L47;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x00c5, code lost:
    
        if (r13.b >= r2.g) goto L47;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x00c7, code lost:
    
        com.getui.gtc.dim.e.b.a("check filed condition : " + r14 + " , 4 not passed, " + r13.b);
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x00e0, code lost:
    
        return false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x00e1, code lost:
    
        r9 = b();
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x00e7, code lost:
    
        if (r9 != 0) goto L50;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x00e9, code lost:
    
        r9 = com.getui.gtc.dim.e.d.a(com.getui.gtc.base.GtcProvider.context().getPackageName(), 0).firstInstallTime;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x00f9, code lost:
    
        if (r2.h <= 0) goto L56;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x0106, code lost:
    
        if ((r3 - r9) >= (r2.h * 86400000)) goto L56;
     */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x0108, code lost:
    
        com.getui.gtc.dim.e.b.a("check filed condition : " + r14 + " , 5 not passed, " + r9);
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x011f, code lost:
    
        return false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x0120, code lost:
    
        com.getui.gtc.dim.e.b.a("check filed condition : " + r14 + " , passed");
     */
    /* JADX WARN: Code restructure failed: missing block: B:57:0x0134, code lost:
    
        return true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:58:0x0135, code lost:
    
        com.getui.gtc.dim.e.b.a("check filed condition : " + r14 + " , 3 not passed");
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x0149, code lost:
    
        return false;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    final boolean c(java.lang.String r14) {
        /*
            Method dump skipped, instruction units count: 373
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.b.b.c(java.lang.String):boolean");
    }
}
