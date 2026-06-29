package c.t.m.g;

import io.dcloud.share.mm.WeiXinApiManager;
import java.util.Iterator;
import java.util.LinkedHashSet;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class t0 {
    public static final int[] e = {31, 113, 239, 397, 439, 557, 619, 773, 853, 977};
    public final byte[] a = new byte[0];
    public a[] b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public byte[] f182c;
    public LinkedHashSet<String> d;

    /* JADX INFO: compiled from: TML */
    public static class a {
        public int a;
        public int b;

        public a(int i, int i2) {
            this.a = i;
            this.b = i2;
        }

        public int a(String str) {
            int length = str.length();
            int iCharAt = 0;
            for (int i = 0; i < length; i++) {
                iCharAt = str.charAt(i) + (this.b * iCharAt);
            }
            return (this.a - 1) & iCharAt;
        }
    }

    public t0(int i, int i2) {
        int i3 = 0;
        this.b = new a[Math.min(Math.max(1, i2), e.length)];
        while (true) {
            a[] aVarArr = this.b;
            if (i3 >= aVarArr.length) {
                this.f182c = new byte[i];
                this.d = new LinkedHashSet<>(WeiXinApiManager.THUMB_SIZE);
                return;
            } else {
                aVarArr[i3] = new a(i * 8, e[i3]);
                i3++;
            }
        }
    }

    public void a(byte[] bArr) {
        synchronized (this.a) {
            if (bArr != null) {
                System.arraycopy(bArr, 0, this.f182c, 0, Math.min(bArr.length, this.f182c.length));
                this.d.clear();
            }
        }
    }

    public boolean b(String str) {
        synchronized (this.a) {
            if (str == null) {
                return false;
            }
            if (this.d.contains(str)) {
                return true;
            }
            for (a aVar : this.b) {
                if (!t3.a(this.f182c, aVar.a(str))) {
                    return false;
                }
            }
            return true;
        }
    }

    public byte[] a() {
        byte[] bArr;
        synchronized (this.a) {
            bArr = this.f182c;
        }
        return bArr;
    }

    public void a(String str) {
        synchronized (this.a) {
            for (a aVar : this.b) {
                t3.a(this.f182c, aVar.a(str), true);
            }
            this.d.add(str);
            int size = this.d.size();
            if (size > 150) {
                Iterator<String> it = this.d.iterator();
                while (it.hasNext() && size > 120) {
                    it.next();
                    it.remove();
                    size--;
                }
            }
        }
    }
}
