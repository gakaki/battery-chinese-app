package c.t.m.g;

import android.location.GnssMeasurementsEvent;
import android.location.GnssNavigationMessage;
import android.location.GnssStatus;
import android.location.GpsStatus;
import android.location.LocationManager;
import android.location.OnNmeaMessageListener;
import android.os.Build;
import android.os.Looper;
import android.os.Message;
import androidx.core.graphics.ColorKt$$ExternalSyntheticApiModelOutline0;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class v0 extends i3 {
    public int e = 0;
    public volatile g f = g.a;
    public LocationManager g = null;
    public Object h;
    public Object i;
    public Object j;
    public Object k;
    public Object l;
    public Object m;

    /* JADX INFO: compiled from: TML */
    public class a extends GnssMeasurementsEvent.Callback {
        public a() {
        }

        @Override // android.location.GnssMeasurementsEvent.Callback
        public void onGnssMeasurementsReceived(GnssMeasurementsEvent gnssMeasurementsEvent) {
            v0.this.f.a(gnssMeasurementsEvent);
        }

        @Override // android.location.GnssMeasurementsEvent.Callback
        public void onStatusChanged(int i) {
            v0.this.f.a(i);
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b extends GnssNavigationMessage.Callback {
        public b() {
        }

        @Override // android.location.GnssNavigationMessage.Callback
        public void onGnssNavigationMessageReceived(GnssNavigationMessage gnssNavigationMessage) {
            v0.this.f.b(gnssNavigationMessage);
        }

        @Override // android.location.GnssNavigationMessage.Callback
        public void onStatusChanged(int i) {
            v0.this.f.b(i);
        }
    }

    /* JADX INFO: compiled from: TML */
    public class c extends GnssStatus.Callback {
        public c() {
        }

        @Override // android.location.GnssStatus.Callback
        public void onFirstFix(int i) {
            v0.this.f.c(i);
            v0.this.f.d(3);
        }

        @Override // android.location.GnssStatus.Callback
        public void onSatelliteStatusChanged(GnssStatus gnssStatus) {
            v0.this.f.c(gnssStatus);
            v0.this.f.d(4);
        }

        @Override // android.location.GnssStatus.Callback
        public void onStarted() {
            v0.this.f.a();
            v0.this.f.d(1);
        }

        @Override // android.location.GnssStatus.Callback
        public void onStopped() {
            v0.this.f.b();
            v0.this.f.d(2);
        }
    }

    /* JADX INFO: compiled from: TML */
    public class d implements GpsStatus.Listener {
        public d() {
        }

        @Override // android.location.GpsStatus.Listener
        public void onGpsStatusChanged(int i) {
            v0.this.f.d(i);
        }
    }

    /* JADX INFO: compiled from: TML */
    public class e implements OnNmeaMessageListener {
        public e() {
        }

        @Override // android.location.OnNmeaMessageListener
        public void onNmeaMessage(String str, long j) {
            v0.this.f.a(j, str);
        }
    }

    /* JADX INFO: compiled from: TML */
    public class f implements GpsStatus.NmeaListener {
        public f() {
        }

        @Override // android.location.GpsStatus.NmeaListener
        public void onNmeaReceived(long j, String str) {
            v0.this.f.a(j, str);
        }
    }

    /* JADX INFO: compiled from: TML */
    public static abstract class g {
        public static final g a = new a();

        /* JADX INFO: compiled from: TML */
        public class a extends g {
        }

        public void a() {
        }

        public void a(int i) {
        }

        public void a(long j, String str) {
        }

        public void a(Object obj) {
        }

        public void b() {
        }

        public void b(int i) {
        }

        public void b(Object obj) {
        }

        public void c(int i) {
        }

        public void c(Object obj) {
        }

        public void d(int i) {
        }
    }

    @Override // c.t.m.g.l3
    public String a() {
        return "GpsExtraInfoPro";
    }

    @Override // c.t.m.g.i3
    public void a(Message message) {
    }

    @Override // c.t.m.g.l3
    public void c() {
        if (this.g != null) {
            j();
            i();
            if (Build.VERSION.SDK_INT >= 24) {
                if ((this.e & 8) != 0) {
                    this.g.unregisterGnssMeasurementsCallback(ColorKt$$ExternalSyntheticApiModelOutline0.m185m(this.m));
                    this.m = null;
                }
                if ((this.e & 16) != 0) {
                    this.g.unregisterGnssNavigationMessageCallback(e8$$ExternalSyntheticApiModelOutline3.m338m(this.l));
                    this.l = null;
                }
            }
        }
        this.e = 0;
        this.f = g.a;
        this.g = null;
    }

    public final void g() {
        if ((this.e & 4) == 0) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 24) {
            e eVar = new e();
            this.k = eVar;
            this.g.addNmeaListener(e8$$ExternalSyntheticApiModelOutline3.m340m((Object) eVar), d());
        } else {
            f fVar = new f();
            this.i = fVar;
            d5.a(this.g, "addNmeaListener", new Class[]{GpsStatus.NmeaListener.class}, new Object[]{fVar});
        }
    }

    public final void h() {
        if ((this.e & 2) == 0) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 24) {
            c cVar = new c();
            this.j = cVar;
            this.g.registerGnssStatusCallback(e8$$ExternalSyntheticApiModelOutline3.m339m((Object) cVar), d());
        } else {
            d dVar = new d();
            this.h = dVar;
            this.g.addGpsStatusListener(dVar);
        }
    }

    public final void i() {
        if ((this.e & 4) == 0) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 24) {
            this.g.removeNmeaListener(e8$$ExternalSyntheticApiModelOutline3.m340m(this.k));
            this.k = null;
        } else {
            d5.a(this.g, "removeNmeaListener", new Class[]{GpsStatus.NmeaListener.class}, new Object[]{this.i});
            this.i = null;
        }
    }

    public final void j() {
        if ((this.e & 2) == 0) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 24) {
            this.g.unregisterGnssStatusCallback(e8$$ExternalSyntheticApiModelOutline3.m339m(this.j));
            this.j = null;
        } else {
            this.g.removeGpsStatusListener((GpsStatus.Listener) this.h);
            this.h = null;
        }
    }

    public void a(int i, g gVar, Looper looper) {
        synchronized (this.b) {
            if (gVar == null) {
                return;
            }
            this.e = i;
            this.f = gVar;
            b(looper);
        }
    }

    @Override // c.t.m.g.l3
    public int a(Looper looper) {
        if (this.f != g.a) {
            LocationManager locationManager = (LocationManager) x3.a().getSystemService("location");
            this.g = locationManager;
            if (locationManager == null) {
                return -1;
            }
            h();
            g();
            if (Build.VERSION.SDK_INT < 24) {
                return 0;
            }
            if ((this.e & 8) != 0) {
                a aVar = new a();
                this.m = aVar;
                this.g.registerGnssMeasurementsCallback(ColorKt$$ExternalSyntheticApiModelOutline0.m185m((Object) aVar), d());
            }
            if ((this.e & 16) == 0) {
                return 0;
            }
            b bVar = new b();
            this.l = bVar;
            this.g.registerGnssNavigationMessageCallback(e8$$ExternalSyntheticApiModelOutline3.m338m((Object) bVar), d());
            return 0;
        }
        throw new IllegalStateException("Please invoke startup(GpsRequest,GpsInfoCallback,Looper).");
    }
}
