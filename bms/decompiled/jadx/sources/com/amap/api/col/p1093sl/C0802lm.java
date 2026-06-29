package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import io.dcloud.common.util.ExifInterface;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.List;
import java.util.Random;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lm */
/* JADX INFO: compiled from: StatisticsManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0802lm {

    /* JADX INFO: renamed from: a */
    static boolean f2228a = false;

    /* JADX INFO: renamed from: b */
    static int f2229b = 20;

    /* JADX INFO: renamed from: c */
    private static int f2230c = 20;

    /* JADX INFO: renamed from: d */
    private static WeakReference<C0796lg> f2231d;

    /* JADX INFO: renamed from: e */
    private static int f2232e;

    /* JADX INFO: renamed from: a */
    public static synchronized void m3207a(boolean z, int i) {
        f2228a = z;
        f2232e = Math.max(0, i);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.lm$a */
    /* JADX INFO: compiled from: StatisticsManager.java */
    static class a extends AbstractRunnableC0821me {

        /* JADX INFO: renamed from: a */
        static int f2233a = 1;

        /* JADX INFO: renamed from: b */
        static int f2234b = 2;

        /* JADX INFO: renamed from: c */
        static int f2235c = 3;

        /* JADX INFO: renamed from: d */
        private Context f2236d;

        /* JADX INFO: renamed from: e */
        private C0801ll f2237e;

        /* JADX INFO: renamed from: g */
        private int f2238g;

        /* JADX INFO: renamed from: h */
        private List<C0801ll> f2239h;

        a(Context context, int i) {
            this.f2236d = context;
            this.f2238g = i;
        }

        a(Context context, int i, List<C0801ll> list) {
            this(context, i);
            this.f2239h = list;
        }

        a(Context context, int i, C0801ll c0801ll) {
            this(context, i);
            this.f2237e = c0801ll;
        }

        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
        public final void runTask() {
            C0801ll c0801ll;
            Throwable th;
            int i = this.f2238g;
            if (i == 1) {
                try {
                    if (this.f2236d != null && this.f2237e != null) {
                        synchronized (C0802lm.class) {
                            Context context = this.f2236d;
                            if (context != null && (c0801ll = this.f2237e) != null) {
                                C0802lm.m3204a(context, c0801ll.m3201a());
                                return;
                            }
                            return;
                        }
                    }
                    return;
                } catch (Throwable th2) {
                    C0759jx.m2895c(th2, "stm", "as");
                    return;
                }
            }
            if (i != 2) {
                if (i == 3) {
                    try {
                        if (this.f2236d == null) {
                            return;
                        }
                        C0796lg c0796lgM3211a = C0803ln.m3211a(C0802lm.f2231d);
                        C0803ln.m3216a(this.f2236d, c0796lgM3211a, C0757jv.f1887h, 1000, 307200, ExifInterface.GPS_MEASUREMENT_2D);
                        if (c0796lgM3211a.f2205g == null) {
                            c0796lgM3211a.f2205g = new C0804lo(new C0808ls(this.f2236d, new C0805lp(new C0809lt(new C0811lv()))));
                        }
                        c0796lgM3211a.f2206h = 3600000;
                        if (TextUtils.isEmpty(c0796lgM3211a.f2207i)) {
                            c0796lgM3211a.f2207i = "cKey";
                        }
                        if (c0796lgM3211a.f2204f == null) {
                            c0796lgM3211a.f2204f = new C0815lz(this.f2236d, c0796lgM3211a.f2206h, c0796lgM3211a.f2207i, new C0812lw(c0796lgM3211a.f2199a, new C0813lx(this.f2236d, C0802lm.f2228a, C0802lm.f2230c * 1024, C0802lm.f2229b * 1024, "staticUpdate", C0802lm.f2232e * 1024)));
                        }
                        C0797lh.m3184a(c0796lgM3211a);
                        return;
                    } catch (Throwable th3) {
                        C0759jx.m2895c(th3, "stm", "usd");
                        return;
                    }
                }
                return;
            }
            try {
                synchronized (C0802lm.class) {
                    if (this.f2239h != null && this.f2236d != null) {
                        byte[] byteArray = new byte[0];
                        ByteArrayOutputStream byteArrayOutputStream = null;
                        try {
                            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                            try {
                                for (C0801ll c0801ll2 : this.f2239h) {
                                    if (c0801ll2 != null) {
                                        byteArrayOutputStream2.write(c0801ll2.m3201a());
                                    }
                                }
                                byteArray = byteArrayOutputStream2.toByteArray();
                                try {
                                    byteArrayOutputStream2.close();
                                } catch (Throwable th4) {
                                    th = th4;
                                    th.printStackTrace();
                                }
                            } catch (Throwable th5) {
                                th = th5;
                                byteArrayOutputStream = byteArrayOutputStream2;
                                try {
                                    C0759jx.m2895c(th, "stm", "aStB");
                                    if (byteArrayOutputStream != null) {
                                        try {
                                            byteArrayOutputStream.close();
                                        } catch (Throwable th6) {
                                            th = th6;
                                            th.printStackTrace();
                                        }
                                    }
                                } finally {
                                }
                            }
                        } catch (Throwable th7) {
                            th = th7;
                        }
                        C0802lm.m3204a(this.f2236d, byteArray);
                    }
                }
            } catch (Throwable th8) {
                C0759jx.m2895c(th8, "stm", "apb");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m3205a(C0801ll c0801ll, Context context) {
        C0820md.m3332a().m3341a(new a(context, a.f2233a, c0801ll));
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m3206a(List<C0801ll> list, Context context) {
        if (list != null) {
            try {
                if (list.size() != 0) {
                    C0820md.m3332a().m3341a(new a(context, a.f2234b, list));
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public static synchronized void m3209b(List<C0801ll> list, Context context) {
        try {
            List<C0801ll> listM3092b = C0787ky.m3092b();
            if (listM3092b != null && listM3092b.size() > 0) {
                list.addAll(listM3092b);
            }
        } catch (Throwable unused) {
        }
        m3206a(list, context);
    }

    /* JADX INFO: renamed from: a */
    public static void m3203a(Context context) {
        C0820md.m3332a().m3341a(new a(context, a.f2235c));
    }

    /* JADX INFO: renamed from: a */
    static /* synthetic */ void m3204a(Context context, byte[] bArr) throws IOException {
        C0796lg c0796lgM3211a = C0803ln.m3211a(f2231d);
        C0803ln.m3216a(context, c0796lgM3211a, C0757jv.f1887h, 1000, 307200, ExifInterface.GPS_MEASUREMENT_2D);
        if (c0796lgM3211a.f2203e == null) {
            c0796lgM3211a.f2203e = new C0774kl();
        }
        try {
            C0797lh.m3186a(Integer.toString(new Random().nextInt(100)) + Long.toString(System.nanoTime()), bArr, c0796lgM3211a);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "stm", "wts");
        }
    }
}
