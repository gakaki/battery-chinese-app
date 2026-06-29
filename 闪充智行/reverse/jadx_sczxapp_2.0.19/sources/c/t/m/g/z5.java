package c.t.m.g;

import android.app.PendingIntent;
import android.location.Location;
import com.taobao.weex.el.parse.Operators;
import com.tencent.map.geolocation.TencentGeofence;
import java.util.List;
import java.util.Locale;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class z5 {
    public final TencentGeofence a;
    public final Location b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f220c;
    public final PendingIntent d;
    public final int e;
    public int f = 0;
    public double g = Double.MAX_VALUE;
    public Object h;

    public z5(TencentGeofence tencentGeofence, long j, String str, PendingIntent pendingIntent) {
        double longitude;
        double latitude;
        this.a = tencentGeofence;
        int type = tencentGeofence.getType();
        this.e = type;
        this.f220c = j;
        this.d = pendingIntent;
        this.b = new Location("");
        if (type == 0) {
            latitude = tencentGeofence.getCircleFence().getLatitude();
            longitude = tencentGeofence.getCircleFence().getLongitude();
        } else {
            List<TencentGeofence.FencePoint> pointList = tencentGeofence.getPolygonFence().getPointList();
            int size = pointList.size();
            double longitude2 = 0.0d;
            double latitude2 = 0.0d;
            for (TencentGeofence.FencePoint fencePoint : pointList) {
                latitude2 += fencePoint.getLatitude();
                longitude2 += fencePoint.getLongitude();
            }
            double d = size;
            longitude = longitude2 / d;
            latitude = latitude2 / d;
        }
        this.b.setLatitude(latitude);
        this.b.setLongitude(longitude);
        this.b.setTime(0L);
        this.b.setSpeed(-0.001f);
    }

    public int a(Location location) {
        boolean z;
        if (location == this.h) {
            return 0;
        }
        this.h = location;
        double dA = m8.a(location.getLatitude(), location.getLongitude(), this.b.getLatitude(), this.b.getLongitude());
        this.g = dA;
        if (this.e == 0) {
            z = dA <= ((double) this.a.getCircleFence().getRadius());
        } else {
            boolean zA = b6.a(new TencentGeofence.FencePoint(location.getLatitude(), location.getLongitude()), this.a.getPolygonFence().getPointList());
            if (b()) {
                if (f8.d()) {
                    f8.c("GeofenceState", this.a.getTag() + ", self:" + location.getLatitude() + "," + location.getLongitude() + ", edge:" + this.a.getPolygonFence().getPointList());
                }
                if (f8.d()) {
                    f8.c("GeofenceState", this.a.getTag() + " is polygon? " + zA);
                }
            }
            z = zA;
        }
        if (b()) {
            f8.c("GeofenceState", this.a.getTag() + " is in? " + z);
        }
        int i = this.f;
        if (z) {
            this.f = 1;
            if (i != 1) {
                return 1;
            }
        } else {
            this.f = 2;
            if (i == 1) {
                return 2;
            }
        }
        return 0;
    }

    public final boolean b() {
        return false;
    }

    public String toString() {
        int i = this.f;
        String str = i != 1 ? i != 2 ? Operators.CONDITION_IF_STRING : "OUT" : "IN";
        return this.e == 0 ? String.format(Locale.US, "%s dist=%5gm speed=%.2fm/s state=%s", this.a.toString(), Double.valueOf(this.g), Float.valueOf(a()), str) : String.format(Locale.US, "%s state=%s", this.a.toString(), str);
    }

    public float a() {
        float speed = this.b.getSpeed();
        if (speed <= -0.001f) {
            return -0.001f;
        }
        if (speed > 25.0f) {
            return 25.0f;
        }
        if (speed < 1.0f) {
            return 1.0f;
        }
        return speed;
    }
}
