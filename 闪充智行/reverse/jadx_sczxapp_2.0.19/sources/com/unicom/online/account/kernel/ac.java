package com.unicom.online.account.kernel;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkRequest;
import android.os.Build;
import android.text.TextUtils;
import androidx.vectordrawable.graphics.drawable.PathInterpolatorCompat;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes2.dex */
public class ac {
    private static ac f;
    private Network a = null;
    private ConnectivityManager.NetworkCallback b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ConnectivityManager f556c = null;
    private List<a> d = new ArrayList();
    private Timer e = null;

    public interface a {
        void a(boolean z, Object obj);
    }

    private ac() {
    }

    public static ac a() {
        if (f == null) {
            synchronized (ac.class) {
                if (f == null) {
                    f = new ac();
                }
            }
        }
        return f;
    }

    private synchronized void a(a aVar) {
        try {
            this.d.add(aVar);
        } catch (Exception unused) {
            ag.b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void a(boolean z, Network network) {
        try {
            Timer timer = this.e;
            if (timer != null) {
                timer.cancel();
                this.e = null;
            }
            Iterator<a> it = this.d.iterator();
            while (it.hasNext()) {
                it.next().a(z, network);
            }
            this.d.clear();
        } catch (Exception unused) {
            ag.b();
        }
    }

    private synchronized void b(Context context, a aVar) {
        Network network = this.a;
        if (network != null) {
            aVar.a(true, network);
            return;
        }
        a(aVar);
        if (this.b == null || this.d.size() < 2) {
            try {
                this.f556c = (ConnectivityManager) context.getSystemService("connectivity");
                NetworkRequest.Builder builder = new NetworkRequest.Builder();
                builder.addTransportType(0);
                builder.addCapability(12);
                NetworkRequest networkRequestBuild = builder.build();
                this.b = new ConnectivityManager.NetworkCallback() { // from class: com.unicom.online.account.kernel.ac.1
                    @Override // android.net.ConnectivityManager.NetworkCallback
                    public final void onAvailable(Network network2) {
                        super.onAvailable(network2);
                        ag.b("Network onAvailable");
                        ac.this.a = network2;
                        ac.this.a(true, network2);
                        try {
                            String extraInfo = ac.this.f556c.getNetworkInfo(ac.this.a).getExtraInfo();
                            if (TextUtils.isEmpty(extraInfo)) {
                                return;
                            }
                            ah.d(extraInfo);
                        } catch (Exception unused) {
                            ag.b();
                        }
                    }

                    @Override // android.net.ConnectivityManager.NetworkCallback
                    public final void onLost(Network network2) {
                        super.onLost(network2);
                        ag.b("Network onLost");
                        ac.this.b();
                    }

                    @Override // android.net.ConnectivityManager.NetworkCallback
                    public final void onUnavailable() {
                        super.onUnavailable();
                        ag.b("Network onUnavailable");
                        ac.this.a(false, (Network) null);
                        ac.this.b();
                    }
                };
                int iF = ah.f();
                int i = PathInterpolatorCompat.MAX_NUM_POINTS;
                if (iF < 3000) {
                    i = com.alipay.sdk.m.t0.c.n;
                }
                if (Build.VERSION.SDK_INT >= 26) {
                    this.f556c.requestNetwork(networkRequestBuild, this.b, i);
                    return;
                }
                Timer timer = new Timer();
                this.e = timer;
                timer.schedule(new TimerTask() { // from class: com.unicom.online.account.kernel.ac.2
                    @Override // java.util.TimerTask, java.lang.Runnable
                    public final void run() {
                        ac.this.a(false, (Network) null);
                    }
                }, i);
                this.f556c.requestNetwork(networkRequestBuild, this.b);
            } catch (Exception unused) {
                ag.b();
                a(false, (Network) null);
            }
        }
    }

    public final void a(Context context, a aVar) {
        b(context, aVar);
    }

    public final synchronized void b() {
        ConnectivityManager.NetworkCallback networkCallback;
        try {
            Timer timer = this.e;
            if (timer != null) {
                timer.cancel();
                this.e = null;
            }
            ConnectivityManager connectivityManager = this.f556c;
            if (connectivityManager != null && (networkCallback = this.b) != null) {
                connectivityManager.unregisterNetworkCallback(networkCallback);
            }
            this.f556c = null;
            this.b = null;
            this.a = null;
            this.d.clear();
        } catch (Exception unused) {
            ag.b();
        }
    }
}
