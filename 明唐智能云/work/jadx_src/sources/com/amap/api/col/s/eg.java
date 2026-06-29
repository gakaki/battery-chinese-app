package com.amap.api.col.s;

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
public class eg {
    static boolean a = false;
    static int b = 20;
    private static int c = 20;
    private static WeakReference<eb> d;
    private static int e;

    /* JADX INFO: compiled from: StatisticsManager.java */
    static class a extends ey {
        static int a = 1;
        static int b = 2;
        static int c = 3;
        private Context d;
        private ef f;
        private int g;
        private List<ef> h;

        a(Context context, int i) {
            this.d = context;
            this.g = i;
        }

        a(Context context, int i, List<ef> list) {
            this(context, i);
            this.h = list;
        }

        a(Context context, int i, ef efVar) {
            this(context, i);
            this.f = efVar;
        }

        @Override // com.amap.api.col.s.ey
        public final void a() {
            Throwable th;
            int i = this.g;
            if (i == 1) {
                try {
                    if (this.d != null && this.f != null) {
                        synchronized (eg.class) {
                            if (this.d != null && this.f != null) {
                                eg.a(this.d, this.f.a());
                                return;
                            }
                            return;
                        }
                    }
                    return;
                } catch (Throwable th2) {
                    df.c(th2, "stm", "as");
                    return;
                }
            }
            if (i != 2) {
                if (i == 3) {
                    try {
                        if (this.d == null) {
                            return;
                        }
                        eb ebVarA = eh.a(eg.d);
                        eh.a(this.d, ebVarA, dd.h, 1000, OtherConstant.IMG_MAX_SIZE, "2");
                        if (ebVarA.g == null) {
                            ebVarA.g = new ei(new em(this.d, new ej(new en(new ep()))));
                        }
                        ebVarA.h = 3600000;
                        if (TextUtils.isEmpty(ebVarA.i)) {
                            ebVarA.i = "cKey";
                        }
                        if (ebVarA.f == null) {
                            ebVarA.f = new et(this.d, ebVarA.h, ebVarA.i, new eq(ebVarA.a, new er(this.d, eg.a, eg.c * 1024, eg.b * 1024, "staticUpdate", eg.e * 1024)));
                        }
                        ec.a(ebVarA);
                        return;
                    } catch (Throwable th3) {
                        df.c(th3, "stm", "usd");
                        return;
                    }
                }
                return;
            }
            try {
                synchronized (eg.class) {
                    if (this.h != null && this.d != null) {
                        ByteArrayOutputStream byteArrayOutputStream = null;
                        byte[] byteArray = new byte[0];
                        try {
                            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                            try {
                                for (ef efVar : this.h) {
                                    if (efVar != null) {
                                        byteArrayOutputStream2.write(efVar.a());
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
                                    df.c(th, "stm", "aStB");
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
                        eg.a(this.d, byteArray);
                    }
                }
            } catch (Throwable th8) {
                df.c(th8, "stm", "apb");
            }
        }
    }

    public static synchronized void a(ef efVar, Context context) {
        ex.a().b(new a(context, a.a, efVar));
    }

    public static synchronized void a(List<ef> list, Context context) {
        if (list != null) {
            try {
                if (list.size() != 0) {
                    ex.a().b(new a(context, a.b, list));
                }
            } catch (Throwable unused) {
            }
        }
    }

    public static void a(Context context) {
        ex.a().b(new a(context, a.c));
    }

    static /* synthetic */ void a(Context context, byte[] bArr) throws IOException {
        eb ebVarA = eh.a(d);
        eh.a(context, ebVarA, dd.h, 1000, OtherConstant.IMG_MAX_SIZE, "2");
        if (ebVarA.e == null) {
            ebVarA.e = new dj();
        }
        try {
            ec.a(Integer.toString(new Random().nextInt(100)) + Long.toString(System.nanoTime()), bArr, ebVarA);
        } catch (Throwable th) {
            df.c(th, "stm", "wts");
        }
    }
}
