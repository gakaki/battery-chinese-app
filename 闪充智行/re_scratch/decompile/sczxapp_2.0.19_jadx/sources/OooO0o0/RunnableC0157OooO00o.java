package OooO0o0;

import androidx.camera.core.CameraSelector;
import androidx.camera.core.ImageAnalysis;
import androidx.camera.core.Preview;
import androidx.camera.lifecycle.ProcessCameraProvider;
import java.util.concurrent.Executors;

/* JADX INFO: renamed from: OooO0o0.OooO00o, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class RunnableC0157OooO00o implements Runnable {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ C0161OooO0o0 f42OooO00o;

    public RunnableC0157OooO00o(C0161OooO0o0 c0161OooO0o0) {
        this.f42OooO00o = c0161OooO0o0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.Runnable
    public final void run() {
        try {
            ProcessCameraProvider processCameraProvider = (ProcessCameraProvider) this.f42OooO00o.f48OooO00o.get();
            Preview previewBuild = new Preview.Builder().build();
            previewBuild.setSurfaceProvider(this.f42OooO00o.f55OooO0oo.getSurfaceProvider());
            CameraSelector cameraSelectorBuild = new CameraSelector.Builder().requireLensFacing(1).build();
            ImageAnalysis imageAnalysisBuild = new ImageAnalysis.Builder().setTargetResolution(OooO0o.OooO00o(this.f42OooO00o.f47OooO)).setBackpressureStrategy(0).build();
            imageAnalysisBuild.setAnalyzer(Executors.newSingleThreadExecutor(), this.f42OooO00o.OooOO0);
            C0161OooO0o0 c0161OooO0o0 = this.f42OooO00o;
            if (c0161OooO0o0.f50OooO0OO != null) {
                ((ProcessCameraProvider) c0161OooO0o0.f48OooO00o.get()).unbindAll();
            }
            C0161OooO0o0 c0161OooO0o02 = this.f42OooO00o;
            c0161OooO0o02.f50OooO0OO = processCameraProvider.bindToLifecycle(c0161OooO0o02.f49OooO0O0, cameraSelectorBuild, imageAnalysisBuild, previewBuild);
        } catch (Exception unused) {
        }
    }
}
