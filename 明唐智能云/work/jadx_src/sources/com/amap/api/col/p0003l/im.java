package com.amap.api.col.p0003l;

import android.content.Context;
import android.text.TextUtils;
import com.mtxny.ibms.constant.OtherConstant;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.List;
import java.util.Random;

/* JADX INFO: compiled from: StatisticsManager.java */
/* JADX INFO: loaded from: classes.dex */
public class im {
    static boolean a = false;
    static int b = 20;
    private static int c = 20;
    private static WeakReference<ig> d;
    private static int e;

    public static synchronized void a(boolean z, int i) {
        a = z;
        e = Math.max(0, i);
    }

    /* JADX INFO: compiled from: StatisticsManager.java */
    static class a extends je {
        static int a = 1;
        static int b = 2;
        static int c = 3;
        private Context d;
        private il e;
        private int g;
        private List<il> h;

        a(Context context, int i) {
            this.d = context;
            this.g = i;
        }

        a(Context context, int i, List<il> list) {
            this(context, i);
            this.h = list;
        }

        a(Context context, int i, il ilVar) {
            this(context, i);
            this.e = ilVar;
        }

        @Override // com.amap.api.col.p0003l.je
        public final void runTask() {
            Throwable th;
            int i = this.g;
            if (i == 1) {
                try {
                    if (this.d != null && this.e != null) {
                        synchronized (im.class) {
                            if (this.d != null && this.e != null) {
                                im.a(this.d, this.e.a());
                                return;
                            }
                            return;
                        }
                    }
                    return;
                } catch (Throwable th2) {
                    gy.b(th2, "stm", "as");
                    return;
                }
            }
            if (i != 2) {
                if (i == 3) {
                    try {
                        if (this.d == null) {
                            return;
                        }
                        ig igVarA = in.a(im.d);
                        in.a(this.d, igVarA, gw.h, 1000, OtherConstant.IMG_MAX_SIZE, "2");
                        if (igVarA.g == null) {
                            igVarA.g = new io(new is(this.d, new ip(new it(new iv()))));
                        }
                        igVarA.h = 3600000;
                        if (TextUtils.isEmpty(igVarA.i)) {
                            igVarA.i = "cKey";
                        }
                        if (igVarA.f == null) {
                            igVarA.f = new iz(this.d, igVarA.h, igVarA.i, new iw(igVarA.a, new ix(this.d, im.a, im.c * 1024, im.b * 1024, "staticUpdate", im.e * 1024)));
                        }
                        ih.a(igVarA);
                        return;
                    } catch (Throwable th3) {
                        gy.b(th3, "stm", "usd");
                        return;
                    }
                }
                return;
            }
            try {
                synchronized (im.class) {
                    if (this.h != null && this.d != null) {
                        ByteArrayOutputStream byteArrayOutputStream = null;
                        byte[] byteArray = new byte[0];
                        try {
                            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                            try {
                                for (il ilVar : this.h) {
                                    if (ilVar != null) {
                                        byteArrayOutputStream2.write(ilVar.a());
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
                                    gy.b(th, "stm", "aStB");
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
                        im.a(this.d, byteArray);
                    }
                }
            } catch (Throwable th8) {
                gy.b(th8, "stm", "apb");
            }
        }
    }

    public static synchronized void a(il ilVar, Context context) {
        jd.a().a(new a(context, a.a, ilVar));
    }

    public static synchronized void a(List<il> list, Context context) {
        if (list != null) {
            try {
                if (list.size() != 0) {
                    jd.a().a(new a(context, a.b, list));
                }
            } catch (Throwable unused) {
            }
        }
    }

    public static synchronized void b(List<il> list, Context context) {
        try {
            List<il> listB = hz.b();
            if (listB != null && listB.size() > 0) {
                list.addAll(listB);
            }
        } catch (Throwable unused) {
        }
        a(list, context);
    }

    public static void a(Context context) {
        jd.a().a(new a(context, a.c));
    }

    static /* synthetic */ void a(Context context, byte[] bArr) throws IOException {
        ig igVarA = in.a(d);
        in.a(context, igVarA, gw.h, 1000, OtherConstant.IMG_MAX_SIZE, "2");
        if (igVarA.e == null) {
            igVarA.e = new hm();
        }
        try {
            ih.a(Integer.toString(new Random().nextInt(100)) + Long.toString(System.nanoTime()), bArr, igVarA);
        } catch (Throwable th) {
            gy.b(th, "stm", "wts");
        }
    }
}
