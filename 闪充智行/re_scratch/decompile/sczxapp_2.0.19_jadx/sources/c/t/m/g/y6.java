package c.t.m.g;

import com.taobao.weex.el.parse.Operators;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationUtils;
import java.util.LinkedList;
import java.util.ListIterator;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class y6 {
    public int a;
    public int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public LinkedList<a> f211c;
    public k6 d;

    public y6(int i, int i2) {
        if (i < i2) {
            throw new IllegalArgumentException("maxSize should >= coreSize");
        }
        if (i2 < 3) {
            throw new IllegalArgumentException("coreSize should >= 3");
        }
        this.f211c = new LinkedList<>();
        this.a = i;
        this.b = i2;
        this.d = new k6();
    }

    public synchronized void a(TencentLocation tencentLocation) {
        this.f211c.add(a.a(tencentLocation));
        if (this.f211c.size() > this.a) {
            this.f211c.removeFirst();
        }
    }

    public synchronized void b() {
        this.f211c.clear();
        this.d.c();
    }

    /* JADX INFO: compiled from: TML */
    public static class a {
        public double a;
        public double b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f212c;
        public int d;

        public boolean a(a aVar) {
            return m8.a(this.a, this.b, aVar.a, aVar.b) / (((double) (Math.abs(this.f212c - aVar.f212c) + 1)) / 1000.0d) <= 100.0d;
        }

        public String toString() {
            return Operators.ARRAY_START_STR + this.a + "," + this.b + Operators.ARRAY_END_STR;
        }

        public static a a(TencentLocation tencentLocation) {
            a aVar = new a();
            aVar.a = tencentLocation.getLatitude();
            aVar.b = tencentLocation.getLongitude();
            aVar.f212c = tencentLocation.getTime();
            tencentLocation.getSpeed();
            if (TencentLocationUtils.isFromGps(tencentLocation)) {
                aVar.d = tencentLocation.getAccuracy() < 100.0f ? 3 : 2;
                return aVar;
            }
            aVar.d = tencentLocation.getAccuracy() >= 500.0f ? 1 : 2;
            return aVar;
        }
    }

    public synchronized void a(v7 v7Var) {
        if (!v7Var.getProvider().equalsIgnoreCase("gps") || Boolean.parseBoolean(l8.a().get("gps_kalman"))) {
            if (this.f211c.size() == 0) {
                return;
            }
            this.d.a(v7Var.getLatitude(), v7Var.getLongitude(), v7Var.getAccuracy(), v7Var.getTime());
            v7Var.a(this.d.a(), this.d.b());
        }
    }

    public boolean a(TencentLocation tencentLocation, v5 v5Var, boolean z) {
        return a(a.a(tencentLocation), v5Var, z);
    }

    public final synchronized boolean a(a aVar, v5 v5Var, boolean z) {
        if (v5Var != null) {
            LinkedList<a> linkedList = this.f211c;
            if (linkedList != null && linkedList.size() != 0) {
                int i = aVar.d;
                if (i == 3) {
                    return true;
                }
                if (i == 1 && !p8.b(v5Var) && !p8.c(v5Var) && !z) {
                    return true;
                }
                if (aVar.f212c - this.f211c.getLast().f212c > 120000) {
                    this.f211c.clear();
                    return true;
                }
                if (a()) {
                    LinkedList<a> linkedList2 = this.f211c;
                    ListIterator<a> listIterator = linkedList2.listIterator(linkedList2.size());
                    int i2 = 0;
                    int i3 = 0;
                    while (listIterator.hasPrevious()) {
                        if (!listIterator.previous().a(aVar)) {
                            i2++;
                        }
                        i3++;
                        if (i3 > this.b) {
                            break;
                        }
                    }
                    if (i2 > 1) {
                        return false;
                    }
                }
                return true;
            }
        }
        return true;
    }

    public final boolean a() {
        return this.f211c.size() >= this.b;
    }
}
