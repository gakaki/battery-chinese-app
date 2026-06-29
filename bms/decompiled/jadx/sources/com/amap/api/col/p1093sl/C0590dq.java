package com.amap.api.col.p1093sl;

import java.util.Locale;
import java.util.Random;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dq */
/* JADX INFO: compiled from: RandomUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0590dq {

    /* JADX INFO: renamed from: a */
    private static String f688a = "0123456789";

    /* JADX INFO: renamed from: a */
    public static String m1466a() {
        Random random = new Random();
        String str = String.format(Locale.US, "%05d", Integer.valueOf(random.nextInt(10)));
        int iNextInt = random.nextInt(10);
        int iNextInt2 = random.nextInt(100);
        return new a(f688a, iNextInt2).m1472a(iNextInt, str) + String.format(Locale.US, "%01d", Integer.valueOf(iNextInt)) + String.format(Locale.US, "%02d", Integer.valueOf(iNextInt2));
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.dq$a */
    /* JADX INFO: compiled from: RandomUtil.java */
    static class a {

        /* JADX INFO: renamed from: a */
        private String f689a;

        /* JADX INFO: renamed from: b */
        private int f690b;

        /* JADX INFO: renamed from: c */
        private int f691c;

        /* JADX INFO: renamed from: b */
        private int m1470b(int i) {
            return (int) (((((long) i) * ((long) this.f690b)) + ((long) this.f691c)) & 2147483647L);
        }

        public a(String str, int i) {
            this.f690b = 1103515245;
            this.f691c = 12345;
            this.f689a = m1469a(str, i, str.length());
        }

        public a() {
            this((byte) 0);
        }

        private a(byte b) {
            this("ABCDEFGHIJKLMNOPQRSTUVWXYZ", 11);
        }

        /* JADX INFO: renamed from: a */
        private char m1467a(int i) {
            this.f689a.length();
            return this.f689a.charAt(i);
        }

        /* JADX INFO: renamed from: a */
        private int m1468a(char c) {
            this.f689a.length();
            return this.f689a.indexOf(c);
        }

        /* JADX INFO: renamed from: a */
        private String m1469a(String str, int i, int i2) {
            StringBuffer stringBuffer = new StringBuffer(str);
            int length = str.length();
            for (int i3 = 0; i3 < i2; i3++) {
                int iM1470b = m1470b(i);
                int i4 = iM1470b % length;
                i = m1470b(iM1470b);
                int i5 = i % length;
                char cCharAt = stringBuffer.charAt(i4);
                stringBuffer.setCharAt(i4, stringBuffer.charAt(i5));
                stringBuffer.setCharAt(i5, cCharAt);
            }
            return stringBuffer.toString();
        }

        /* JADX INFO: renamed from: b */
        private String m1471b(int i, String str) {
            StringBuilder sb = new StringBuilder();
            int length = this.f689a.length();
            int length2 = str.length();
            for (int i2 = 0; i2 < length2; i2++) {
                int iM1468a = m1468a(str.charAt(i2));
                if (iM1468a < 0) {
                    break;
                }
                sb.append(m1467a(((iM1468a + i) + i2) % length));
            }
            if (sb.length() == length2) {
                return sb.toString();
            }
            return null;
        }

        /* JADX INFO: renamed from: a */
        public final String m1472a(int i, String str) {
            return m1471b(i, str);
        }
    }
}
