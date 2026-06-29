package com.g.gysdk.a;

import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkRequest;
import android.os.Build;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
class aa extends z {
    private final Map<ConnectivityManager.NetworkCallback, ConnectivityManager.NetworkCallback> a;

    aa(ConnectivityManager connectivityManager) {
        super(connectivityManager);
        this.a = new ConcurrentHashMap();
    }

    private ConnectivityManager.NetworkCallback a(final ConnectivityManager.NetworkCallback networkCallback) {
        final long jCurrentTimeMillis = System.currentTimeMillis();
        return new ConnectivityManager.NetworkCallback() { // from class: com.g.gysdk.a.aa.1
            private final AtomicBoolean d = new AtomicBoolean(false);

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onAvailable(Network network) {
                if (this.d.getAndSet(true)) {
                    return;
                }
                long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
                ac.a = jCurrentTimeMillis2 > 0 ? jCurrentTimeMillis2 : 1L;
                ap.a(".preLogin onAvailable cost:" + jCurrentTimeMillis2);
                networkCallback.onAvailable(network);
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onBlockedStatusChanged(Network network, boolean z) {
                networkCallback.onBlockedStatusChanged(network, z);
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onCapabilitiesChanged(Network network, NetworkCapabilities networkCapabilities) {
                networkCallback.onCapabilitiesChanged(network, networkCapabilities);
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onLinkPropertiesChanged(Network network, LinkProperties linkProperties) {
                networkCallback.onLinkPropertiesChanged(network, linkProperties);
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onLosing(Network network, int i) {
                networkCallback.onLosing(network, i);
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onLost(Network network) {
                networkCallback.onLost(network);
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onUnavailable() {
                networkCallback.onUnavailable();
            }
        };
    }

    private void a(ConnectivityManager.NetworkCallback networkCallback, boolean z) {
        try {
            if (this.a.containsValue(networkCallback)) {
                ac acVarA = ac.a();
                Network networkD = acVarA.d();
                if (acVarA.c() != 2 || networkD == null) {
                    return;
                }
                if (!z || getNetworkInfo(networkD).isAvailable()) {
                    networkCallback.onAvailable(networkD);
                }
            }
        } catch (Throwable th) {
            ap.e(th);
        }
    }

    void a() {
        Iterator<ConnectivityManager.NetworkCallback> it = this.a.values().iterator();
        while (it.hasNext()) {
            a(it.next(), false);
        }
    }

    @Override // com.g.gysdk.a.z, android.net.ConnectivityManager
    public void requestNetwork(NetworkRequest networkRequest, ConnectivityManager.NetworkCallback networkCallback) {
        requestNetwork(networkRequest, networkCallback, 0);
    }

    @Override // com.g.gysdk.a.z, android.net.ConnectivityManager
    public void requestNetwork(NetworkRequest networkRequest, ConnectivityManager.NetworkCallback networkCallback, int i) {
        if (networkCallback != null && !this.a.containsKey(networkCallback)) {
            Map<ConnectivityManager.NetworkCallback, ConnectivityManager.NetworkCallback> map = this.a;
            ConnectivityManager.NetworkCallback networkCallbackA = a(networkCallback);
            map.put(networkCallback, networkCallbackA);
            a(networkCallbackA, true);
            networkCallback = networkCallbackA;
        }
        if (i <= 0 || Build.VERSION.SDK_INT < 26) {
            super.requestNetwork(networkRequest, networkCallback);
        } else {
            super.requestNetwork(networkRequest, networkCallback, i);
        }
    }

    @Override // com.g.gysdk.a.z, android.net.ConnectivityManager
    public void unregisterNetworkCallback(ConnectivityManager.NetworkCallback networkCallback) {
        ConnectivityManager.NetworkCallback networkCallbackRemove;
        if (networkCallback != null && (networkCallbackRemove = this.a.remove(networkCallback)) != null) {
            networkCallback = networkCallbackRemove;
        }
        super.unregisterNetworkCallback(networkCallback);
    }
}
