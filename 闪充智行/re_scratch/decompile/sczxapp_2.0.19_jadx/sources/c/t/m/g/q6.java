package c.t.m.g;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Handler;
import io.dcloud.common.util.net.NetCheckReceiver;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class q6 extends BroadcastReceiver {
    public final v5 a;
    public boolean b;

    public q6(v5 v5Var) {
        this.a = v5Var;
    }

    public void a() {
        if (this.b) {
            this.b = false;
            try {
                this.a.a.unregisterReceiver(this);
            } catch (Exception unused) {
            }
        }
    }

    public void b(Handler handler) {
        if (this.b) {
            return;
        }
        this.b = true;
        a(handler);
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (intent == null) {
            return;
        }
        try {
            if (intent.getBooleanExtra("noConnectivity", false)) {
                j5.b();
                i2.a().a(new o2(-1));
            } else if (g8.c(context)) {
                i2.a().a(new o2(1));
                j5.a(true);
            } else {
                j5.b();
                i2.a().a(new o2(0));
            }
        } catch (Exception e) {
            if (f8.d()) {
                f8.a("TxNetworkStateMonitor", "listenNetworkState: Exception", e);
            }
        }
    }

    public final void a(Handler handler) {
        if (handler != null) {
            try {
                this.a.a.registerReceiver(this, new IntentFilter(NetCheckReceiver.netACTION), null, handler);
            } catch (Exception e) {
                if (f8.d()) {
                    f8.a("TxNetworkStateMonitor", "listenNetworkState: failed", e);
                }
            }
        }
    }
}
