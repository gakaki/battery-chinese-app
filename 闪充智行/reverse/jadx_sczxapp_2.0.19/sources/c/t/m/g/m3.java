package c.t.m.g;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class m3 {
    public static m3 e = new m3();
    public static final Comparator<byte[]> f = new a();
    public final List<byte[]> a = new ArrayList(32);
    public final List<byte[]> b = new ArrayList(32);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f145c = 0;
    public int d = 10240;

    /* JADX INFO: compiled from: TML */
    public class a implements Comparator<byte[]> {
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(byte[] bArr, byte[] bArr2) {
            return bArr.length - bArr2.length;
        }
    }

    public static m3 a() {
        return e;
    }

    public final synchronized void b() {
        while (this.f145c > this.d) {
            byte[] bArrRemove = this.a.remove(0);
            this.b.remove(bArrRemove);
            this.f145c -= bArrRemove.length;
        }
    }

    public synchronized byte[] a(int i) {
        for (int i2 = 0; i2 < this.b.size(); i2++) {
            byte[] bArr = this.b.get(i2);
            if (bArr.length == i) {
                this.f145c -= bArr.length;
                this.b.remove(i2);
                this.a.remove(bArr);
                return bArr;
            }
        }
        return new byte[i];
    }

    public synchronized void a(byte[] bArr) {
        if (bArr != null) {
            if (bArr.length <= this.d) {
                Arrays.fill(bArr, (byte) 0);
                this.a.add(bArr);
                int iBinarySearch = Collections.binarySearch(this.b, bArr, f);
                if (iBinarySearch < 0) {
                    iBinarySearch = (-iBinarySearch) - 1;
                }
                this.b.add(iBinarySearch, bArr);
                this.f145c += bArr.length;
                b();
            }
        }
    }
}
