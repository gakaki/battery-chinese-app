package c.t.m.g;

import android.os.Build;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class c {
    public String a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f85c;

    public c(String str, String str2, String str3) {
        this.a = str2;
        this.b = str;
        this.f85c = str3;
    }

    public String a() {
        return a(this.f85c);
    }

    public final String a(String str) {
        return str == null ? "" : str;
    }

    public String b() {
        return a(this.b);
    }

    public String c() {
        return a(this.a);
    }

    public String d() {
        return a(Build.MANUFACTURER);
    }

    public String e() {
        return a(g5.g());
    }

    public String f() {
        return "1.7.6";
    }
}
