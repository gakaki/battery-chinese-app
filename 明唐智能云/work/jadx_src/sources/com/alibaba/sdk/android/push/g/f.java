package com.alibaba.sdk.android.push.g;

import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public class f {
    private ConcurrentHashMap<Integer, a> a = new ConcurrentHashMap<>();

    class a {
        private String b;
        private String c;
        private long d;

        public a(String str, String str2, long j) {
            this.b = str;
            this.c = str2;
            this.d = j;
        }

        public String a() {
            return this.c;
        }

        public long b() {
            return this.d;
        }
    }

    private boolean a(long j, long j2) {
        return j2 - j >= com.heytap.mcssdk.constant.a.r;
    }

    public a a(int i) {
        a aVar;
        ConcurrentHashMap<Integer, a> concurrentHashMap = this.a;
        if (concurrentHashMap == null || (aVar = concurrentHashMap.get(Integer.valueOf(i))) == null || a(aVar.b(), System.currentTimeMillis())) {
            return null;
        }
        return aVar;
    }

    public void a(int i, String str) {
        a aVar;
        if (this.a == null) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        int i2 = 1;
        if (i != 1) {
            i2 = 2;
            if (i != 2) {
                i2 = 3;
                if (i != 3) {
                    i2 = 4;
                    if (i != 4) {
                        return;
                    } else {
                        aVar = new a(String.valueOf(4), str, jCurrentTimeMillis);
                    }
                } else {
                    aVar = new a(String.valueOf(3), str, jCurrentTimeMillis);
                }
            } else {
                aVar = new a(String.valueOf(2), str, jCurrentTimeMillis);
            }
        } else {
            aVar = new a(String.valueOf(1), str, jCurrentTimeMillis);
        }
        this.a.put(Integer.valueOf(i2), aVar);
    }
}
