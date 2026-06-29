package OooO0oO;

import android.graphics.Bitmap;
import com.google.mlkit.vision.common.InputImage;
import com.xtao.barcodescan.ui.ScanPreviewActivity;

/* JADX INFO: renamed from: OooO0oO.OooO0oo, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class RunnableC0168OooO0oo implements Runnable {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ Bitmap f64OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public final /* synthetic */ ScanPreviewActivity f65OooO0O0;

    public RunnableC0168OooO0oo(ScanPreviewActivity scanPreviewActivity, Bitmap bitmap) {
        this.f65OooO0O0 = scanPreviewActivity;
        this.f64OooO00o = bitmap;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f65OooO0O0.f573OooO0Oo.OooOO0.f16OooO0O0.process(InputImage.fromBitmap(this.f64OooO00o, 0)).addOnSuccessListener(new C0167OooO0oO(this)).addOnFailureListener(new C0165OooO0Oo());
    }
}
