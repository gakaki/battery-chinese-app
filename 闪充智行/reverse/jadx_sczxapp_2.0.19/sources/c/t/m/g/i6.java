package c.t.m.g;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import androidx.vectordrawable.graphics.drawable.PathInterpolatorCompat;
import com.taobao.weex.ui.module.WXModalUIModule;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationListener;
import com.tencent.map.geolocation.TencentLocationManager;
import com.tencent.map.geolocation.TencentLocationRequest;
import io.dcloud.WebAppActivity;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class i6 {
    public static i6 e;
    public v5 a;
    public TencentLocationListener b;
    public long d = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public b f127c = new b();

    /* JADX INFO: compiled from: TML */
    public class b extends Handler {
        public b() {
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i;
            String str;
            if (message.what != 1) {
                return;
            }
            t8 t8Var = (t8) s8.a(i6.this.a).a();
            if (t8Var == null) {
                if (f8.d()) {
                    f8.b("LocSceneProvider", "drPosition is null");
                    return;
                }
                return;
            }
            if (t8Var == t8.l) {
                str = "ERROR_NETWORK";
                i = 1;
            } else {
                i = 0;
                str = WXModalUIModule.OK;
            }
            if ((t8Var.getProvider() != null && !TencentLocation.NETWORK_PROVIDER.equals(t8Var.getProvider())) || System.currentTimeMillis() - i6.this.d > WebAppActivity.SPLASH_SECOND) {
                i6.this.b.onLocationChanged(t8Var, i, str);
            }
            i6.this.f127c.sendEmptyMessageDelayed(1, 1000L);
        }
    }

    public i6(v5 v5Var) {
        this.a = v5Var;
    }

    public static i6 a(v5 v5Var) {
        if (e == null) {
            synchronized (i6.class) {
                if (e == null) {
                    e = new i6(v5Var);
                }
            }
        }
        return e;
    }

    public void b(int i, TencentLocationListener tencentLocationListener) {
        if (i == 12) {
            TencentLocationManager.getInstance(this.a.a).removeUpdates(tencentLocationListener);
        } else if (i == 11) {
            s8.a(this.a).d();
            this.f127c.removeCallbacksAndMessages(null);
            this.d = 0L;
        }
        if (f8.d()) {
            f8.c("LocSceneProvider", "stopLoc scene = " + i);
        }
    }

    public int a(int i, TencentLocationListener tencentLocationListener) {
        int iA;
        if (i == 10) {
            TencentLocationRequest tencentLocationRequestCreate = TencentLocationRequest.create();
            tencentLocationRequestCreate.setLocMode(10).setAllowGPS(true).setGpsFirst(true).setGpsFirstTimeOut(PathInterpolatorCompat.MAX_NUM_POINTS).setRequestLevel(3);
            int iRequestSingleFreshLocation = TencentLocationManager.getInstance(this.a.a).requestSingleFreshLocation(tencentLocationRequestCreate, tencentLocationListener, Looper.getMainLooper());
            if (f8.d()) {
                f8.c("LocSceneProvider", "requestLoc SIGN_IN_SCENE res: " + iRequestSingleFreshLocation);
            }
            return iRequestSingleFreshLocation;
        }
        if (i == 12) {
            TencentLocationRequest tencentLocationRequestCreate2 = TencentLocationRequest.create();
            tencentLocationRequestCreate2.setLocMode(10).setAllowGPS(true).setLocMode(12).setInterval(1000L);
            int iRequestLocationUpdates = TencentLocationManager.getInstance(this.a.a).requestLocationUpdates(tencentLocationRequestCreate2, tencentLocationListener, Looper.getMainLooper());
            if (f8.d()) {
                f8.c("LocSceneProvider", "requestLoc TRANSPORT_SCENE res: " + iRequestLocationUpdates);
            }
            return iRequestLocationUpdates;
        }
        if (i != 11) {
            return 0;
        }
        if (s8.a(this.a).b()) {
            this.b = tencentLocationListener;
            iA = s8.a(this.a).a(TencentLocationManager.DR_TYPE_WALK);
            if (iA == 0) {
                if (this.d == 0) {
                    this.d = System.currentTimeMillis();
                }
                this.f127c.sendEmptyMessageDelayed(1, 1000L);
            }
        } else {
            iA = -1;
        }
        if (f8.d()) {
            f8.c("LocSceneProvider", "requestLoc SPORT_SCENE res: " + iA);
        }
        return iA;
    }
}
