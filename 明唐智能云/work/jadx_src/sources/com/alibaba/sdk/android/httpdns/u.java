package com.alibaba.sdk.android.httpdns;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.core.app.NotificationCompat;
import com.xiaomi.mipush.sdk.Constants;
import java.net.SocketTimeoutException;

/* JADX INFO: loaded from: classes.dex */
public class u {
    private static SharedPreferences a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static a f232a = a.ENABLE;
    private static boolean d = false;
    private static long e = 0;
    private static volatile int g = 0;
    private static volatile int h = 0;
    private static boolean l = false;

    enum a {
        ENABLE,
        PRE_DISABLE,
        DISABLE
    }

    static synchronized String a(s sVar) {
        try {
            if (sVar != s.QUERY_HOST && sVar != s.SNIFF_HOST) {
                return (sVar == s.QUERY_SCHEDULE_CENTER || sVar == s.SNIFF_SCHEDULE_CENTER) ? null : null;
            }
            if (f232a != a.ENABLE && f232a != a.PRE_DISABLE) {
                if (sVar == s.QUERY_HOST) {
                    return null;
                }
                return f.f212a[g];
            }
            return f.f212a[g];
        } catch (Exception e2) {
            e2.printStackTrace();
            return null;
        }
    }

    static synchronized void a(Context context) {
        if (!d) {
            synchronized (u.class) {
                if (!d) {
                    if (context != null) {
                        a = context.getSharedPreferences("httpdns_config_cache", 0);
                    }
                    l = a.getBoolean(NotificationCompat.CATEGORY_STATUS, false);
                    g = a.getInt("activiate_ip_index", 0);
                    h = g;
                    e = a.getLong("disable_modified_time", 0L);
                    if (System.currentTimeMillis() - e >= 86400000) {
                        d(false);
                    }
                    f232a = l ? a.DISABLE : a.ENABLE;
                    d = true;
                }
            }
        }
    }

    static synchronized void a(String str, String str2, long j) {
        try {
            b(str, str2, j);
            reportHttpDnsSuccess(str, 1);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        if (f232a != a.ENABLE && str2 != null && str2.equals(f.f212a[g])) {
            StringBuilder sb = new StringBuilder();
            sb.append(f232a == a.DISABLE ? "Disable " : "Pre_disable ");
            sb.append("mode finished. Enter enable mode.");
            i.f(sb.toString());
            f232a = a.ENABLE;
            d(false);
            t.a().g();
            h = g;
        }
    }

    static synchronized void a(String str, String str2, Throwable th) {
        try {
            a(str2, th);
            if (a(th) && str2 != null && str2.equals(f.f212a[g])) {
                h();
                if (h == g) {
                    t.a().c(false);
                    n.a().c();
                }
                if (f232a == a.ENABLE) {
                    f232a = a.PRE_DISABLE;
                    i.f("enter pre_disable mode");
                } else if (f232a == a.PRE_DISABLE) {
                    f232a = a.DISABLE;
                    i.f("enter disable mode");
                    d(true);
                    h(str);
                    t.a().g(str);
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    private static void a(String str, Throwable th) {
        try {
            com.alibaba.sdk.android.httpdns.d.b bVarA = com.alibaba.sdk.android.httpdns.d.b.a();
            if (bVarA != null) {
                int iA = com.alibaba.sdk.android.httpdns.d.c.a(th);
                bVarA.a(str, String.valueOf(iA), com.alibaba.sdk.android.httpdns.d.c.m111a(th), com.alibaba.sdk.android.httpdns.d.c.a(), com.alibaba.sdk.android.httpdns.net64.a.a().i() ? 1 : 0);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    private static boolean a(Throwable th) {
        if (th instanceof SocketTimeoutException) {
            return true;
        }
        if (th instanceof h) {
            h hVar = (h) th;
            if (hVar.getErrorCode() == 403 && hVar.getMessage().equals("ServiceLevelDeny")) {
                return true;
            }
        }
        return false;
    }

    static void b(int i) {
        if (a == null || i < 0 || i >= f.f212a.length) {
            return;
        }
        g = i;
        SharedPreferences.Editor editorEdit = a.edit();
        editorEdit.putInt("activiate_ip_index", i);
        editorEdit.putLong("activiated_ip_index_modified_time", System.currentTimeMillis());
        editorEdit.commit();
    }

    private static void b(String str, String str2, long j) {
        try {
            com.alibaba.sdk.android.httpdns.d.b bVarA = com.alibaba.sdk.android.httpdns.d.b.a();
            if (bVarA != null) {
                bVarA.b(str2, j, com.alibaba.sdk.android.httpdns.d.c.a());
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    static synchronized void d(boolean z) {
        if (l != z) {
            l = z;
            if (a != null) {
                SharedPreferences.Editor editorEdit = a.edit();
                editorEdit.putBoolean(NotificationCompat.CATEGORY_STATUS, l);
                editorEdit.putLong("disable_modified_time", System.currentTimeMillis());
                editorEdit.commit();
            }
        }
    }

    static synchronized boolean e() {
        return l;
    }

    private static void h() {
        g = g == f.f212a.length + (-1) ? 0 : g + 1;
        b(g);
    }

    private static void h(String str) {
        try {
            com.alibaba.sdk.android.httpdns.d.b bVarA = com.alibaba.sdk.android.httpdns.d.b.a();
            if (bVarA != null) {
                String strM118d = n.a().m118d();
                int length = g;
                if (length == 0) {
                    length = f.f212a.length;
                }
                int i = length - 1;
                int length2 = i == 0 ? f.f212a.length - 1 : i - 1;
                if (i < 0 || i >= f.f212a.length || length2 < 0 || length2 >= f.f212a.length) {
                    return;
                }
                String str2 = f.f212a[i];
                bVarA.b(str, strM118d, f.f212a[length2] + Constants.ACCEPT_TIME_SEPARATOR_SP + str2);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    static void i() {
        b(0);
        h = g;
        t.a().c(true);
    }

    static void j() {
        t.a().c(true);
    }

    public static void reportHttpDnsSuccess(String str, int i) {
        try {
            com.alibaba.sdk.android.httpdns.d.b bVarA = com.alibaba.sdk.android.httpdns.d.b.a();
            if (bVarA != null) {
                bVarA.a(str, i, com.alibaba.sdk.android.httpdns.d.c.a(), com.alibaba.sdk.android.httpdns.b.b.m98a() ? 1 : 0);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }
}
