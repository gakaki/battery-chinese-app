package com.huawei.hms.framework.network.grs.g;

import android.content.Context;
import android.os.SystemClock;
import android.text.TextUtils;
import com.huawei.hms.framework.common.IoUtils;
import com.huawei.hms.framework.common.Logger;
import com.huawei.hms.framework.network.grs.GrsBaseInfo;
import java.io.IOException;
import java.io.InputStream;
import java.util.Map;
import java.util.concurrent.Callable;
import javax.net.ssl.HttpsURLConnection;

/* JADX INFO: loaded from: classes2.dex */
public class f extends a implements Callable<d> {
    private static final String i = "f";

    public f(String str, int i2, c cVar, Context context, String str2, GrsBaseInfo grsBaseInfo) {
        super(str, i2, cVar, context, str2, grsBaseInfo, null);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    /* JADX WARN: Not initialized variable reg: 9, insn: 0x0116: MOVE (r6 I:??[OBJECT, ARRAY]) = (r9 I:??[OBJECT, ARRAY]), block:B:62:0x0116 */
    @Override // java.util.concurrent.Callable
    public d call() throws Throwable {
        HttpsURLConnection httpsURLConnection;
        HttpsURLConnection httpsURLConnectionA;
        long j;
        long jCurrentTimeMillis;
        long jElapsedRealtime;
        Logger.i(i, "Get call execute");
        long jCurrentTimeMillis2 = 0;
        HttpsURLConnection httpsURLConnection2 = null;
        InputStream inputStream = null;
        byte[] bArr = null;
        try {
            try {
                try {
                    jElapsedRealtime = SystemClock.elapsedRealtime();
                    try {
                        jCurrentTimeMillis2 = System.currentTimeMillis();
                        httpsURLConnectionA = com.huawei.hms.framework.network.grs.h.f.a.a(c(), a(), e());
                    } catch (IOException e) {
                        e = e;
                        httpsURLConnectionA = null;
                    }
                } catch (IOException e2) {
                    e = e2;
                    httpsURLConnectionA = null;
                    j = 0;
                }
                try {
                } catch (IOException e3) {
                    e = e3;
                    long j2 = jCurrentTimeMillis2;
                    jCurrentTimeMillis2 = jElapsedRealtime;
                    j = j2;
                    long jElapsedRealtime2 = SystemClock.elapsedRealtime();
                    jCurrentTimeMillis = System.currentTimeMillis();
                    Logger.w(i, "RequestCallable run task catch IOException", e);
                    this.a = new d(e, jElapsedRealtime2 - jCurrentTimeMillis2);
                    if (httpsURLConnectionA != null) {
                        try {
                            httpsURLConnectionA.disconnect();
                        } catch (RuntimeException unused) {
                            jCurrentTimeMillis2 = j;
                            Logger.w(i, "RequestCallableV1 disconnect HttpsURLConnection catch RuntimeException");
                        } catch (Throwable unused2) {
                            jCurrentTimeMillis2 = j;
                            Logger.w(i, "RequestCallableV1 disconnect HttpsURLConnection catch Throwable");
                        }
                    }
                    jCurrentTimeMillis2 = j;
                }
                if (httpsURLConnectionA == null) {
                    Logger.w(i, "create HttpsURLConnection instance by url return null.");
                    if (httpsURLConnectionA != null) {
                        try {
                            httpsURLConnectionA.disconnect();
                        } catch (RuntimeException unused3) {
                            Logger.w(i, "RequestCallableV1 disconnect HttpsURLConnection catch RuntimeException");
                        } catch (Throwable unused4) {
                            Logger.w(i, "RequestCallableV1 disconnect HttpsURLConnection catch Throwable");
                        }
                    }
                    return null;
                }
                httpsURLConnectionA.setRequestMethod("GET");
                String strA = b() != null ? b().a() : "";
                if (TextUtils.isEmpty(strA)) {
                    strA = "&";
                }
                httpsURLConnectionA.setRequestProperty("If-None-Match", strA);
                httpsURLConnectionA.connect();
                int responseCode = httpsURLConnectionA.getResponseCode();
                if (responseCode == 200) {
                    try {
                        inputStream = httpsURLConnectionA.getInputStream();
                        byte[] byteArray = IoUtils.toByteArray(inputStream);
                        IoUtils.closeSecure(inputStream);
                        bArr = byteArray;
                    } catch (Throwable th) {
                        IoUtils.closeSecure(inputStream);
                        throw th;
                    }
                }
                Map headerFields = httpsURLConnectionA.getHeaderFields();
                httpsURLConnectionA.disconnect();
                long jElapsedRealtime3 = SystemClock.elapsedRealtime();
                jCurrentTimeMillis = System.currentTimeMillis();
                this.a = new d(responseCode, headerFields, bArr == null ? new byte[0] : bArr, jElapsedRealtime3 - jElapsedRealtime);
                if (httpsURLConnectionA != null) {
                    try {
                        httpsURLConnectionA.disconnect();
                    } catch (RuntimeException unused5) {
                        Logger.w(i, "RequestCallableV1 disconnect HttpsURLConnection catch RuntimeException");
                    } catch (Throwable unused6) {
                        Logger.w(i, "RequestCallableV1 disconnect HttpsURLConnection catch Throwable");
                    }
                }
                this.a.b(c());
                this.a.a(d());
                this.a.b(jCurrentTimeMillis2);
                this.a.a(jCurrentTimeMillis);
                if (b() != null) {
                    b().a(this.a);
                }
                return this.a;
            } catch (Throwable th2) {
                th = th2;
                if (httpsURLConnection2 != null) {
                    try {
                        httpsURLConnection2.disconnect();
                    } catch (RuntimeException unused7) {
                        Logger.w(i, "RequestCallableV1 disconnect HttpsURLConnection catch RuntimeException");
                    } catch (Throwable unused8) {
                        Logger.w(i, "RequestCallableV1 disconnect HttpsURLConnection catch Throwable");
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            httpsURLConnection2 = httpsURLConnection;
        }
    }
}
