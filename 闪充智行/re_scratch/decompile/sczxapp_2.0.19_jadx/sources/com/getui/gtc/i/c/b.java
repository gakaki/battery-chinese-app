package com.getui.gtc.i.c;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.text.TextUtils;
import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.util.CommonUtil;
import com.getui.gtc.e.c;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.text.SimpleDateFormat;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.GZIPOutputStream;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class b {
    private static final AtomicBoolean a = new AtomicBoolean(false);

    private static File a() {
        return new File(CommonUtil.getExternalFilesDir(GtcProvider.context()), GtcProvider.context().getPackageName() + "-online.properties");
    }

    private static JSONObject a(String str) {
        JSONObject jSONObjectA;
        int i;
        boolean z;
        try {
            a.a("update file log config:".concat(String.valueOf(str)));
            jSONObjectA = c.a.a.a.a();
            i = 0;
            z = jSONObjectA != null && jSONObjectA.length() > 0;
        } catch (Throwable th) {
            a.c(th);
        }
        if (TextUtils.isEmpty(str)) {
            if (z) {
                a().delete();
                c.a.a.a.a((JSONObject) null);
                a.a("file log clear old config and properties");
            }
            return null;
        }
        if (z && jSONObjectA.optString("dycConfig").equals(str)) {
            a.a("file log same config");
            return jSONObjectA;
        }
        c.a.a.a.a((JSONObject) null);
        a().delete();
        a.a("file log clear old config and properties");
        String[] strArrSplit = str.split("\\|");
        if (strArrSplit.length < 8) {
            throw new IllegalStateException("file log dyc error");
        }
        JSONObject jSONObject = new JSONObject();
        String[] strArrSplit2 = strArrSplit[0].split(",");
        String str2 = com.getui.gtc.c.b.d;
        int length = strArrSplit2.length;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                break;
            }
            String str3 = strArrSplit2[i2];
            if (!TextUtils.isEmpty(str3) && str3.equals(str2)) {
                jSONObject.put("gtcid", str2);
                break;
            }
            i2++;
        }
        String[] strArrSplit3 = strArrSplit[1].split(",");
        String strB = b(GtcProvider.context());
        int length2 = strArrSplit3.length;
        while (true) {
            if (i >= length2) {
                break;
            }
            String str4 = strArrSplit3[i];
            if (!TextUtils.isEmpty(str4) && str4.equals(strB)) {
                jSONObject.put("cid", strB);
                break;
            }
            i++;
        }
        if (!jSONObject.has("gtcid") && !jSONObject.has("cid")) {
            a.a("file upload not match cur user");
            return null;
        }
        long time = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault()).parse(strArrSplit[2]).getTime();
        long j = Long.parseLong(strArrSplit[3]);
        if (j <= 0) {
            a.a("file upload interval=" + j + " not valid");
        }
        jSONObject.put("allowMobile", "1".equals(strArrSplit[6]));
        jSONObject.put("startTime", time);
        jSONObject.put("interval", j);
        jSONObject.put("suffixes", strArrSplit[4]);
        jSONObject.put("enableKeys", strArrSplit[5]);
        jSONObject.put("url", strArrSplit[7]);
        if (a(jSONObject)) {
            jSONObject.put("lastModified", a().lastModified());
        }
        jSONObject.put("dycConfig", str);
        c.a.a.a.a(jSONObject);
        a.a("save file log dyc to db: " + jSONObject.toString());
        return jSONObject;
    }

    public static void a(Map<String, String> map) {
        String str;
        String strConcat;
        try {
            if (a.getAndSet(true)) {
                return;
            }
            final JSONObject jSONObjectA = a(map != null ? map.get("sdk.gtc.fileLog.upload") : null);
            if (jSONObjectA != null && jSONObjectA.length() != 0) {
                final long jOptLong = jSONObjectA.optLong("startTime");
                String strOptString = jSONObjectA.optString("gtcid");
                String strOptString2 = jSONObjectA.optString("cid");
                final long jCurrentTimeMillis = System.currentTimeMillis();
                if (jCurrentTimeMillis >= jOptLong && jCurrentTimeMillis <= 604800000 + jOptLong) {
                    if ((!TextUtils.isEmpty(strOptString) && strOptString.equals(com.getui.gtc.c.b.d)) || (!TextUtils.isEmpty(strOptString2) && strOptString2.equals(b(GtcProvider.context())))) {
                        if (CommonUtil.isAppDebugEnable()) {
                            strConcat = "file log upload is debug, disallow";
                        } else {
                            boolean zOptBoolean = jSONObjectA.optBoolean("allowMobile");
                            if (a(zOptBoolean)) {
                                File fileA = a();
                                long jOptLong2 = jSONObjectA.optLong("lastModified");
                                if (jOptLong2 == 0 || jOptLong2 != fileA.lastModified()) {
                                    if (!a(jSONObjectA)) {
                                        return;
                                    }
                                    jSONObjectA.put("lastModified", fileA.lastModified());
                                    c.a.a.a.a(jSONObjectA);
                                }
                                if (jCurrentTimeMillis - jSONObjectA.optLong("reportTime") < jSONObjectA.optLong("interval") * 1000) {
                                    a.c("file log report time not expired");
                                    return;
                                }
                                Thread thread = new Thread(new Runnable() { // from class: com.getui.gtc.i.c.b.1
                                    /* JADX WARN: Removed duplicated region for block: B:105:0x02d6 A[Catch: all -> 0x02ec, TryCatch #5 {all -> 0x02ec, blocks: (B:102:0x02cd, B:103:0x02d0, B:105:0x02d6, B:106:0x02e9, B:62:0x023d, B:63:0x0240, B:65:0x0246, B:83:0x028b, B:85:0x0291), top: B:133:0x02cd }] */
                                    /* JADX WARN: Removed duplicated region for block: B:133:0x02cd A[EXC_TOP_SPLITTER, SYNTHETIC] */
                                    /* JADX WARN: Unreachable blocks removed: 1, instructions: 1 */
                                    @Override // java.lang.Runnable
                                    /*
                                        Code decompiled incorrectly, please refer to instructions dump.
                                        To view partially-correct add '--show-bad-code' argument
                                    */
                                    public final void run() {
                                        /*
                                            Method dump skipped, instruction units count: 828
                                            To view this dump add '--comments-level debug' option
                                        */
                                        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.i.c.b.AnonymousClass1.run():void");
                                    }
                                });
                                thread.setName("GTC_fileLogUploadThread");
                                thread.start();
                                return;
                            }
                            strConcat = "file log upload network is not allowed, allowMobile:".concat(String.valueOf(zOptBoolean));
                        }
                        a.b(strConcat);
                        return;
                    }
                    a().delete();
                    str = "file log upload gtcid or cid changed";
                }
                a.a("current time is not in file log upload time range");
                a().delete();
                return;
            }
            str = "file log upload no dyc config in db";
            a.a(str);
        } catch (Throwable th) {
            a.c(th);
        }
    }

    private static boolean a(JSONObject jSONObject) {
        FileOutputStream fileOutputStream = null;
        try {
            long jOptLong = jSONObject.optLong("startTime");
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (jCurrentTimeMillis >= jOptLong && jCurrentTimeMillis <= jOptLong + 604800000) {
                String[] strArrSplit = jSONObject.optString("enableKeys").split(",");
                StringBuilder sb = new StringBuilder();
                for (String str : strArrSplit) {
                    if (!TextUtils.isEmpty(str)) {
                        sb.append(str);
                        sb.append(com.alipay.sdk.m.p.a.h);
                        sb.append("true\n");
                    }
                }
                if (sb.length() == 0) {
                    return false;
                }
                FileOutputStream fileOutputStream2 = new FileOutputStream(a(), false);
                try {
                    fileOutputStream2.write(sb.toString().getBytes());
                    fileOutputStream2.flush();
                    a.a("file log write enableKeys success.");
                    try {
                        fileOutputStream2.close();
                        return true;
                    } catch (Throwable th) {
                        a.c(th);
                        return true;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    fileOutputStream = fileOutputStream2;
                    try {
                        a.c(th);
                        return false;
                    } finally {
                        if (fileOutputStream != null) {
                            try {
                                fileOutputStream.close();
                            } catch (Throwable th3) {
                                a.c(th3);
                            }
                        }
                    }
                }
            }
            a.a("current time is not in file log upload time range");
            return false;
        } catch (Throwable th4) {
            th = th4;
        }
    }

    private static boolean a(boolean z) {
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) GtcProvider.context().getSystemService("connectivity")).getActiveNetworkInfo();
            if (activeNetworkInfo == null || !activeNetworkInfo.isAvailable()) {
                return false;
            }
            if (!z) {
                if (activeNetworkInfo.getType() != 1) {
                    return false;
                }
            }
            return true;
        } catch (Throwable unused) {
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static File b(File file) {
        FileOutputStream fileOutputStream;
        FileInputStream fileInputStream;
        GZIPOutputStream gZIPOutputStream;
        if (!file.exists()) {
            return null;
        }
        File file2 = new File(file + ".zip");
        try {
            fileInputStream = new FileInputStream(file);
            try {
                fileOutputStream = new FileOutputStream(file2);
                try {
                    gZIPOutputStream = new GZIPOutputStream(fileOutputStream);
                    try {
                        byte[] bArr = new byte[2048];
                        while (true) {
                            int i = fileInputStream.read(bArr);
                            if (i == -1) {
                                try {
                                    gZIPOutputStream.close();
                                    fileOutputStream.close();
                                    fileInputStream.close();
                                    return file2;
                                } catch (Throwable th) {
                                    th.printStackTrace();
                                    return file2;
                                }
                            }
                            gZIPOutputStream.write(bArr, 0, i);
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        try {
                            th.printStackTrace();
                            if (gZIPOutputStream != null) {
                                try {
                                } catch (Throwable th3) {
                                    return null;
                                }
                            }
                            return null;
                        } finally {
                            if (gZIPOutputStream != null) {
                                try {
                                    gZIPOutputStream.close();
                                } catch (Throwable th32) {
                                    th32.printStackTrace();
                                }
                            }
                            if (fileOutputStream != null) {
                                fileOutputStream.close();
                            }
                            if (fileInputStream != null) {
                                fileInputStream.close();
                            }
                        }
                    }
                } catch (Throwable th4) {
                    th = th4;
                    gZIPOutputStream = null;
                }
            } catch (Throwable th5) {
                th = th5;
                fileOutputStream = null;
                gZIPOutputStream = null;
            }
        } catch (Throwable th6) {
            th = th6;
            fileOutputStream = null;
            fileInputStream = null;
            gZIPOutputStream = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String b(Context context) {
        String str = "";
        try {
            Class<?> cls = Class.forName("com.igexin.sdk.PushManager");
            Object objInvoke = cls.getDeclaredMethod("getClientid", Context.class).invoke(cls.getDeclaredMethod("getInstance", null).invoke(null, null), context);
            if (objInvoke != null) {
                str = (String) objInvoke;
            }
        } catch (Throwable th) {
            a.a("reflect cid", th);
        }
        a.a("reflect cid:".concat(String.valueOf(str)));
        return str;
    }
}
