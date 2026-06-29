package c.t.m.g;

import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.location.Location;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.text.TextUtils;
import com.tencent.map.geolocation.TencentGeofence;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationListener;
import com.tencent.map.geolocation.TencentLocationManager;
import com.tencent.map.geolocation.TencentLocationRequest;
import io.dcloud.WebAppActivity;
import io.dcloud.common.util.net.NetCheckReceiver;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class b6 extends BroadcastReceiver implements TencentLocationListener, PendingIntent.OnFinished {
    public final Context a;
    public TencentLocationManager b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f82c;
    public final b d;
    public boolean e;

    /* JADX INFO: compiled from: TML */
    public final class a extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            if (message.what != 1) {
                return;
            }
            b6.this.a(true);
        }
    }

    /* JADX INFO: compiled from: TML */
    public static class b {
        public final List<z5> a = new LinkedList();
        public boolean b = false;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Location f83c = null;
        public boolean d = false;

        public void a() {
            this.a.clear();
            this.b = false;
            this.f83c = null;
            this.d = false;
        }
    }

    public b6(Context context, Looper looper) {
        this.d = new b();
        this.e = false;
        TencentLocationRequest.create().setInterval(WebAppActivity.SPLASH_SECOND);
        this.a = context;
        f8.a(context);
        x3.a(context);
        if (f8.d()) {
            f8.c("NewTxLocationManagerImpl", "TxtGeofenceManagerImpl new TxLocationManagerImpl");
        }
        this.b = TencentLocationManager.getInstance(context);
        this.f82c = new a(looper);
        e();
    }

    public void b() {
        if (this.e) {
            return;
        }
        f();
        this.a.unregisterReceiver(this);
        this.e = true;
    }

    public final void c(String str) {
        if (this.d.d) {
            return;
        }
        a(str);
        this.d.d = true;
        this.f82c.sendEmptyMessage(1);
    }

    public List<TencentGeofence> d() {
        ArrayList arrayList = new ArrayList();
        synchronized (this.d) {
            Iterator<z5> it = this.d.a.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().a);
            }
        }
        return arrayList;
    }

    public final void e() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.SCREEN_ON");
        intentFilter.addAction("com.tencent.map.geolocation.wakeup");
        intentFilter.addAction("android.intent.action.ACTION_POWER_DISCONNECTED");
        intentFilter.addAction(NetCheckReceiver.netACTION);
        this.a.registerReceiver(this, intentFilter, null, this.f82c);
    }

    public void f() {
        a();
        synchronized (this.d) {
            this.d.a.clear();
            d("removeAllFence: --> schedule update fence");
        }
    }

    public final void g() {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        Iterator<z5> it = this.d.a.iterator();
        while (it.hasNext()) {
            z5 next = it.next();
            if (next.f220c < jElapsedRealtime) {
                it.remove();
                if (f8.d()) {
                    f8.c("GeofenceManager", "remove expired fence, " + next.a.getTag());
                }
            }
        }
    }

    public final void h() {
        this.d.a();
    }

    @Override // com.tencent.map.geolocation.TencentLocationListener
    public void onLocationChanged(TencentLocation tencentLocation, int i, String str) {
        Location locationA = a6.a(tencentLocation, false);
        if (f8.d()) {
            f8.b("GeofenceManager", "onLocationChanged geofence");
        }
        if (tencentLocation == null || i != 0) {
            if (f8.d()) {
                f8.b("GeofenceManager", "location error, " + i + ", " + str);
                return;
            }
            return;
        }
        synchronized (this.d) {
            if (this.d.b) {
                this.d.f83c = locationA;
            }
            a("onLocationChanged: fresh location got --> update fences");
            this.f82c.removeMessages(1);
            a(false);
        }
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        String action = intent.getAction();
        synchronized (this.d) {
            boolean z = c() == null;
            if ("android.intent.action.SCREEN_ON".equals(action) && z) {
                c("onReceive: screen_on and no_fresh_location --> schedule update fence");
            }
        }
    }

    @Override // android.app.PendingIntent.OnFinished
    public void onSendFinished(PendingIntent pendingIntent, Intent intent, int i, String str, Bundle bundle) {
    }

    @Override // com.tencent.map.geolocation.TencentLocationListener
    public void onStatusUpdate(String str, int i, String str2) {
    }

    /* JADX WARN: Removed duplicated region for block: B:42:0x0148  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean a(com.tencent.map.geolocation.TencentGeofence.FencePoint r14, java.util.List<com.tencent.map.geolocation.TencentGeofence.FencePoint> r15) {
        /*
            Method dump skipped, instruction units count: 344
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.b6.a(com.tencent.map.geolocation.TencentGeofence$FencePoint, java.util.List):boolean");
    }

    public final void b(TencentGeofence tencentGeofence, PendingIntent pendingIntent) {
        if (f8.d()) {
            f8.c("GeofenceManager", "removeFence: fence=" + tencentGeofence + ", intent=" + pendingIntent);
        }
        synchronized (this.d) {
            Iterator<z5> it = this.d.a.iterator();
            while (it.hasNext()) {
                z5 next = it.next();
                if (next.d.equals(pendingIntent)) {
                    if (tencentGeofence == null) {
                        it.remove();
                    } else if (tencentGeofence.equals(next.a)) {
                        it.remove();
                        if (f8.d()) {
                            f8.c("GeofenceManager", "remove fence: " + next.a.getTag());
                        }
                    }
                }
            }
            d("removeFence: --> schedule update fence");
        }
    }

    public final Location c() {
        b bVar = this.d;
        Location locationA = bVar.f83c;
        List<z5> list = bVar.a;
        if (locationA == null && !list.isEmpty()) {
            locationA = a6.a(this.b.getLastKnownLocation(), false);
        }
        if (locationA == null) {
            if (f8.d()) {
                f8.c("GeofenceManager", "location is null");
            }
            return null;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - locationA.getTime() < 60000) {
            return locationA;
        }
        if (f8.d()) {
            f8.c("GeofenceManager", "location timeout, " + (jCurrentTimeMillis - locationA.getTime()));
        }
        return null;
    }

    public final void d(String str) {
        if (this.d.d) {
            return;
        }
        a(str);
        this.d.d = true;
        this.f82c.sendEmptyMessage(1);
    }

    public void b(String str) {
        a();
        if (f8.d()) {
            f8.c("GeofenceManager", "removeFence: tag=" + str);
        }
        synchronized (this.d) {
            Iterator<z5> it = this.d.a.iterator();
            while (it.hasNext()) {
                TencentGeofence tencentGeofence = it.next().a;
                if (tencentGeofence == null || TextUtils.equals(tencentGeofence.getTag(), str)) {
                    it.remove();
                }
            }
            d("removeFence: " + str + " removed --> schedule update fence");
        }
    }

    public final void b(PendingIntent pendingIntent) {
        if (f8.d()) {
            f8.c("GeofenceManager", "sendIntentExit: pendingIntent=" + pendingIntent);
        }
        Intent intent = new Intent();
        intent.putExtra("entering", false);
        a(pendingIntent, intent);
    }

    public final void a() {
        if (this.e) {
            throw new IllegalStateException("this object has been destroyed!");
        }
    }

    public void a(TencentGeofence tencentGeofence, PendingIntent pendingIntent) {
        a();
        if (tencentGeofence != null && pendingIntent != null) {
            if (tencentGeofence.getType() == 1 && (tencentGeofence.getPolygonFence() == null || tencentGeofence.getPolygonFence().getPointList().size() < 3)) {
                throw new IllegalArgumentException("polygon edge points < 3");
            }
            if (f8.d()) {
                f8.c("GeofenceManager", "addFence: geofence=" + tencentGeofence + ", intent=" + pendingIntent);
            }
            z5 z5Var = new z5(tencentGeofence, tencentGeofence.getExpireAt(), "packageName", pendingIntent);
            b bVar = this.d;
            List<z5> list = bVar.a;
            synchronized (bVar) {
                int size = list.size() - 1;
                while (true) {
                    if (size < 0) {
                        break;
                    }
                    z5 z5Var2 = list.get(size);
                    if (tencentGeofence.equals(z5Var2.a) && pendingIntent.equals(z5Var2.d)) {
                        if (f8.d()) {
                            f8.b("GeofenceManager", "fence " + z5Var2.a.getTag() + " is exits, remove old one.");
                        }
                        list.remove(size);
                    } else {
                        size--;
                    }
                }
                list.add(z5Var);
                d("addFence: --> schedule update fence");
            }
            return;
        }
        throw null;
    }

    public b6(Context context) {
        this(context, Looper.myLooper());
    }

    public void a(TencentGeofence tencentGeofence) {
        a();
        if (tencentGeofence == null) {
            return;
        }
        if (f8.d()) {
            f8.c("GeofenceManager", "removeFence: fence=" + tencentGeofence);
        }
        synchronized (this.d) {
            Iterator<z5> it = this.d.a.iterator();
            while (it.hasNext()) {
                if (tencentGeofence.equals(it.next().a)) {
                    it.remove();
                }
            }
            d("removeFence: --> schedule update fence");
        }
    }

    public final void a(boolean z) {
        LinkedList linkedList = new LinkedList();
        LinkedList linkedList2 = new LinkedList();
        synchronized (this.d) {
            this.d.d = false;
            g();
            Location locationC = c();
            a("updateFences: fresh_location=" + locationC);
            List<z5> list = this.d.a;
            if (locationC != null) {
                a6.a(locationC);
                for (z5 z5Var : list) {
                    int iA = z5Var.a(locationC);
                    if ((iA & 1) != 0) {
                        if (f8.d()) {
                            f8.c("GeofenceManager", "fence enter, " + z5Var.a.getTag());
                        }
                        linkedList.add(z5Var.d);
                    }
                    if ((iA & 2) != 0) {
                        if (f8.d()) {
                            f8.c("GeofenceManager", "fence exit, " + z5Var.a.getTag());
                        }
                        linkedList2.add(z5Var.d);
                    }
                }
            }
            if (!list.isEmpty() && !this.d.b) {
                this.d.b = true;
                this.b.addLocationListener(this);
                if (f8.d()) {
                    f8.c("GeofenceManager", "updateFences, addLocationListener");
                }
            } else if (list.isEmpty() && this.d.b) {
                this.d.b = false;
                this.b.removeLocationListener(this);
                h();
                if (f8.d()) {
                    f8.c("GeofenceManager", "updateFences, removeLocationListener");
                }
            }
        }
        Iterator it = linkedList2.iterator();
        while (it.hasNext()) {
            b((PendingIntent) it.next());
        }
        Iterator it2 = linkedList.iterator();
        while (it2.hasNext()) {
            a((PendingIntent) it2.next());
        }
    }

    public final void a(PendingIntent pendingIntent) {
        if (f8.d()) {
            f8.c("GeofenceManager", "sendIntentEnter: pendingIntent=" + pendingIntent);
        }
        Intent intent = new Intent();
        intent.putExtra("entering", true);
        a(pendingIntent, intent);
    }

    public final void a(PendingIntent pendingIntent, Intent intent) {
        PendingIntent pendingIntent2;
        try {
            pendingIntent2 = pendingIntent;
        } catch (PendingIntent.CanceledException unused) {
            pendingIntent2 = pendingIntent;
        }
        try {
            pendingIntent2.send(this.a, 0, intent, this, null);
        } catch (PendingIntent.CanceledException unused2) {
            b(null, pendingIntent2);
        }
    }

    public static void a(String str) {
        if (f8.d()) {
            f8.c("GeofenceManager", str);
        }
    }
}
