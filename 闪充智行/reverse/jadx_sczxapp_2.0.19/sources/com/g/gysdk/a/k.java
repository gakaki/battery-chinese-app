package com.g.gysdk.a;

import android.text.TextUtils;
import com.g.gysdk.a.l;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class k {
    private final Map<String, String> a;
    private final l b;

    private static class a {
        private static final k a = new k();
    }

    private k() {
        HashMap map = new HashMap();
        this.a = map;
        this.b = new l.a().b("gysdk").a(aj.a("gy.cs") + "/api.php?format=json&t=1").e("GY-3.2.0.0").c(d.e).d(d.h).a();
        Map<String, String> mapA = j.a(d.b, "gysdk");
        if (mapA != null) {
            map.putAll(mapA);
        }
    }

    public static void a() {
        try {
            k kVar = a.a;
            kVar.b.a(g());
            kVar.b.a(new m() { // from class: com.g.gysdk.a.k.1
                @Override // com.g.gysdk.a.m
                public void a(Exception exc) {
                    ap.c("dyc update net failed: ", exc);
                    if (exc instanceof IOException) {
                        String strB = k.this.b.b();
                        String strSubstring = strB.substring(0, strB.indexOf("/api.php?format=json&t=1"));
                        if (aj.a("gy.cs", strSubstring)) {
                            String strA = aj.a("gy.cs");
                            ap.c("dyc update failed witch " + strSubstring + ", retry with " + strA);
                            k.this.b.a(strA + "/api.php?format=json&t=1");
                            k.a();
                        }
                    }
                }

                @Override // com.g.gysdk.a.m
                public void a(String str) {
                    StringBuilder sb = new StringBuilder("dyc update error, cause: ");
                    if (str == null) {
                        str = "null";
                    }
                    sb.append(str);
                    ap.c(sb.toString());
                }

                @Override // com.g.gysdk.a.m
                public void a(Map<String, String> map, Map<String, String> map2) {
                    StringBuilder sb = new StringBuilder("dyc update from:");
                    sb.append(map == null ? "null" : map.toString());
                    sb.append(" to:");
                    sb.append(map2 != null ? map2.toString() : "null");
                    ap.a(sb.toString());
                    String strB = k.this.b.b();
                    aj.b("gy.cs", strB.substring(0, strB.indexOf("/api.php?format=json&t=1")));
                    if (map2 != null) {
                        k.this.a.clear();
                        k.this.a.putAll(map2);
                    }
                    k.this.b.a(k.g());
                }
            });
            Map<String, String> mapA = j.a(d.b, kVar.b);
            if (mapA != null) {
                kVar.a.clear();
                kVar.a.putAll(mapA);
            }
        } catch (Throwable th) {
            ap.e("dyc update error", th);
        }
    }

    public static long b() {
        try {
            String str = a.a.a.get("sdk.gy.offline.data.max");
            if (TextUtils.isEmpty(str)) {
                return 2000L;
            }
            return Long.parseLong(str);
        } catch (Throwable th) {
            ap.e("sdk.gy.offline.data.max error", th);
            return 2000L;
        }
    }

    public static long c() {
        try {
            String str = a.a.a.get("sdk.gy.register.interval");
            if (TextUtils.isEmpty(str)) {
                return 86400L;
            }
            return Long.parseLong(str);
        } catch (Throwable th) {
            ap.e("sdk.gy.register.interval error", th);
            return 86400L;
        }
    }

    public static boolean d() {
        try {
            String str = a.a.a.get("sdk.gy.prelogin.enable");
            if (TextUtils.isEmpty(str)) {
                return true;
            }
            return Boolean.parseBoolean(str);
        } catch (Throwable th) {
            ap.e("sdk.gy.prelogin.enable error", th);
            return true;
        }
    }

    public static long e() {
        try {
            String str = a.a.a.get("sdk.gy.prelogin.interval");
            if (TextUtils.isEmpty(str)) {
                return 86400L;
            }
            return Long.parseLong(str);
        } catch (Throwable th) {
            ap.e("sdk.gy.prelogin.interval error", th);
            return 86400L;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long g() {
        try {
            String str = a.a.a.get("sdk.gy.config.interval");
            if (TextUtils.isEmpty(str)) {
                return 43200000L;
            }
            return Long.parseLong(str);
        } catch (Throwable th) {
            ap.e("sdk.gy.config.interval error", th);
            return 43200000L;
        }
    }
}
