package com.alibaba.sdk.android.httpdns.probe;

import com.alibaba.sdk.android.httpdns.i;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;

/* JADX INFO: loaded from: classes.dex */
class g implements Runnable {
    private CountDownLatch a;
    private ConcurrentHashMap<String, Long> b;
    private String o;
    private int port;

    public g(String str, int i, CountDownLatch countDownLatch, ConcurrentHashMap<String, Long> concurrentHashMap) {
        this.a = null;
        this.o = str;
        this.port = i;
        this.a = countDownLatch;
        this.b = concurrentHashMap;
    }

    private long a(String str, int i) throws Throwable {
        long jCurrentTimeMillis;
        Socket socket;
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        Socket socket2 = null;
        try {
            try {
                socket = new Socket();
            } catch (IOException e) {
                e = e;
            }
        } catch (Throwable th) {
            th = th;
        }
        try {
            socket.connect(new InetSocketAddress(str, i), 5000);
            jCurrentTimeMillis = System.currentTimeMillis();
            try {
                socket.close();
            } catch (IOException e2) {
                i.f("socket close failed:" + e2.toString());
            }
        } catch (IOException e3) {
            e = e3;
            socket2 = socket;
            i.f("connect failed:" + e.toString());
            if (socket2 != null) {
                try {
                    socket2.close();
                } catch (IOException e4) {
                    i.f("socket close failed:" + e4.toString());
                }
            }
            jCurrentTimeMillis = 2147483647L;
        } catch (Throwable th2) {
            th = th2;
            socket2 = socket;
            if (socket2 != null) {
                try {
                    socket2.close();
                } catch (IOException e5) {
                    i.f("socket close failed:" + e5.toString());
                }
            }
            throw th;
        }
        if (jCurrentTimeMillis == 2147483647L) {
            return 2147483647L;
        }
        return jCurrentTimeMillis - jCurrentTimeMillis2;
    }

    private boolean a(int i) {
        return i >= 1 && i <= 65535;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        try {
            if (this.o == null || !a(this.port)) {
                i.f("invalid params, give up");
            } else {
                long jA = a(this.o, this.port);
                i.d("connect cost for ip:" + this.o + " is " + jA);
                if (this.b != null) {
                    this.b.put(this.o, Long.valueOf(jA));
                }
            }
            if (this.a != null) {
                this.a.countDown();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
