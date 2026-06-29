package c.t.m.g;

import android.location.Location;
import androidx.camera.camera2.internal.compat.CameraAccessExceptionCompat;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class m2 extends j2 {
    public Location a;

    public m2(Location location) {
        this.a = new Location(location);
    }

    @Override // c.t.m.g.j2
    public int a() {
        return CameraAccessExceptionCompat.CAMERA_UNAVAILABLE_DO_NOT_DISTURB;
    }
}
