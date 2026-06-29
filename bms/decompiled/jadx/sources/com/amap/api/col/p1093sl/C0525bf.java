package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import java.io.File;
import java.io.IOException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bf */
/* JADX INFO: compiled from: OfflineMapRemoveTask.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0525bf {

    /* JADX INFO: renamed from: a */
    private Context f419a;

    public C0525bf(Context context) {
        this.f419a = context;
    }

    /* JADX INFO: renamed from: a */
    public final void m1108a(C0517ay c0517ay) {
        m1106b(c0517ay);
    }

    /* JADX INFO: renamed from: b */
    private boolean m1106b(C0517ay c0517ay) {
        if (c0517ay != null) {
            String pinyin = c0517ay.getPinyin();
            boolean zM1105a = m1105a(pinyin, this.f419a, "vmap/");
            if (pinyin.equals("quanguogaiyaotu")) {
                pinyin = "quanguo";
            }
            boolean z = true;
            boolean z2 = m1105a(pinyin, this.f419a, "map/") || zM1105a;
            if (!m1107b(C0542bw.m1202b(c0517ay.getUrl()), this.f419a, "map/") && !z2) {
                z = false;
            }
            if (z) {
                c0517ay.m989i();
                return z;
            }
            c0517ay.m988h();
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1105a(String str, Context context, String str2) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        String strM1560b = C0598dy.m1560b(context);
        try {
            File file = new File(strM1560b + str2 + str + ".dat");
            if (file.exists()) {
                if (!C0542bw.m1205b(file)) {
                    return false;
                }
            }
            try {
                C0542bw.m1201a(strM1560b + str2);
                C0542bw.m1204b(str, context);
                return true;
            } catch (IOException e) {
                e.printStackTrace();
                return false;
            } catch (Exception e2) {
                e2.printStackTrace();
                return false;
            }
        } catch (IOException e3) {
            e3.printStackTrace();
            return false;
        } catch (Exception e4) {
            e4.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: b */
    private static boolean m1107b(String str, Context context, String str2) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        String strM1532a = C0598dy.m1532a(context);
        try {
            File file = new File(strM1532a + str2 + str);
            if (file.exists()) {
                if (!C0542bw.m1205b(file)) {
                    return false;
                }
            }
            try {
                C0542bw.m1201a(strM1532a + str2);
                C0542bw.m1204b(str, context);
                return true;
            } catch (IOException e) {
                e.printStackTrace();
                return false;
            } catch (Exception e2) {
                e2.printStackTrace();
                return false;
            }
        } catch (IOException e3) {
            e3.printStackTrace();
            return false;
        } catch (Exception e4) {
            e4.printStackTrace();
            return false;
        }
    }
}
