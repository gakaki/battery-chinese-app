package com.getui.gtc.dim.b;

import android.os.Build;
import android.text.TextUtils;
import android.util.Base64;
import com.getui.gtc.dim.AppDataProvider;
import com.getui.gtc.dim.Caller;
import com.getui.gtc.dim.DimSource;
import com.getui.gtc.dim.b.d;
import com.taobao.weex.el.parse.Operators;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
abstract class f {
    static final List<String> a = Arrays.asList("dim-2-1-21-5", "dim-2-1-21-3", "dim-2-1-21-1");
    AppDataProvider e;
    String f;
    private volatile int k;
    private volatile String r;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f495c = 0;
    int d = 1;
    private int m = 3;
    private final int[] n = {-1, 33};
    private volatile boolean s = true;
    final Map<String, Integer> b = new HashMap();
    private final Map<String, Integer> g = new HashMap();
    private final List<String> i = new ArrayList();
    private final List<String> j = new ArrayList();
    private final Map<String, String> h = new HashMap();
    private final Map<String, Boolean> o = new HashMap(4);
    private final List<String> p = new ArrayList();
    private final List<String> q = new ArrayList();
    private final Map<String, Boolean> l = new HashMap();

    /* JADX INFO: renamed from: com.getui.gtc.dim.b.f$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] a;

        static {
            int[] iArr = new int[Caller.values().length];
            a = iArr;
            try {
                iArr[Caller.PUSH.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                a[Caller.IDO.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                a[Caller.GY.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                a[Caller.WUS.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                a[Caller.ONEID.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    f() {
    }

    private static boolean a(boolean z, String str) {
        if (z && "*".equals(str)) {
            return true;
        }
        int i = Build.VERSION.SDK_INT;
        for (String str2 : str.split("#")) {
            if (str2.contains(Operators.SUB)) {
                String[] strArrSplit = str2.split(Operators.SUB);
                if (strArrSplit.length == 2 && i >= Integer.parseInt(strArrSplit[0]) && i <= Integer.parseInt(strArrSplit[1])) {
                    return true;
                }
            } else if (String.valueOf(i).equals(str2)) {
                return true;
            }
        }
        return false;
    }

    private static String b(Caller caller) {
        if (caller == null) {
            return "";
        }
        int i = AnonymousClass1.a[caller.ordinal()];
        return i != 1 ? i != 2 ? i != 3 ? i != 4 ? i != 5 ? "" : "oneid" : "wus" : "gy" : "ido" : "gt";
    }

    public static boolean h(String str) {
        if (!TextUtils.isEmpty(str)) {
            str.hashCode();
            switch (str) {
                case "dim-2-1-21-1":
                case "dim-2-1-21-2":
                case "dim-2-1-21-3":
                case "dim-2-1-21-5":
                    return true;
            }
        }
        return false;
    }

    private static boolean i(String str) {
        try {
            Class.forName(str);
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    private Boolean j(String str) {
        try {
            if (this.l.containsKey(str)) {
                return this.l.get(str);
            }
            d unused = d.a.a;
            h hVarA = d.a(str);
            Boolean bool = hVarA != null ? (Boolean) hVarA.a : null;
            com.getui.gtc.dim.e.b.a("dim sys callable from db : " + str + " : " + bool);
            this.l.put(str, bool);
            return bool;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a("callable", th);
            return null;
        }
    }

    public int a() {
        return this.m;
    }

    public void a(int i) {
        this.m = i;
        com.getui.gtc.dim.e.b.a("dim sys busi enable set: ".concat(String.valueOf(i)));
    }

    public void a(AppDataProvider appDataProvider) {
        this.e = appDataProvider;
        com.getui.gtc.dim.e.b.a("dim sys app data provider set: ".concat(String.valueOf(appDataProvider)));
    }

    public void a(Caller caller) {
        if (caller != null) {
            synchronized (this) {
                this.k |= caller.index;
            }
        }
        com.getui.gtc.dim.e.b.a("dim sys gtc init caller set: ".concat(String.valueOf(caller)));
    }

    public void a(String str, int i) {
        if (str.equalsIgnoreCase(Build.BRAND)) {
            this.n[0] = i;
        } else if (str.equals("dim-2-2-0-1")) {
            this.n[1] = i;
        }
        com.getui.gtc.dim.e.b.a("dim sys pm policy set: " + str + " : " + i);
    }

    /* JADX WARN: Code restructure failed: missing block: B:12:0x0037, code lost:
    
        if (r6.j.contains(r8 + ":" + b(r7)) == false) goto L13;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    final boolean a(com.getui.gtc.dim.Caller r7, java.lang.String r8) {
        /*
            r6 = this;
            java.lang.String r0 = " : "
            r1 = 0
            if (r7 == 0) goto L93
            com.getui.gtc.dim.Caller r2 = com.getui.gtc.dim.Caller.UNKNOWN
            if (r7 == r2) goto L93
            int r2 = r6.k
            boolean r2 = r7.containAt(r2)
            if (r2 == 0) goto L93
            java.util.List<java.lang.String> r2 = r6.j     // Catch: java.lang.Throwable -> L8f
            boolean r2 = r2.isEmpty()     // Catch: java.lang.Throwable -> L8f
            java.lang.String r3 = ":"
            if (r2 != 0) goto L39
            java.util.List<java.lang.String> r2 = r6.j     // Catch: java.lang.Throwable -> L8f
            java.lang.StringBuilder r4 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L8f
            r4.<init>()     // Catch: java.lang.Throwable -> L8f
            r4.append(r8)     // Catch: java.lang.Throwable -> L8f
            r4.append(r3)     // Catch: java.lang.Throwable -> L8f
            java.lang.String r5 = b(r7)     // Catch: java.lang.Throwable -> L8f
            r4.append(r5)     // Catch: java.lang.Throwable -> L8f
            java.lang.String r4 = r4.toString()     // Catch: java.lang.Throwable -> L8f
            boolean r2 = r2.contains(r4)     // Catch: java.lang.Throwable -> L8f
            if (r2 != 0) goto L93
        L39:
            int r2 = r6.m     // Catch: java.lang.Throwable -> L8f
            r4 = 1
            r2 = r2 & r4
            if (r2 != 0) goto L45
            java.lang.String r7 = "dim sys ig ca"
            com.getui.gtc.dim.e.b.a(r7)     // Catch: java.lang.Throwable -> L8f
            return r4
        L45:
            com.getui.gtc.dim.b.a r2 = com.getui.gtc.dim.b.a.a(r8)     // Catch: java.lang.Throwable -> L8f
            if (r2 == 0) goto L8e
            java.lang.StringBuilder r5 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L8f
            r5.<init>()     // Catch: java.lang.Throwable -> L8f
            java.lang.String r2 = r2.a     // Catch: java.lang.Throwable -> L8f
            r5.append(r2)     // Catch: java.lang.Throwable -> L8f
            r5.append(r3)     // Catch: java.lang.Throwable -> L8f
            java.lang.String r2 = r7.name()     // Catch: java.lang.Throwable -> L8f
            r5.append(r2)     // Catch: java.lang.Throwable -> L8f
            java.lang.String r2 = r5.toString()     // Catch: java.lang.Throwable -> L8f
            java.lang.Boolean r2 = r6.j(r2)     // Catch: java.lang.Throwable -> L8f
            java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L8f
            java.lang.String r5 = "dim sys get callable "
            r3.<init>(r5)     // Catch: java.lang.Throwable -> L8f
            r3.append(r7)     // Catch: java.lang.Throwable -> L8f
            r3.append(r0)     // Catch: java.lang.Throwable -> L8f
            r3.append(r8)     // Catch: java.lang.Throwable -> L8f
            r3.append(r0)     // Catch: java.lang.Throwable -> L8f
            r3.append(r2)     // Catch: java.lang.Throwable -> L8f
            java.lang.String r7 = r3.toString()     // Catch: java.lang.Throwable -> L8f
            com.getui.gtc.dim.e.b.a(r7)     // Catch: java.lang.Throwable -> L8f
            if (r2 == 0) goto L8e
            boolean r7 = r2.booleanValue()     // Catch: java.lang.Throwable -> L8f
            if (r7 == 0) goto L8d
            goto L8e
        L8d:
            return r1
        L8e:
            return r4
        L8f:
            r7 = move-exception
            com.getui.gtc.dim.e.b.b(r7)
        L93:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.b.f.a(com.getui.gtc.dim.Caller, java.lang.String):boolean");
    }

    final boolean a(String str) {
        try {
            return this.i.contains(str);
        } catch (Throwable unused) {
            return false;
        }
    }

    public boolean a(String str, Caller caller, boolean z) {
        this.l.put(str + ":" + caller.name(), Boolean.valueOf(z));
        d unused = d.a.a;
        d.a(str + ":" + caller.name(), Boolean.valueOf(z));
        com.getui.gtc.dim.e.b.a("dim sys callable set: " + str + " : " + caller + " : " + z);
        return true;
    }

    public boolean a(String str, String str2) {
        if (Caller.valueOf(str2) == Caller.IDO) {
            return this.s;
        }
        com.getui.gtc.dim.e.b.a("dim sys gbdExecutable get always true");
        return true;
    }

    final int b(String str) {
        Integer num = 0;
        if (!TextUtils.isEmpty(str) && (num = this.g.get(str)) == null) {
            num = this.g.get("dim-2-2-0-1");
        }
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    public Boolean b(String str, String str2) {
        if (!TextUtils.isEmpty(str2)) {
            return j(str + ":" + Caller.valueOf(str2).name());
        }
        for (Caller caller : Caller.values()) {
            if (caller.containAt(this.k)) {
                Boolean boolJ = j(str + ":" + caller.name());
                if (boolJ == null || boolJ.booleanValue()) {
                    return Boolean.TRUE;
                }
            }
        }
        return Boolean.FALSE;
    }

    public void b(int i) {
        this.f495c = i;
        com.getui.gtc.dim.e.b.a("dim sys trace enable set: ".concat(String.valueOf(i)));
    }

    public void b(String str, int i) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.b.put(str, Integer.valueOf(i));
        com.getui.gtc.dim.e.b.a("dim sys globalAllow set: " + str + " : " + i);
    }

    final boolean b() {
        int i = this.n[0];
        return i >= 0 ? Build.VERSION.SDK_INT >= i : Build.VERSION.SDK_INT >= this.n[1];
    }

    public boolean b(String str, Caller caller, boolean z) {
        if (caller != Caller.IDO || i("com.igexin.sdk.PushManager") || i("com.g.gysdk.GYManager") || !i("com.getui.gs.sdk.GsManager")) {
            com.getui.gtc.dim.e.b.a("dim sys gbdExecutable set ignored");
            return false;
        }
        this.s = z;
        com.getui.gtc.dim.e.b.a("dim sys gbdExecutable set: ".concat(String.valueOf(z)));
        return true;
    }

    public int c() {
        return this.k;
    }

    public void c(int i) {
        this.d = i;
        com.getui.gtc.dim.e.b.a("dim sys trace hw oaid enable set: ".concat(String.valueOf(i)));
    }

    public void c(String str) {
        if (str != null) {
            try {
                if (str.contains(new String(Base64.decode("Y29tLmdldHVpLmd0Yy5leHRlbnNpb24uZGlzdHJpYnV0aW9uLmdkaS5zdHViLlB1c2hFeHRlbnNpb24=", 2)))) {
                    this.f = str;
                }
            } catch (Throwable th) {
                com.getui.gtc.dim.e.b.b(th);
                return;
            }
        }
        com.getui.gtc.dim.e.b.a("dim sys gtc dyc config set: ".concat(String.valueOf(str)));
    }

    public void c(String str, int i) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.g.put(str, Integer.valueOf(i));
        com.getui.gtc.dim.e.b.a("dim sys globalAllow policy set: " + str + " : " + i);
    }

    public void c(String str, String str2) {
        try {
            if (TextUtils.isEmpty(str)) {
                return;
            }
            for (String str3 : str2.split("#")) {
                this.j.add(str + ":" + str3);
            }
            com.getui.gtc.dim.e.b.a("dim sys global disallow set: " + str + " : " + str2);
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a("dim sys global disallow set: " + str + " : " + str2, th);
        }
    }

    public void d(String str, String str2) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.h.put(str, str2);
        com.getui.gtc.dim.e.b.a("dim sys global trace order set: " + str + " : " + str2);
    }

    final boolean d(String str) {
        for (Caller caller : Caller.values()) {
            if (a(caller, str)) {
                return true;
            }
        }
        return false;
    }

    final DimSource e(String str) {
        ArrayList<Caller> arrayList;
        int i;
        String str2;
        Caller caller;
        try {
            arrayList = new ArrayList();
            for (Caller caller2 : Caller.values()) {
                if (a(caller2, str)) {
                    arrayList.add(caller2);
                }
            }
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a("allowSource key:".concat(String.valueOf(str)), th);
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        if (this.h.isEmpty()) {
            str2 = null;
        } else {
            str2 = this.h.get(str);
            if (str2 == null) {
                str2 = this.h.get("dim-2-2-0-1");
            }
        }
        if (!TextUtils.isEmpty(str2)) {
            String[] strArrSplit = str2.split("#");
            if (strArrSplit.length >= 4) {
                for (String str3 : strArrSplit) {
                    for (Caller caller3 : arrayList) {
                        if (b(caller3).equals(str3)) {
                            return DimSource.of(caller3);
                        }
                    }
                }
            } else {
                com.getui.gtc.dim.e.b.b("dim sys trace order: " + str2 + " not match for " + str);
            }
        }
        if (arrayList.contains(Caller.IDO)) {
            caller = Caller.IDO;
        } else if (arrayList.contains(Caller.PUSH)) {
            caller = Caller.PUSH;
        } else if (arrayList.contains(Caller.GY)) {
            caller = Caller.GY;
        } else {
            if (!arrayList.contains(Caller.WUS)) {
                if (arrayList.contains(Caller.ONEID)) {
                    caller = Caller.ONEID;
                }
                return null;
            }
            caller = Caller.WUS;
        }
        return DimSource.of(caller);
    }

    public void e(String str, String str2) {
        boolean zA = a(false, str2);
        this.o.put(str, Boolean.valueOf(zA));
        com.getui.gtc.dim.e.b.a("dim sys black version set: " + str + " : " + str2 + " : " + zA);
    }

    public void f(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.i.add(str);
        com.getui.gtc.dim.e.b.a("dim sys app provider globalAllow set: " + str + " : true");
    }

    public void f(String str, String str2) {
        String string;
        String str3;
        String[] strArrSplit;
        StringBuilder sb;
        int i;
        boolean z = false;
        try {
            str3 = Build.BRAND;
            strArrSplit = str2.split(com.alipay.sdk.m.w.a.p);
        } catch (Throwable th) {
            th = th;
        }
        if (str3.equalsIgnoreCase(strArrSplit[0]) && a(true, strArrSplit[1])) {
            String str4 = strArrSplit[2];
            if (!str4.equals("*")) {
                if (this.r == null) {
                    this.r = com.getui.gtc.dim.c.a.d();
                }
                if (TextUtils.isEmpty(this.r)) {
                    sb = new StringBuilder("dim sys black rom set: ");
                } else {
                    String[] strArrSplit2 = str4.split("#");
                    int length = strArrSplit2.length;
                    while (i < length) {
                        i = this.r.startsWith(strArrSplit2[i]) ? 0 : i + 1;
                    }
                    sb = new StringBuilder("dim sys black rom set: ");
                }
            }
            try {
                this.q.add(str);
                sb = new StringBuilder("dim sys black rom set: ");
                sb.append(str);
                sb.append(" : ");
                sb.append(str2);
                sb.append(" : true");
                string = sb.toString();
            } catch (Throwable th2) {
                th = th2;
                z = true;
                try {
                    com.getui.gtc.dim.e.b.b(th);
                    string = "dim sys black rom set: " + str + " : " + str2 + " : " + z;
                } catch (Throwable th3) {
                    com.getui.gtc.dim.e.b.a("dim sys black rom set: " + str + " : " + str2 + " : " + z);
                    throw th3;
                }
            }
            com.getui.gtc.dim.e.b.a(string);
        }
        sb = new StringBuilder("dim sys black rom set: ");
        sb.append(str);
        sb.append(" : ");
        sb.append(str2);
        sb.append(" : false");
        string = sb.toString();
        com.getui.gtc.dim.e.b.a(string);
    }

    public void g(String str, String str2) {
        String[] strArrSplit = str2.split("#");
        int length = strArrSplit.length;
        boolean z = false;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            if (strArrSplit[i].equals(Build.MODEL)) {
                this.p.add(str);
                z = true;
                break;
            }
            i++;
        }
        com.getui.gtc.dim.e.b.a("dim sys black model set: " + str + " : " + str2 + " : " + z);
    }

    final boolean g(String str) {
        try {
            Boolean bool = this.o.get(str);
            if (bool == null) {
                bool = this.o.get("dim-2-2-0-1");
            }
            if (bool == null) {
                if (Build.VERSION.SDK_INT >= 34 && h(str)) {
                    com.getui.gtc.dim.e.b.a("dim sys black version use ld for: " + str + " : true");
                    return true;
                }
            } else if (bool.booleanValue()) {
                return true;
            }
            return this.p.contains(str) || this.q.contains(str);
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.b(th);
            return true;
        }
    }
}
