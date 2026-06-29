package c.t.m.g;

import android.net.wifi.ScanResult;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class k7 extends j2 {
    public static final k7 i = new k7(Collections.EMPTY_LIST, 0, 0);
    public final List<ScanResult> a;
    public final long b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f135c;
    public String d = "{}";
    public boolean e = false;
    public boolean f = false;
    public e7 g = null;
    public boolean h = false;

    public k7(List<ScanResult> list, long j, int i2) {
        this.b = j;
        this.f135c = i2;
        this.a = new ArrayList(list);
    }

    @Override // c.t.m.g.j2
    public int a() {
        return 10004;
    }

    public void a(String str) {
        this.d = str;
    }

    public void b(boolean z) {
        this.f = z;
    }

    public void c(boolean z) {
        this.e = z;
    }

    public String d() {
        return this.d;
    }

    public boolean e() {
        return this.h;
    }

    public long f() {
        return this.b;
    }

    public int g() {
        return this.f135c;
    }

    public boolean h() {
        return this.f;
    }

    public boolean i() {
        return this.e;
    }

    public String toString() {
        return "mTime: " + this.b + ", mWifiStatus: " + this.f135c + ", mScanResultList size: " + this.a.size();
    }

    public void a(e7 e7Var) {
        this.g = e7Var;
    }

    public List<ScanResult> b() {
        return Collections.unmodifiableList(this.a);
    }

    public e7 c() {
        return this.g;
    }

    public void a(boolean z) {
        this.h = z;
    }

    public boolean a(long j, long j2) {
        boolean z = j - this.b < j2;
        if (f8.d()) {
            f8.c("BaseBusData", "wifi info isFresh: " + j + "," + this.b + "," + j2 + ",res=" + z);
        }
        return z;
    }

    public boolean a(k7 k7Var) {
        if (k7Var == null) {
            return false;
        }
        List<ScanResult> list = k7Var.a;
        List<ScanResult> list2 = this.a;
        if (list == null || list2 == null || list.size() == 0 || list2.size() == 0) {
            return false;
        }
        return !z6.a(list, list2);
    }
}
