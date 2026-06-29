package OooO0O0;

import androidx.camera.core.ImageProxy;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;

/* JADX INFO: loaded from: classes.dex */
public final class OooO0O0 implements OnCompleteListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ImageProxy f12OooO00o;

    public OooO0O0(ImageProxy imageProxy) {
        this.f12OooO00o = imageProxy;
    }

    @Override // com.google.android.gms.tasks.OnCompleteListener
    public final void onComplete(Task task) {
        this.f12OooO00o.close();
    }
}
