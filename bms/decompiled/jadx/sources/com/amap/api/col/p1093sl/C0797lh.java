package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.C0781ks;
import java.io.File;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lh */
/* JADX INFO: compiled from: LogEngine.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0797lh {
    /* JADX INFO: renamed from: a */
    public static void m3186a(String str, byte[] bArr, C0796lg c0796lg) throws Throwable {
        C0781ks c0781ksM2998a;
        OutputStream outputStreamM3034a = null;
        try {
            if (m3187a(c0796lg.f2199a, str)) {
                return;
            }
            File file = new File(c0796lg.f2199a);
            if (!file.exists()) {
                file.mkdirs();
            }
            c0781ksM2998a = C0781ks.m2998a(file, c0796lg.f2200b);
            try {
                c0781ksM2998a.m3024a(c0796lg.f2202d);
                byte[] bArrM2995b = c0796lg.f2203e.m2995b(bArr);
                C0781ks.a aVarM3025b = c0781ksM2998a.m3025b(str);
                outputStreamM3034a = aVarM3025b.m3034a();
                outputStreamM3034a.write(bArrM2995b);
                aVarM3025b.m3035b();
                c0781ksM2998a.m3027c();
                if (outputStreamM3034a != null) {
                    try {
                        outputStreamM3034a.close();
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
                try {
                    c0781ksM2998a.close();
                    return;
                } catch (Throwable th2) {
                    th2.printStackTrace();
                    return;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Throwable th4) {
            th = th4;
            c0781ksM2998a = null;
        }
        if (outputStreamM3034a != null) {
            try {
                outputStreamM3034a.close();
            } catch (Throwable th5) {
                th5.printStackTrace();
            }
        }
        if (c0781ksM2998a != null) {
            try {
                c0781ksM2998a.close();
                throw th;
            } catch (Throwable th6) {
                th6.printStackTrace();
                throw th;
            }
        }
        throw th;
    }

    /* JADX INFO: renamed from: a */
    public static int m3184a(C0796lg c0796lg) {
        C0781ks c0781ks = null;
        try {
            try {
                if (c0796lg.f2204f.m3305d()) {
                    c0796lg.f2204f.mo3226a_(true);
                    C0781ks c0781ksM2998a = C0781ks.m2998a(new File(c0796lg.f2199a), c0796lg.f2200b);
                    try {
                        ArrayList arrayList = new ArrayList();
                        byte[] bArrM3188a = m3188a(c0781ksM2998a, c0796lg, arrayList);
                        if (bArrM3188a != null && bArrM3188a.length != 0) {
                            C0758jw c0758jw = new C0758jw(bArrM3188a, c0796lg.f2201c);
                            C0784kv.m3055a();
                            JSONObject jSONObject = new JSONObject(new String(C0784kv.m3057a(c0758jw).f2185a));
                            if (jSONObject.has("code") && jSONObject.getInt("code") == 1) {
                                if (c0796lg.f2204f != null && bArrM3188a != null) {
                                    c0796lg.f2204f.mo3225a_(bArrM3188a.length);
                                }
                                if (c0796lg.f2204f.mo2783a() < Integer.MAX_VALUE) {
                                    m3185a(c0781ksM2998a, arrayList);
                                } else {
                                    try {
                                        c0781ksM2998a.m3029d();
                                    } catch (Throwable th) {
                                        C0759jx.m2895c(th, "ofm", "dlo");
                                    }
                                }
                                return bArrM3188a.length;
                            }
                            c0781ks = c0781ksM2998a;
                        }
                        try {
                            c0781ksM2998a.close();
                        } catch (Throwable th2) {
                            th2.printStackTrace();
                        }
                        return -1;
                    } catch (Throwable th3) {
                        th = th3;
                        c0781ks = c0781ksM2998a;
                        try {
                            C0759jx.m2895c(th, "leg", "uts");
                            if (c0781ks != null) {
                                c0781ks.close();
                            }
                            return -1;
                        } catch (Throwable th4) {
                            if (c0781ks != null) {
                                try {
                                    c0781ks.close();
                                } catch (Throwable th5) {
                                    th5.printStackTrace();
                                }
                            }
                            throw th4;
                        }
                    }
                }
            } catch (Throwable th6) {
                th6.printStackTrace();
            }
        } catch (Throwable th7) {
            th = th7;
        }
        if (c0781ks != null) {
            c0781ks.close();
        }
        return -1;
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m3188a(C0781ks c0781ks, C0796lg c0796lg, List<String> list) {
        try {
            File fileM3026b = c0781ks.m3026b();
            if (fileM3026b != null && fileM3026b.exists()) {
                int length = 0;
                for (String str : fileM3026b.list()) {
                    if (str.contains(".0")) {
                        String str2 = str.split("\\.")[0];
                        byte[] bArrM3217a = C0803ln.m3217a(c0781ks, str2);
                        length += bArrM3217a.length;
                        list.add(str2);
                        if (length > c0796lg.f2204f.mo2783a()) {
                            break;
                        }
                        c0796lg.f2205g.mo3219b(bArrM3217a);
                    }
                }
                if (length <= 0) {
                    return null;
                }
                return c0796lg.f2205g.m3222a();
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "leg", "gCo");
        }
        return new byte[0];
    }

    /* JADX INFO: renamed from: a */
    private static void m3185a(C0781ks c0781ks, List<String> list) {
        if (c0781ks != null) {
            try {
                Iterator<String> it = list.iterator();
                while (it.hasNext()) {
                    c0781ks.m3028c(it.next());
                }
                c0781ks.close();
            } catch (Throwable th) {
                C0759jx.m2895c(th, "ofm", "dlo");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m3187a(String str, String str2) {
        try {
            return new File(str, str2 + ".0").exists();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "leg", "fet");
            return false;
        }
    }
}
