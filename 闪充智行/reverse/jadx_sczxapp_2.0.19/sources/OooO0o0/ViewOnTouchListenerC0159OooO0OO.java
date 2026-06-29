package OooO0o0;

import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import androidx.camera.core.FocusMeteringAction;

/* JADX INFO: renamed from: OooO0o0.OooO0OO, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class ViewOnTouchListenerC0159OooO0OO implements View.OnTouchListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ScaleGestureDetector f44OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public final /* synthetic */ C0161OooO0o0 f45OooO0O0;

    public ViewOnTouchListenerC0159OooO0OO(C0161OooO0o0 c0161OooO0o0, ScaleGestureDetector scaleGestureDetector) {
        this.f45OooO0O0 = c0161OooO0o0;
        this.f44OooO00o = scaleGestureDetector;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        C0161OooO0o0 c0161OooO0o0 = this.f45OooO0O0;
        c0161OooO0o0.getClass();
        if (motionEvent.getPointerCount() == 1) {
            int action = motionEvent.getAction();
            if (action == 0) {
                c0161OooO0o0.f53OooO0o0 = true;
                c0161OooO0o0.f52OooO0o = motionEvent.getX();
                c0161OooO0o0.f54OooO0oO = motionEvent.getY();
                c0161OooO0o0.f51OooO0Oo = System.currentTimeMillis();
            } else if (action != 1) {
                if (action == 2) {
                    float f = c0161OooO0o0.f52OooO0o;
                    float f2 = c0161OooO0o0.f54OooO0oO;
                    float x = f - motionEvent.getX();
                    float y = f2 - motionEvent.getY();
                    c0161OooO0o0.f53OooO0o0 = ((float) Math.sqrt((double) ((y * y) + (x * x)))) < 20.0f;
                }
            } else if (c0161OooO0o0.f53OooO0o0 && c0161OooO0o0.f51OooO0Oo + 150 > System.currentTimeMillis()) {
                float x2 = motionEvent.getX();
                float y2 = motionEvent.getY();
                if (c0161OooO0o0.f50OooO0OO != null) {
                    c0161OooO0o0.f50OooO0OO.getCameraControl().startFocusAndMetering(new FocusMeteringAction.Builder(c0161OooO0o0.f55OooO0oo.getMeteringPointFactory().createPoint(x2, y2)).build());
                }
            }
        }
        OooO0o.OooO0OO oooO0OO = this.f45OooO0O0.OooOO0o;
        if (oooO0OO == null || !oooO0OO.OooOO0O) {
            return false;
        }
        return this.f44OooO00o.onTouchEvent(motionEvent);
    }
}
