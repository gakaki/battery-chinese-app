package OooO;

import OooO0oO.C0163OooO0O0;
import android.view.View;
import androidx.camera.core.Camera;
import com.xtao.barcodescan.R;
import com.xtao.barcodescan.ui.ScanPreviewActivity;
import com.xtao.barcodescan.view.ScanActionMenuView;

/* JADX INFO: loaded from: classes.dex */
public final class OooO00o implements View.OnClickListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ScanActionMenuView f6OooO00o;

    public OooO00o(ScanActionMenuView scanActionMenuView) {
        this.f6OooO00o = scanActionMenuView;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        InterfaceC0151OooO0Oo interfaceC0151OooO0Oo = this.f6OooO00o.f586OooO0oo;
        if (interfaceC0151OooO0Oo != null) {
            ScanPreviewActivity scanPreviewActivity = ((C0163OooO0O0) interfaceC0151OooO0Oo).f57OooO00o;
            boolean z = scanPreviewActivity.f571OooO0O0;
            if (z) {
                if (z) {
                    scanPreviewActivity.f571OooO0O0 = false;
                    ScanActionMenuView scanActionMenuView = scanPreviewActivity.f569OooO;
                    scanActionMenuView.f580OooO0O0.setImageResource(R.drawable.mn_icon_scan_flash_light_off);
                    scanActionMenuView.f581OooO0OO.setText(scanActionMenuView.f578OooO.OooOOo);
                    Camera camera = scanPreviewActivity.f573OooO0Oo.f50OooO0OO;
                    if (camera != null) {
                        camera.getCameraControl().enableTorch(false);
                        return;
                    }
                    return;
                }
                return;
            }
            if (z) {
                return;
            }
            scanPreviewActivity.f571OooO0O0 = true;
            ScanActionMenuView scanActionMenuView2 = scanPreviewActivity.f569OooO;
            scanActionMenuView2.f580OooO0O0.setImageResource(R.drawable.mn_icon_scan_flash_light_on);
            scanActionMenuView2.f581OooO0OO.setText(scanActionMenuView2.f578OooO.OooOOoo);
            Camera camera2 = scanPreviewActivity.f573OooO0Oo.f50OooO0OO;
            if (camera2 != null) {
                camera2.getCameraControl().enableTorch(true);
            }
        }
    }
}
