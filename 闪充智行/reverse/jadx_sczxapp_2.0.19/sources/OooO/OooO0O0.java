package OooO;

import OooO0oO.C0163OooO0O0;
import android.content.Intent;
import android.view.View;
import com.xtao.barcodescan.ui.ScanPreviewActivity;
import com.xtao.barcodescan.view.ScanActionMenuView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class OooO0O0 implements View.OnClickListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ScanActionMenuView f7OooO00o;

    public OooO0O0(ScanActionMenuView scanActionMenuView) {
        this.f7OooO00o = scanActionMenuView;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        InterfaceC0151OooO0Oo interfaceC0151OooO0Oo = this.f7OooO00o.f586OooO0oo;
        if (interfaceC0151OooO0Oo != null) {
            ScanPreviewActivity scanPreviewActivity = ((C0163OooO0O0) interfaceC0151OooO0Oo).f57OooO00o;
            WeakReference weakReference = ScanPreviewActivity.OooOO0O;
            scanPreviewActivity.getClass();
            scanPreviewActivity.setResult(2, new Intent());
            scanPreviewActivity.OooO00o();
        }
    }
}
