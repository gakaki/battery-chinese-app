package com.getui.gtc.h;

import com.getui.gtc.base.http.Request;
import com.getui.gtc.base.http.Response;
import com.getui.gtc.e.c;
import com.getui.gtc.entity.a;
import java.io.File;

/* JADX INFO: loaded from: classes2.dex */
public final class b {
    public static void a(a.C0071a c0071a, String str) throws Exception {
        if (a(c0071a)) {
            throw new RuntimeException("The download request is unusual, too many times in a short time");
        }
        Response responseExecute = d.a.newCall(new Request.Builder().url(c0071a.h).method("GET").logFlags(1).build()).execute();
        if (responseExecute.body() == null) {
            throw new RuntimeException("can not save file, body is null");
        }
        responseExecute.body().file(new File(str));
    }

    private static boolean a(a.C0071a c0071a) {
        int iC = c.a.a.b.c(c0071a.a);
        long jB = c.a.a.b.b(c0071a.a);
        long jCurrentTimeMillis = System.currentTimeMillis();
        boolean z = true;
        if (iC >= 10) {
            iC = -1;
            jB = jCurrentTimeMillis;
        } else {
            long j = jCurrentTimeMillis - jB;
            if (iC >= 0) {
                if (j > 3600000) {
                    jB = jCurrentTimeMillis;
                    iC = 0;
                } else {
                    iC++;
                }
                z = false;
            } else if (j > 3600000) {
                jB = jCurrentTimeMillis;
                iC = 0;
            }
        }
        c.a.a.b.a(c0071a.a, jB, iC);
        return z;
    }
}
