package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.nz */
/* JADX INFO: compiled from: Base64.java */
/* JADX INFO: loaded from: classes.dex */
public class C0869nz {

    /* JADX INFO: renamed from: a */
    static final /* synthetic */ boolean f2650a = true;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.nz$a */
    /* JADX INFO: compiled from: Base64.java */
    static abstract class a {

        /* JADX INFO: renamed from: a */
        public byte[] f2651a;

        /* JADX INFO: renamed from: b */
        public int f2652b;

        a() {
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m3596a(byte[] bArr) {
        return m3597a(bArr, bArr.length);
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m3597a(byte[] bArr, int i) {
        b bVar = new b(new byte[(i * 3) / 4]);
        if (!bVar.m3598a(bArr, i)) {
            throw new IllegalArgumentException("bad base-64");
        }
        if (bVar.f2652b == bVar.f2651a.length) {
            return bVar.f2651a;
        }
        byte[] bArr2 = new byte[bVar.f2652b];
        System.arraycopy(bVar.f2651a, 0, bArr2, 0, bVar.f2652b);
        return bArr2;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.nz$b */
    /* JADX INFO: compiled from: Base64.java */
    static class b extends a {

        /* JADX INFO: renamed from: c */
        private static final int[] f2653c = {-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 62, -1, -1, -1, 63, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, -1, -1, -1, -2, -1, -1, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, -1, -1, -1, -1, -1, -1, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1};

        /* JADX INFO: renamed from: d */
        private static final int[] f2654d = {-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 62, -1, -1, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, -1, -1, -1, -2, -1, -1, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, -1, -1, -1, -1, 63, -1, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1};

        /* JADX INFO: renamed from: e */
        private int f2655e;

        /* JADX INFO: renamed from: f */
        private int f2656f;

        /* JADX INFO: renamed from: g */
        private final int[] f2657g;

        public b(byte[] bArr) {
            this.f2651a = bArr;
            this.f2657g = f2653c;
            this.f2655e = 0;
            this.f2656f = 0;
        }

        /* JADX INFO: renamed from: a */
        public final boolean m3598a(byte[] bArr, int i) {
            int i2 = this.f2655e;
            if (i2 == 6) {
                return false;
            }
            int i3 = this.f2656f;
            byte[] bArr2 = this.f2651a;
            int[] iArr = this.f2657g;
            int i4 = 0;
            int i5 = 0;
            while (i4 < i) {
                if (i2 == 0) {
                    while (true) {
                        int i6 = i4 + 4;
                        if (i6 > i || (i3 = (iArr[bArr[i4] & 255] << 18) | (iArr[bArr[i4 + 1] & 255] << 12) | (iArr[bArr[i4 + 2] & 255] << 6) | iArr[bArr[i4 + 3] & 255]) < 0) {
                            break;
                        }
                        bArr2[i5 + 2] = (byte) i3;
                        bArr2[i5 + 1] = (byte) (i3 >> 8);
                        bArr2[i5] = (byte) (i3 >> 16);
                        i5 += 3;
                        i4 = i6;
                    }
                    if (i4 >= i) {
                        break;
                    }
                }
                int i7 = i4 + 1;
                int i8 = iArr[bArr[i4] & 255];
                if (i2 != 0) {
                    if (i2 == 1) {
                        if (i8 < 0) {
                            if (i8 != -1) {
                                this.f2655e = 6;
                                return false;
                            }
                        }
                        i3 = (i3 << 6) | i8;
                        i2++;
                    } else if (i2 != 2) {
                        if (i2 != 3) {
                            if (i2 != 4) {
                                if (i2 == 5 && i8 != -1) {
                                    this.f2655e = 6;
                                    return false;
                                }
                            } else if (i8 == -2) {
                                i2++;
                            } else if (i8 != -1) {
                                this.f2655e = 6;
                                return false;
                            }
                        } else if (i8 >= 0) {
                            i3 = (i3 << 6) | i8;
                            bArr2[i5 + 2] = (byte) i3;
                            bArr2[i5 + 1] = (byte) (i3 >> 8);
                            bArr2[i5] = (byte) (i3 >> 16);
                            i5 += 3;
                            i4 = i7;
                            i2 = 0;
                        } else if (i8 == -2) {
                            bArr2[i5 + 1] = (byte) (i3 >> 2);
                            bArr2[i5] = (byte) (i3 >> 10);
                            i5 += 2;
                            i4 = i7;
                            i2 = 5;
                        } else if (i8 != -1) {
                            this.f2655e = 6;
                            return false;
                        }
                    } else if (i8 >= 0) {
                        i3 = (i3 << 6) | i8;
                        i2++;
                    } else if (i8 == -2) {
                        bArr2[i5] = (byte) (i3 >> 4);
                        i5++;
                        i4 = i7;
                        i2 = 4;
                    } else if (i8 != -1) {
                        this.f2655e = 6;
                        return false;
                    }
                } else if (i8 >= 0) {
                    i2++;
                    i3 = i8;
                } else if (i8 != -1) {
                    this.f2655e = 6;
                    return false;
                }
                i4 = i7;
            }
            if (i2 == 1) {
                this.f2655e = 6;
                return false;
            }
            if (i2 == 2) {
                bArr2[i5] = (byte) (i3 >> 4);
                i5++;
            } else if (i2 == 3) {
                int i9 = i5 + 1;
                bArr2[i5] = (byte) (i3 >> 10);
                i5 += 2;
                bArr2[i9] = (byte) (i3 >> 2);
            } else if (i2 == 4) {
                this.f2655e = 6;
                return false;
            }
            this.f2655e = i2;
            this.f2652b = i5;
            return true;
        }
    }

    private C0869nz() {
    }
}
