package com.g.gysdk.a;

import android.text.TextUtils;
import com.g.gysdk.GyErrorCode;
import com.g.gysdk.a.aq;
import com.taobao.weex.ui.component.WXImage;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static final AtomicBoolean a = new AtomicBoolean(false);

    public static a a(String str, boolean z, String str2, String str3, String str4) {
        if (str4 == null) {
            str4 = "";
        }
        String strReplace = str4.replace('|', '#').replace('\n', '#').replace('\r', '#');
        if (str3 == null) {
            str3 = "";
        }
        a aVar = new a();
        aVar.b(System.currentTimeMillis());
        ax axVarA = aw.a(-2);
        String str5 = TextUtils.isEmpty(d.h) ? "{GYUID}" : d.h;
        StringBuilder sb = new StringBuilder();
        sb.append(d.e);
        sb.append("|");
        sb.append(d.b().b);
        sb.append("|");
        sb.append(str5);
        sb.append("|");
        sb.append(d.d);
        sb.append("|");
        sb.append(d.f438c);
        sb.append("|");
        sb.append(str);
        sb.append("|");
        sb.append(axVarA.h);
        sb.append("|");
        sb.append(axVarA.i);
        sb.append("|");
        sb.append(aw.e(d.c()));
        sb.append("|");
        sb.append(z);
        sb.append("|");
        if (z) {
            str2 = "200";
        }
        sb.append(str2);
        sb.append("|");
        sb.append(str3);
        sb.append("|");
        sb.append(aVar.b());
        sb.append("|");
        sb.append(strReplace);
        sb.append("|");
        sb.append(aw.f(d.c()));
        sb.append("|");
        sb.append(am.b());
        sb.append("|");
        sb.append(am.a());
        aVar.a(sb.toString());
        return aVar;
    }

    public static void a() {
        if (a.getAndSet(true)) {
            return;
        }
        aq.a(aq.b.Queue, new Runnable() { // from class: com.g.gysdk.a.b.3
            @Override // java.lang.Runnable
            public void run() {
                List<a> listA;
                int i;
                ap.a("handle offline log ...start<<<");
                try {
                    listA = h.b().a(10);
                    ap.a("handle offline log ...total:" + listA.size());
                    i = 0;
                } catch (Throwable th) {
                    ap.e("handle offline log error", th);
                }
                for (a aVar : listA) {
                    i++;
                    ap.a("handle offline log index:" + i + " ... and " + (listA.size() - i) + " left");
                    if (!aVar.e()) {
                        if (!aVar.f()) {
                            ap.e("noGyuid:" + aVar.d());
                            return;
                        }
                        boolean zA = ah.a(aVar);
                        StringBuilder sb = new StringBuilder();
                        sb.append("handle offline log index:");
                        sb.append(i);
                        sb.append(" result:");
                        sb.append(zA ? WXImage.SUCCEED : "failed");
                        ap.a(sb.toString());
                        if (zA) {
                            h.b().a(aVar.a());
                        }
                        ap.a("handle offline log ...done>>>");
                        b.a.set(false);
                    }
                    h.b().a(aVar.a());
                    ap.a("handle offline log index:" + i + " expired, just deleted");
                }
                ap.a("handle offline log ...done>>>");
                b.a.set(false);
            }
        });
    }

    public static void a(final a aVar) {
        aq.a(aq.b.Queue, new Runnable() { // from class: com.g.gysdk.a.b.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    ap.e("handle log ...");
                    long jA = h.b().a(aVar);
                    if (!aVar.f()) {
                        ap.e("noGyuid:" + aVar.d());
                    } else {
                        if (!ah.a(aVar)) {
                            throw new IllegalStateException("upload failed");
                        }
                        h.b().a(jA);
                        b.a();
                    }
                } catch (Throwable th) {
                    ap.e("handle log error", th);
                }
            }
        });
    }

    public static void a(final String str, final GyErrorCode gyErrorCode, final String str2, final String str3) {
        aq.a(aq.b.Queue, new Runnable() { // from class: com.g.gysdk.a.b.2
            @Override // java.lang.Runnable
            public void run() {
                try {
                    ap.a("handle log action " + str + " ...");
                    boolean z = gyErrorCode == GyErrorCode.SUCCESS;
                    a aVarA = b.a(str, z, z ? "200" : String.valueOf(gyErrorCode.value), str2, str3);
                    long jA = h.b().a(aVarA);
                    if (!aVarA.f()) {
                        ap.e("noGyuid:" + aVarA.d());
                    } else {
                        if (!ah.a(aVarA)) {
                            throw new IllegalStateException("upload failed");
                        }
                        h.b().a(jA);
                        b.a();
                    }
                } catch (Throwable th) {
                    ap.e("handle log action " + str + " error", th);
                }
            }
        });
    }
}
