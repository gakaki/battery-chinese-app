package com.ta.utdid2.a.a;

import java.io.UnsupportedEncodingException;
import org.apache.commons.codec.CharEncoding;

/* JADX INFO: loaded from: classes2.dex */
public class a {
    static final /* synthetic */ boolean d = !a.class.desiredAssertionStatus();

    /* JADX INFO: renamed from: com.ta.utdid2.a.a.a$a, reason: collision with other inner class name */
    static abstract class AbstractC0074a {
        public byte[] a;
        public int b;

        AbstractC0074a() {
        }
    }

    public static String encodeToString(byte[] bArr, int i) {
        try {
            return new String(encode(bArr, i), CharEncoding.US_ASCII);
        } catch (UnsupportedEncodingException e) {
            throw new AssertionError(e);
        }
    }

    public static byte[] encode(byte[] bArr, int i) {
        return encode(bArr, 0, bArr.length, i);
    }

    public static byte[] encode(byte[] bArr, int i, int i2, int i3) {
        b bVar = new b(i3, null);
        int i4 = (i2 / 3) * 4;
        if (bVar.e) {
            if (i2 % 3 > 0) {
                i4 += 4;
            }
        } else {
            int i5 = i2 % 3;
            if (i5 == 1) {
                i4 += 2;
            } else if (i5 == 2) {
                i4 += 3;
            }
        }
        if (bVar.f && i2 > 0) {
            i4 += (((i2 - 1) / 57) + 1) * (bVar.g ? 2 : 1);
        }
        bVar.a = new byte[i4];
        bVar.a(bArr, i, i2, true);
        if (d || bVar.b == i4) {
            return bVar.a;
        }
        throw new AssertionError();
    }

    static class b extends AbstractC0074a {

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        int f313c;
        private int count;

        /* JADX INFO: renamed from: d, reason: collision with other field name */
        private final byte[] f314d;
        public final boolean e;

        /* JADX INFO: renamed from: e, reason: collision with other field name */
        private final byte[] f315e;
        public final boolean f;
        public final boolean g;
        static final /* synthetic */ boolean d = !a.class.desiredAssertionStatus();
        private static final byte[] b = {65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 43, 47};
        private static final byte[] c = {65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 45, 95};

        public b(int i, byte[] bArr) {
            this.a = bArr;
            this.e = (i & 1) == 0;
            this.f = (i & 2) == 0;
            this.g = (i & 4) != 0;
            this.f315e = (i & 8) == 0 ? b : c;
            this.f314d = new byte[2];
            this.f313c = 0;
            this.count = this.f ? 19 : -1;
        }

        /* JADX WARN: Removed duplicated region for block: B:100:0x00e6 A[SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:12:0x0050  */
        /* JADX WARN: Removed duplicated region for block: B:27:0x0094  */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public boolean a(byte[] r18, int r19, int r20, boolean r21) {
            /*
                Method dump skipped, instruction units count: 518
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.ta.utdid2.a.a.a.b.a(byte[], int, int, boolean):boolean");
        }
    }

    private a() {
    }
}
