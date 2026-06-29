package OooO0o0;

import android.view.ScaleGestureDetector;
import androidx.camera.core.Camera;
import androidx.camera.core.ZoomState;

/* JADX INFO: renamed from: OooO0o0.OooO0Oo, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0160OooO0Oo extends ScaleGestureDetector.SimpleOnScaleGestureListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ C0161OooO0o0 f46OooO00o;

    public C0160OooO0Oo(C0161OooO0o0 c0161OooO0o0) {
        this.f46OooO00o = c0161OooO0o0;
    }

    @Override // android.view.ScaleGestureDetector.SimpleOnScaleGestureListener, android.view.ScaleGestureDetector.OnScaleGestureListener
    public final boolean onScale(ScaleGestureDetector scaleGestureDetector) {
        float scaleFactor = scaleGestureDetector.getScaleFactor();
        Camera camera = this.f46OooO00o.f50OooO0OO;
        if (camera == null) {
            return true;
        }
        float zoomRatio = camera.getCameraInfo().getZoomState().getValue().getZoomRatio();
        C0161OooO0o0 c0161OooO0o0 = this.f46OooO00o;
        float f = zoomRatio * scaleFactor;
        Camera camera2 = c0161OooO0o0.f50OooO0OO;
        if (camera2 == null) {
            return true;
        }
        ZoomState value = camera2.getCameraInfo().getZoomState().getValue();
        float maxZoomRatio = value.getMaxZoomRatio();
        c0161OooO0o0.f50OooO0OO.getCameraControl().setZoomRatio(Math.max(Math.min(f, maxZoomRatio), value.getMinZoomRatio()));
        return true;
    }
}
