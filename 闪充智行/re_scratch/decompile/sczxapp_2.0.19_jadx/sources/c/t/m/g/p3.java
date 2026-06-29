package c.t.m.g;

import java.util.Arrays;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class p3 {
    public int a;
    public int[] b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f158c;
    public int d;
    public int e;

    public p3(int i) {
        if (i <= 0) {
            throw new IllegalArgumentException("cacheSize max > 0.");
        }
        this.a = i;
        this.b = new int[i];
        a();
    }

    public void a() {
        this.d = 0;
        this.e = 0;
        this.f158c = 0;
        Arrays.fill(this.b, 0);
    }

    public int b() {
        return this.a;
    }

    public int c() {
        int i = this.e;
        int i2 = this.a;
        return i < i2 ? i : i2;
    }

    public final int b(int i) {
        int i2 = this.e;
        int i3 = this.a;
        return i2 < i3 ? i : ((this.d + i) + i3) % i3;
    }

    public int c(int i) {
        if (i >= 0 && i < c()) {
            return this.b[b(i)];
        }
        throw new ArrayIndexOutOfBoundsException("cache max size is " + this.a + ",current size is " + c() + ",index is " + i);
    }

    public void a(int i) {
        int i2 = this.f158c;
        int[] iArr = this.b;
        int i3 = this.d;
        this.f158c = (i2 - iArr[i3]) + i;
        iArr[i3] = i;
        int i4 = i3 + 1;
        this.d = i4;
        if (i4 == this.a) {
            this.d = 0;
        }
        int i5 = this.e;
        if (i5 < Integer.MAX_VALUE) {
            this.e = i5 + 1;
        }
    }
}
