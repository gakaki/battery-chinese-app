package c.t.m.g;

import android.location.Location;
import androidx.camera.camera2.internal.compat.CameraAccessExceptionCompat;
import com.taobao.weex.el.parse.Operators;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class f7 extends j2 {
    public final Location a;
    public final long b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f109c;
    public final int d;
    public final int e;
    public final a f;

    /* JADX INFO: compiled from: TML */
    public enum a {
        NONE,
        GPS,
        PDR,
        VDR
    }

    public f7(Location location, long j, int i, int i2, int i3, a aVar) {
        this.a = location;
        this.b = j;
        this.f109c = i;
        this.d = i2;
        this.e = i3;
        this.f = aVar;
    }

    @Override // c.t.m.g.j2
    public int a() {
        return CameraAccessExceptionCompat.CAMERA_CHARACTERISTICS_CREATION_ERROR;
    }

    public String toString() {
        return "TxGpsInfo [location=" + this.a + ", gpsTime=" + this.b + ", visbleSatelliteNum=" + this.f109c + ", usedSatelliteNum=" + this.d + ", gpsStatus=" + this.e + Operators.ARRAY_END_STR;
    }
}
