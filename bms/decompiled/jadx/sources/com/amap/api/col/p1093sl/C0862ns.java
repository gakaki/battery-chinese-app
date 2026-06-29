package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ns */
/* JADX INFO: compiled from: AmapWifi.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0862ns {

    /* JADX INFO: renamed from: a */
    public long f2613a;

    /* JADX INFO: renamed from: b */
    public String f2614b;

    /* JADX INFO: renamed from: d */
    public int f2616d;

    /* JADX INFO: renamed from: e */
    public long f2617e;

    /* JADX INFO: renamed from: g */
    public short f2619g;

    /* JADX INFO: renamed from: h */
    public boolean f2620h;

    /* JADX INFO: renamed from: c */
    public int f2615c = -113;

    /* JADX INFO: renamed from: f */
    public long f2618f = 0;

    public C0862ns(boolean z) {
        this.f2620h = z;
    }

    /* JADX INFO: renamed from: a */
    public final String m3542a() {
        return this.f2620h + "#" + this.f2613a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public C0862ns clone() {
        C0862ns c0862ns = new C0862ns(this.f2620h);
        c0862ns.f2613a = this.f2613a;
        c0862ns.f2614b = this.f2614b;
        c0862ns.f2615c = this.f2615c;
        c0862ns.f2616d = this.f2616d;
        c0862ns.f2617e = this.f2617e;
        c0862ns.f2618f = this.f2618f;
        c0862ns.f2619g = this.f2619g;
        c0862ns.f2620h = this.f2620h;
        return c0862ns;
    }

    public final String toString() {
        return "AmapWifi{mac=" + this.f2613a + ", ssid='" + this.f2614b + "', rssi=" + this.f2615c + ", frequency=" + this.f2616d + ", timestamp=" + this.f2617e + ", lastUpdateUtcMills=" + this.f2618f + ", freshness=" + ((int) this.f2619g) + ", connected=" + this.f2620h + Operators.BLOCK_END;
    }

    /* JADX INFO: renamed from: a */
    public static String m3540a(long j) {
        if (j < 0 || j > 281474976710655L) {
            return null;
        }
        return C0871oa.m3601a(C0871oa.m3602a(j), ":");
    }

    /* JADX INFO: renamed from: a */
    public static long m3539a(String str) {
        if (str == null || str.length() == 0) {
            return 0L;
        }
        int i = 0;
        long j = 0;
        for (int length = str.length() - 1; length >= 0; length--) {
            long jCharAt = str.charAt(length);
            long j2 = 48;
            if (jCharAt < 48 || jCharAt > 57) {
                if (jCharAt >= 97 && jCharAt <= 102) {
                    j2 = 87;
                } else if (jCharAt >= 65 && jCharAt <= 70) {
                    j2 = 55;
                } else if (jCharAt != 58 && jCharAt != 124) {
                    return 0L;
                }
                j += (jCharAt - j2) << i;
                i += 4;
            } else {
                j += (jCharAt - j2) << i;
                i += 4;
            }
        }
        if (i != 48) {
            return 0L;
        }
        return j;
    }
}
