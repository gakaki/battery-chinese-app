package c.t.m.g;

import android.content.SharedPreferences;
import com.taobao.weex.el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Observable;
import java.util.Observer;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class r0 implements Observer {
    public static volatile String g = "";
    public static volatile String h = "";
    public static volatile String i = "";
    public static String j = d4.a + "?get_c3";
    public static final HashMap<String, String> k = new HashMap<>();
    public static volatile r0 l = null;
    public volatile ConcurrentHashMap<String, String> b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile ConcurrentHashMap<String, List<p0>> f171c;
    public HashMap<Class<?>, Object> a = new HashMap<>();
    public volatile boolean d = false;
    public AtomicBoolean e = new AtomicBoolean(true);
    public AtomicBoolean f = new AtomicBoolean(true);

    public r0() {
        this.b = null;
        this.f171c = null;
        HashMap<String, String> map = k;
        this.b = new ConcurrentHashMap<>(((map.size() * 4) / 3) + 1);
        this.f171c = new ConcurrentHashMap<>(((map.size() * 4) / 3) + 1);
        this.a.put(String.class, "");
        this.a.put(Integer.class, Integer.MIN_VALUE);
        this.a.put(Float.class, Float.valueOf(Float.MIN_VALUE));
        this.a.put(Double.class, Double.valueOf(Double.MIN_VALUE));
        this.a.put(Long.class, Long.MIN_VALUE);
        this.a.put(Boolean.class, Boolean.FALSE);
        c();
    }

    public static void a(String str, String str2) {
        g = str;
        i = str2;
        b("app_version", str2);
    }

    public static void b(String str, String str2) throws IllegalStateException {
        k.put(str, str2);
    }

    public static void f(String str) {
        h = str;
    }

    public final void c() {
        try {
            d();
            e();
        } catch (Throwable th) {
            u4.a("TxCC", "initFromSp error.", th);
        }
    }

    public final void d() {
        SharedPreferences sharedPreferencesB = s0.a().b();
        if (sharedPreferencesB == null) {
            return;
        }
        String str = (String) f5.a(sharedPreferencesB, "app_version", (Object) "");
        u4.a("TxCC", "tagVer:" + i + ",spVer:" + str);
        if (i.length() <= 0 || i.equals(str)) {
            return;
        }
        u4.a("TxCC", "clear sp > pre:" + str + ",now:" + i);
        sharedPreferencesB.edit().clear().apply();
        f5.b(sharedPreferencesB, "app_version", (Object) i);
    }

    public void e() {
        if (s0.a().b() == null) {
            u4.a("TxCC", "---> read xml: failed,not init finish!");
            return;
        }
        Iterator<String> it = k.keySet().iterator();
        while (it.hasNext()) {
            g(it.next());
        }
        this.d = true;
        a();
        u4.a("TxCC", "---> read xml:" + this.b.toString());
    }

    public final void g(String str) {
        if (k.get(str) == null) {
            return;
        }
        try {
            SharedPreferences sharedPreferencesB = s0.a().b();
            if (sharedPreferencesB != null) {
                this.b.put(str, sharedPreferencesB.getString(str, a(str)));
            }
        } catch (Throwable th) {
            u4.a("TxCC", "update set value error [" + str + Operators.ARRAY_END_STR, th);
        }
    }

    @Override // java.util.Observer
    public void update(Observable observable, Object obj) {
        String str = obj == null ? null : (String) obj;
        if (str == null || str.length() == 0) {
            return;
        }
        String str2 = "update [" + str + "] : " + this.b.get(str) + " --> ";
        g(str);
        u4.a("TxCC", str2 + this.b.get(str));
        List<p0> list = this.f171c.get(str);
        if (list == null || list.isEmpty()) {
            return;
        }
        Iterator<p0> it = list.iterator();
        while (it.hasNext()) {
            it.next().a(str);
        }
    }

    public static synchronized r0 b() {
        if (l == null) {
            synchronized (r0.class) {
                l = new r0();
            }
        }
        return l;
    }

    public void f() {
        this.f171c.clear();
    }

    public static void a(HashMap<String, String> map) {
        b("cc_version", "-1");
        b("cc_req_interval", "10800000");
        b("last_pull_time", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        b("list_valid_model", "");
        b("list_valid_sdk_int", "");
        for (String str : map.keySet()) {
            b(str, map.get(str));
        }
    }

    public int c(String str) {
        return ((Integer) a(str, Integer.class)).intValue();
    }

    public boolean b(String str) {
        return ((Boolean) a(str, Boolean.class)).booleanValue();
    }

    public final Object b(String str, Class<?> cls) {
        if (cls == Integer.class) {
            return Integer.valueOf(Integer.parseInt(str));
        }
        if (cls == Long.class) {
            return Long.valueOf(Long.parseLong(str));
        }
        if (cls == Boolean.class) {
            return Boolean.valueOf(Boolean.parseBoolean(str));
        }
        if (cls == Float.class) {
            return Float.valueOf(Float.parseFloat(str));
        }
        return cls == Double.class ? Double.valueOf(Double.parseDouble(str)) : str;
    }

    public long d(String str) {
        return ((Long) a(str, Long.class)).longValue();
    }

    public final Object a(String str, Class<?> cls) {
        if (!this.d) {
            c();
        }
        if (this.a.containsKey(cls)) {
            String strReplace = this.b.get(str);
            if (strReplace == null || strReplace.length() == 0) {
                strReplace = k.get(str);
            }
            if (strReplace == null) {
                strReplace = "";
            }
            if (!this.e.get() || !this.f.get()) {
                if (strReplace.contains("[f]")) {
                    strReplace = strReplace.replace("[f]", "");
                } else {
                    return b(k.get(str), cls);
                }
            }
            try {
                try {
                    return b(strReplace, cls);
                } catch (Throwable unused) {
                    return this.a.get(cls);
                }
            } catch (Throwable unused2) {
                return b(k.get(str), cls);
            }
        }
        throw new IllegalStateException("The property \"" + str + "\" don't support class type \"" + cls.toString() + "\"");
    }

    public String e(String str) {
        return (String) a(str, String.class);
    }

    public final String a(String str) {
        HashMap<String, String> map = k;
        if (map.containsKey(str)) {
            return map.get(str);
        }
        throw new NullPointerException("Not exists property name \"" + str + "\"");
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:13:0x0044
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1182)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    public final void a() {
        /*
            r8 = this;
            java.lang.String r0 = ";"
            r1 = 0
            r2 = 1
            java.util.concurrent.ConcurrentHashMap<java.lang.String, java.lang.String> r3 = r8.b     // Catch: java.lang.Throwable -> L44
            java.lang.String r4 = "list_valid_model"
            java.lang.Object r3 = r3.get(r4)     // Catch: java.lang.Throwable -> L44
            java.lang.String r3 = (java.lang.String) r3     // Catch: java.lang.Throwable -> L44
            boolean r4 = c.t.m.g.b5.a(r3)     // Catch: java.lang.Throwable -> L44
            if (r4 == 0) goto L1a
            java.util.concurrent.atomic.AtomicBoolean r3 = r8.e     // Catch: java.lang.Throwable -> L44
            r3.getAndSet(r2)     // Catch: java.lang.Throwable -> L44
            goto L49
        L1a:
            java.lang.String r4 = c.t.m.g.g5.g()     // Catch: java.lang.Throwable -> L44
            java.lang.String r5 = " "
            java.lang.String r6 = ""
            java.lang.String r4 = r4.replace(r5, r6)     // Catch: java.lang.Throwable -> L44
            java.lang.String[] r3 = r3.split(r0)     // Catch: java.lang.Throwable -> L44
            java.util.concurrent.atomic.AtomicBoolean r5 = r8.e     // Catch: java.lang.Throwable -> L44
            r5.getAndSet(r1)     // Catch: java.lang.Throwable -> L44
            int r5 = r3.length     // Catch: java.lang.Throwable -> L44
            r6 = 0
        L31:
            if (r6 >= r5) goto L49
            r7 = r3[r6]     // Catch: java.lang.Throwable -> L44
            boolean r7 = r4.equalsIgnoreCase(r7)     // Catch: java.lang.Throwable -> L44
            if (r7 == 0) goto L41
            java.util.concurrent.atomic.AtomicBoolean r3 = r8.e     // Catch: java.lang.Throwable -> L44
            r3.getAndSet(r2)     // Catch: java.lang.Throwable -> L44
            goto L49
        L41:
            int r6 = r6 + 1
            goto L31
        L44:
            java.util.concurrent.atomic.AtomicBoolean r3 = r8.e
            r3.getAndSet(r2)
        L49:
            java.util.concurrent.ConcurrentHashMap<java.lang.String, java.lang.String> r3 = r8.b     // Catch: java.lang.Throwable -> L82
            java.lang.String r4 = "list_valid_sdk_int"
            java.lang.Object r3 = r3.get(r4)     // Catch: java.lang.Throwable -> L82
            java.lang.String r3 = (java.lang.String) r3     // Catch: java.lang.Throwable -> L82
            boolean r4 = c.t.m.g.b5.a(r3)     // Catch: java.lang.Throwable -> L82
            if (r4 == 0) goto L5f
            java.util.concurrent.atomic.AtomicBoolean r0 = r8.f     // Catch: java.lang.Throwable -> L82
            r0.getAndSet(r2)     // Catch: java.lang.Throwable -> L82
            goto L87
        L5f:
            int r4 = android.os.Build.VERSION.SDK_INT     // Catch: java.lang.Throwable -> L82
            java.lang.String r4 = java.lang.Integer.toString(r4)     // Catch: java.lang.Throwable -> L82
            java.lang.String[] r0 = r3.split(r0)     // Catch: java.lang.Throwable -> L82
            java.util.concurrent.atomic.AtomicBoolean r3 = r8.f     // Catch: java.lang.Throwable -> L82
            r3.getAndSet(r1)     // Catch: java.lang.Throwable -> L82
            int r3 = r0.length     // Catch: java.lang.Throwable -> L82
        L6f:
            if (r1 >= r3) goto L87
            r5 = r0[r1]     // Catch: java.lang.Throwable -> L82
            boolean r5 = r4.equalsIgnoreCase(r5)     // Catch: java.lang.Throwable -> L82
            if (r5 == 0) goto L7f
            java.util.concurrent.atomic.AtomicBoolean r0 = r8.f     // Catch: java.lang.Throwable -> L82
            r0.getAndSet(r2)     // Catch: java.lang.Throwable -> L82
            goto L87
        L7f:
            int r1 = r1 + 1
            goto L6f
        L82:
            java.util.concurrent.atomic.AtomicBoolean r0 = r8.f
            r0.getAndSet(r2)
        L87:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.r0.a():void");
    }
}
