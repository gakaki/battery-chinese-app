package com.alibaba.sdk.android.man.crashreporter.a.a.a.b;

import android.os.Build;
import android.os.Process;
import com.alibaba.sdk.android.man.crashreporter.MotuCrashReporter;
import com.alibaba.sdk.android.man.crashreporter.ReporterConfigure;
import com.alibaba.sdk.android.man.crashreporter.e.f;
import com.alibaba.sdk.android.man.crashreporter.e.i;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class a {
    public static final int o = 8192;
    public static int p = 100;
    public static int q = 100;
    public static final int r = 10000;

    public static String a(String... strArr) throws Throwable {
        StringBuilder sb = new StringBuilder();
        BufferedReader bufferedReader = null;
        try {
            BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec(strArr).getInputStream()), 8192);
            while (true) {
                try {
                    String line = bufferedReader2.readLine();
                    if (line == null) {
                        break;
                    }
                    sb.append(line);
                    sb.append("\n");
                } catch (IOException unused) {
                    bufferedReader = bufferedReader2;
                    f.a(bufferedReader);
                } catch (Throwable th) {
                    th = th;
                    bufferedReader = bufferedReader2;
                    f.a(bufferedReader);
                    throw th;
                }
            }
            f.a(bufferedReader2);
        } catch (IOException unused2) {
        } catch (Throwable th2) {
            th = th2;
        }
        return sb.toString();
    }

    public static String f() {
        try {
            FileReader fileReader = new FileReader("/proc/cpuinfo");
            BufferedReader bufferedReader = new BufferedReader(fileReader, 8192);
            f.a(fileReader);
            f.a(bufferedReader);
            return "";
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("read /proc/cpuinfo error.", e);
            return "";
        }
    }

    public static String g() {
        return a("dumpsys", "meminfo", Integer.toString(Process.myPid()));
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v12, types: [boolean] */
    /* JADX WARN: Type inference failed for: r1v13, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r1v15, types: [boolean] */
    /* JADX WARN: Type inference failed for: r1v16 */
    /* JADX WARN: Type inference failed for: r1v17, types: [boolean] */
    /* JADX WARN: Type inference failed for: r1v18 */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v2, types: [java.io.Reader] */
    /* JADX WARN: Type inference failed for: r1v20, types: [int] */
    /* JADX WARN: Type inference failed for: r1v21, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r1v22 */
    /* JADX WARN: Type inference failed for: r1v23, types: [boolean] */
    /* JADX WARN: Type inference failed for: r1v27 */
    /* JADX WARN: Type inference failed for: r1v28 */
    /* JADX WARN: Type inference failed for: r1v29 */
    /* JADX WARN: Type inference failed for: r1v30 */
    /* JADX WARN: Type inference failed for: r1v31 */
    /* JADX WARN: Type inference failed for: r1v32 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v7 */
    /* JADX WARN: Type inference failed for: r1v8, types: [int] */
    public static String a(String str, boolean z) throws Throwable {
        String str2;
        BufferedReader bufferedReader;
        ?? Contains;
        ?? sb;
        ReporterConfigure configure = MotuCrashReporter.getInstance().getConfigure();
        if (configure != null) {
            q = configure.enableSysLogcatMaxCount;
            int i = configure.enableSysLogcatLinkMaxCount;
            p = i;
            if (q == 0 || i == 0) {
                return "";
            }
        }
        int iMyPid = Process.myPid();
        ?? r1 = 0;
         = 0;
        ?? r12 = 0;
        BufferedReader bufferedReader2 = null;
        if (!z || iMyPid <= 0) {
            str2 = null;
        } else {
            str2 = Integer.toString(iMyPid) + "):";
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add("logcat");
        if (i.b((CharSequence) str)) {
            arrayList.add("-b");
            arrayList.add(str);
        }
        int i2 = 0;
        List listAsList = Arrays.asList("-t", Integer.toString(q), "-v", "time");
        int iIndexOf = listAsList.indexOf("-t");
        int i3 = -1;
        if (iIndexOf > -1 && iIndexOf < listAsList.size()) {
            int i4 = iIndexOf + 1;
            int i5 = Integer.parseInt((String) listAsList.get(i4));
            if (Build.VERSION.SDK_INT < 8) {
                listAsList.remove(i4);
                listAsList.remove(iIndexOf);
                listAsList.add("-d");
            }
            i3 = i5;
        }
        if (i3 <= 0) {
            i3 = p;
        }
        com.alibaba.sdk.android.man.crashreporter.a.a.a.b.a.a aVar = new com.alibaba.sdk.android.man.crashreporter.a.a.a.b.a.a(i3);
        arrayList.addAll(listAsList);
        try {
            try {
                bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec((String[]) arrayList.toArray(new String[arrayList.size()])).getInputStream()), 8192);
            } catch (Throwable th) {
                th = th;
            }
        } catch (IOException e) {
            e = e;
        }
        try {
            com.alibaba.sdk.android.man.crashreporter.b.a.e("collectLogCat Retrieving logcat output...");
            if (i.b((CharSequence) str)) {
                while (true) {
                    String line = bufferedReader.readLine();
                    if (line == null || i2 >= (r12 = p)) {
                        break;
                    }
                    if (str2 == null || (sb = line.contains(str2)) != 0) {
                        sb = new StringBuilder();
                        sb.append(line);
                        sb.append("\n");
                        aVar.add(sb.toString());
                    }
                    i2++;
                    r12 = sb;
                }
            } else {
                while (true) {
                    String line2 = bufferedReader.readLine();
                    if (line2 == null || i2 >= (r12 = p)) {
                        break;
                    }
                    if ((str2 == null || (Contains = line2.contains(str2)) != 0) && ((line2.contains("W/") || (Contains = line2.contains("E/")) != 0) && (Contains = line2.contains("com.alibaba.motu.crashreporter")) == 0)) {
                        Contains = new StringBuilder();
                        Contains.append(line2);
                        Contains.append("\n");
                        aVar.add(Contains.toString());
                    }
                    i2++;
                    r12 = Contains;
                }
            }
            f.a(bufferedReader);
            r1 = r12;
        } catch (IOException e2) {
            e = e2;
            bufferedReader2 = bufferedReader;
            com.alibaba.sdk.android.man.crashreporter.b.a.d("MotuLogProber could not retrieve data", e);
            f.a(bufferedReader2);
            r1 = bufferedReader2;
        } catch (Throwable th2) {
            th = th2;
            r1 = bufferedReader;
            f.a((Reader) r1);
            throw th;
        }
        return aVar.toString();
    }
}
