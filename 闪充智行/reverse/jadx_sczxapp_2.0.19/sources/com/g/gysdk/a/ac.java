package com.g.gysdk.a;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkInfo;
import android.net.NetworkRequest;
import com.getui.gtc.base.GtcProvider;
import com.taobao.weex.el.parse.Operators;

/* JADX INFO: loaded from: classes.dex */
public final class ac {
    public static long a;
    private static final ac b = new ac();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ConnectivityManager f418c;
    private ConnectivityManager.NetworkCallback d;
    private Network e;
    private long f;
    private int g = 0;

    private ac() {
    }

    public static ac a() {
        return b;
    }

    private static boolean a(ConnectivityManager connectivityManager) {
        try {
            NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
            if (activeNetworkInfo != null && activeNetworkInfo.getType() == 0) {
                if (activeNetworkInfo.isAvailable()) {
                    return true;
                }
            }
            return false;
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    public void a(Context context) {
        try {
            if (this.d != null) {
                return;
            }
            if (context == null) {
                context = GtcProvider.context();
            }
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            this.f418c = connectivityManager;
            if (a(connectivityManager)) {
                return;
            }
            final long jCurrentTimeMillis = System.currentTimeMillis();
            this.g = 1;
            NetworkRequest networkRequestBuild = new NetworkRequest.Builder().addCapability(12).addTransportType(0).build();
            ConnectivityManager.NetworkCallback networkCallback = new ConnectivityManager.NetworkCallback() { // from class: com.g.gysdk.a.ac.1
                @Override // android.net.ConnectivityManager.NetworkCallback
                public void onAvailable(Network network) {
                    try {
                        ac.this.e = network;
                        ac.this.g = 2;
                        ac.this.f = System.currentTimeMillis() - jCurrentTimeMillis;
                        ab.b();
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }

                @Override // android.net.ConnectivityManager.NetworkCallback
                public void onLost(Network network) {
                    ac.this.g = 3;
                }

                @Override // android.net.ConnectivityManager.NetworkCallback
                public void onUnavailable() {
                    ac.this.g = 3;
                }
            };
            this.d = networkCallback;
            this.f418c.requestNetwork(networkRequestBuild, networkCallback);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public String b() {
        return this.g + Operators.SUB + this.f + Operators.SUB + a;
    }

    public int c() {
        return this.g;
    }

    public Network d() {
        return this.e;
    }

    public void e() {
        try {
            if (this.f418c == null || this.d == null) {
                return;
            }
            this.g = 4;
            this.f418c.unregisterNetworkCallback(this.d);
            this.d = null;
            this.e = null;
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
