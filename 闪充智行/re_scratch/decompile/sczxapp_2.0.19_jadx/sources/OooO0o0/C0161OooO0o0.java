package OooO0o0;

import OooO0O0.C0155OooO0Oo;
import OooO0oo.C0169OooO00o;
import android.content.Context;
import android.view.ScaleGestureDetector;
import androidx.camera.core.Camera;
import androidx.camera.lifecycle.ProcessCameraProvider;
import androidx.camera.view.PreviewView;
import androidx.lifecycle.LifecycleOwner;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: renamed from: OooO0o0.OooO0o0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0161OooO0o0 {

    /* JADX INFO: renamed from: OooO, reason: collision with root package name */
    public final Context f47OooO;

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public ListenableFuture f48OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public LifecycleOwner f49OooO0O0;

    /* JADX INFO: renamed from: OooO0OO, reason: collision with root package name */
    public Camera f50OooO0OO;

    /* JADX INFO: renamed from: OooO0Oo, reason: collision with root package name */
    public long f51OooO0Oo;

    /* JADX INFO: renamed from: OooO0o, reason: collision with root package name */
    public float f52OooO0o;

    /* JADX INFO: renamed from: OooO0o0, reason: collision with root package name */
    public boolean f53OooO0o0;

    /* JADX INFO: renamed from: OooO0oO, reason: collision with root package name */
    public float f54OooO0oO;

    /* JADX INFO: renamed from: OooO0oo, reason: collision with root package name */
    public PreviewView f55OooO0oo;
    public final C0155OooO0Oo OooOO0;
    public OooO0OO.OooO00o OooOO0O;
    public OooO0o.OooO0OO OooOO0o;
    public final C0169OooO00o OooOOO0;

    /* JADX WARN: Multi-variable type inference failed */
    public C0161OooO0o0(Context context, PreviewView previewView) {
        C0160OooO0Oo c0160OooO0Oo = new C0160OooO0Oo(this);
        this.f47OooO = context;
        this.f55OooO0oo = previewView;
        this.f49OooO0O0 = (LifecycleOwner) context;
        this.OooOOO0 = new C0169OooO00o(context);
        C0155OooO0Oo c0155OooO0Oo = new C0155OooO0Oo();
        this.OooOO0 = c0155OooO0Oo;
        c0155OooO0Oo.f18OooO0Oo = this.f55OooO0oo;
        c0155OooO0Oo.f17OooO0OO = true;
        c0155OooO0Oo.f15OooO00o = new C0158OooO0O0(this);
        this.f55OooO0oo.setOnTouchListener(new ViewOnTouchListenerC0159OooO0OO(this, new ScaleGestureDetector(context, c0160OooO0Oo)));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void OooO00o() {
        try {
            this.f55OooO0oo = null;
            this.f49OooO0O0 = null;
            ListenableFuture listenableFuture = this.f48OooO00o;
            if (listenableFuture != null) {
                ((ProcessCameraProvider) listenableFuture.get()).unbindAll();
            }
        } catch (Exception unused) {
        }
    }
}
