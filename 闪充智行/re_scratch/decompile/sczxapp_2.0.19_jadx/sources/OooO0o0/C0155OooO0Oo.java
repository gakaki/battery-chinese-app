package OooO0O0;

import OooO0oo.AbstractC0171OooO0OO;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import androidx.camera.core.ImageAnalysis;
import androidx.camera.core.ImageProxy;
import androidx.camera.view.PreviewView;
import com.google.mlkit.vision.barcode.BarcodeScanner;
import com.google.mlkit.vision.barcode.BarcodeScannerOptions;
import com.google.mlkit.vision.barcode.BarcodeScanning;
import com.google.mlkit.vision.common.InputImage;

/* JADX INFO: renamed from: OooO0O0.OooO0Oo, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0155OooO0Oo implements ImageAnalysis.Analyzer {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public OooO0OO.OooO00o f15OooO00o;

    /* JADX INFO: renamed from: OooO0Oo, reason: collision with root package name */
    public PreviewView f18OooO0Oo;

    /* JADX INFO: renamed from: OooO0OO, reason: collision with root package name */
    public volatile boolean f17OooO0OO = true;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public final BarcodeScanner f16OooO0O0 = BarcodeScanning.getClient(new BarcodeScannerOptions.Builder().setBarcodeFormats(0, new int[0]).build());

    @Override // androidx.camera.core.ImageAnalysis.Analyzer
    public final void analyze(ImageProxy imageProxy) {
        Bitmap bitmapOooO00o;
        try {
            bitmapOooO00o = AbstractC0171OooO0OO.OooO00o(imageProxy, imageProxy.getImageInfo().getRotationDegrees());
        } catch (Exception e) {
            e.printStackTrace();
            bitmapOooO00o = null;
        }
        Bitmap bitmapCreateBitmap = bitmapOooO00o;
        PreviewView previewView = this.f18OooO0Oo;
        if (previewView != null) {
            int height = previewView.getHeight();
            int width = this.f18OooO0Oo.getWidth();
            if (bitmapCreateBitmap.getHeight() / bitmapCreateBitmap.getWidth() > this.f18OooO0Oo.getHeight() / this.f18OooO0Oo.getWidth()) {
                int width2 = (bitmapCreateBitmap.getWidth() * height) / width;
                int width3 = bitmapCreateBitmap.getWidth();
                bitmapCreateBitmap = Bitmap.createBitmap(bitmapCreateBitmap, (bitmapCreateBitmap.getWidth() - width3) / 2, (bitmapCreateBitmap.getHeight() - width2) / 2, width3, width2, (Matrix) null, false);
            } else if (bitmapCreateBitmap.getHeight() / bitmapCreateBitmap.getWidth() < this.f18OooO0Oo.getHeight() / this.f18OooO0Oo.getWidth()) {
                int height2 = (bitmapCreateBitmap.getHeight() * width) / height;
                int height3 = bitmapCreateBitmap.getHeight();
                bitmapCreateBitmap = Bitmap.createBitmap(bitmapCreateBitmap, (bitmapCreateBitmap.getWidth() - height2) / 2, (bitmapCreateBitmap.getHeight() - height3) / 2, height2, height3, (Matrix) null, false);
            }
            bitmapCreateBitmap = Bitmap.createScaledBitmap(bitmapCreateBitmap, width, height, true);
        }
        this.f16OooO0O0.process(InputImage.fromBitmap(bitmapCreateBitmap, 0)).addOnSuccessListener(new OooO0OO(this, bitmapCreateBitmap)).addOnCompleteListener(new OooO0O0(imageProxy)).addOnFailureListener(new OooO00o());
    }
}
