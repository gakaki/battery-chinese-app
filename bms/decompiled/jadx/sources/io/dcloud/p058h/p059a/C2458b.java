package io.dcloud.p058h.p059a;

import android.content.Context;
import io.dcloud.p058h.p059a.p060c.AbstractC2459a;
import io.dcloud.p058h.p059a.p061d.C2460a;
import java.io.File;

/* JADX INFO: renamed from: io.dcloud.h.a.b */
/* JADX INFO: loaded from: classes.dex */
public class C2458b {

    /* JADX INFO: renamed from: a */
    private static boolean f6273a = false;

    /* JADX INFO: renamed from: a */
    public static C2460a m6420a(AbstractC2459a.c cVar, Context context, String str, String str2, String str3, String str4) {
        m6421a(context);
        return new C2460a(cVar, context, str, str2, str3, str4);
    }

    /* JADX INFO: renamed from: a */
    private static void m6421a(Context context) {
        File[] fileArrListFiles;
        if (f6273a) {
            return;
        }
        f6273a = true;
        if (context != null) {
            try {
                long jCurrentTimeMillis = System.currentTimeMillis() - 604800000;
                File file = new File(context.getCacheDir().getAbsolutePath() + "/dcloud_ad/img/");
                if (!file.isDirectory() || (fileArrListFiles = file.listFiles()) == null || fileArrListFiles.length <= 0) {
                    return;
                }
                for (File file2 : fileArrListFiles) {
                    if (file2.lastModified() < jCurrentTimeMillis) {
                        file2.delete();
                    }
                }
            } catch (Exception unused) {
            }
        }
    }
}
