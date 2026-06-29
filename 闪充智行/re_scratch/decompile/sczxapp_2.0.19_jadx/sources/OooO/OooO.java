package OooO;

import android.animation.ValueAnimator;
import android.graphics.Rect;
import com.xtao.barcodescan.view.ViewfinderView;

/* JADX INFO: loaded from: classes.dex */
public final class OooO implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ViewfinderView f5OooO00o;

    public OooO(ViewfinderView viewfinderView) {
        this.f5OooO00o = viewfinderView;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        ViewfinderView viewfinderView = this.f5OooO00o;
        if (viewfinderView.OooOo0) {
            viewfinderView.OooOO0O = ((Integer) valueAnimator.getAnimatedValue()).intValue();
            try {
                ViewfinderView viewfinderView2 = this.f5OooO00o;
                Rect rect = viewfinderView2.f603OooO0oO;
                viewfinderView2.postInvalidate(rect.left - 2, rect.top - 2, rect.right + 2, rect.bottom + 2);
            } catch (Exception unused) {
                this.f5OooO00o.postInvalidate();
            }
        }
    }
}
