package com.getui.gtc.a;

import android.text.TextUtils;
import com.getui.gtc.e.c;
import com.getui.gtc.i.d.b;
import com.google.mlkit.common.MlKitException;
import java.text.NumberFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class d implements b {
    private String a;
    private boolean b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f478c = 10000;

    @Override // java.lang.Runnable
    public final void run() {
        Map<String, String> mapA = com.getui.gtc.f.c.a(43200000L, (com.getui.gtc.f.e) null);
        if (mapA != null && mapA.size() > 0) {
            try {
                if (mapA.containsKey("sdk.gtc.type301.enable")) {
                    this.b = Boolean.parseBoolean(mapA.get("sdk.gtc.type301.enable"));
                }
            } catch (Exception e) {
                com.getui.gtc.i.c.a.b(e);
            }
            try {
                if (mapA.containsKey("sdk.gtc.type301.interval")) {
                    this.f478c = Long.parseLong(mapA.get("sdk.gtc.type301.interval")) * 1000;
                }
            } catch (Exception e2) {
                com.getui.gtc.i.c.a.b(e2);
            }
        }
        if (!this.b) {
            com.getui.gtc.i.c.a.b("type 301 is not enabled");
            return;
        }
        String str = c.a.a.a.a;
        if (!TextUtils.isEmpty(str)) {
            try {
                String[] strArrSplit = str.split("\n");
                if (System.currentTimeMillis() - new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.CHINA).parse(strArrSplit[0].split("\\|")[0]).getTime() > 604800000 || strArrSplit.length > 300) {
                    c.a.a.a.d("");
                    com.getui.gtc.i.c.a.a("type 301 clean stored samples");
                }
            } catch (Exception e3) {
                com.getui.gtc.i.c.a.b("type 301 clean samples error: " + e3.toString());
            }
        }
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.CHINA);
        StringBuilder sb = new StringBuilder();
        sb.append(a.a(simpleDateFormat.format(new Date())));
        sb.append("|");
        sb.append(a.a(com.getui.gtc.c.b.d));
        sb.append("|");
        sb.append(a.a(com.getui.gtc.c.b.a));
        sb.append("|android|");
        com.getui.gtc.i.d.b unused = b.C0073b.a;
        Calendar calendar = Calendar.getInstance();
        double d = ((double) (calendar.get(15) + calendar.get(16))) / 3600000.0d;
        NumberFormat numberInstance = NumberFormat.getNumberInstance();
        numberInstance.setMaximumFractionDigits(2);
        sb.append(a.a(numberInstance.format(d)));
        String string = sb.toString();
        com.getui.gtc.e.d dVar = c.a.a.a;
        if (!TextUtils.isEmpty(string)) {
            if (!TextUtils.isEmpty(dVar.a)) {
                string = dVar.a + "\n" + string;
            }
            if (dVar.a(7, string)) {
                dVar.a = string;
            }
        }
        this.a = c.a.a.a.a;
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (jCurrentTimeMillis - c.a.a.a.f519c < this.f478c) {
                return;
            }
            com.getui.gtc.h.a.a(this.a, MlKitException.LOW_LIGHT_IMAGE_CAPTURE_PROCESSING_FAILURE);
            com.getui.gtc.e.d dVar2 = c.a.a.a;
            if (dVar2.a(6, jCurrentTimeMillis)) {
                dVar2.f519c = jCurrentTimeMillis;
            }
            c.a.a.a.d("");
        } catch (Exception e4) {
            com.getui.gtc.i.c.a.c("type 301 report error: " + e4.toString());
        }
    }
}
