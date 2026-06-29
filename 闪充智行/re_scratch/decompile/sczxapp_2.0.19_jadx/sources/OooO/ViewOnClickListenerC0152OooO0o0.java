package OooO;

import OooO0oO.C0164OooO0OO;
import android.view.View;
import com.xtao.barcodescan.view.ScanResultPointView;

/* JADX INFO: renamed from: OooO.OooO0o0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class ViewOnClickListenerC0152OooO0o0 implements View.OnClickListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ScanResultPointView f9OooO00o;

    public ViewOnClickListenerC0152OooO0o0(ScanResultPointView scanResultPointView) {
        this.f9OooO00o = scanResultPointView;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        InterfaceC0154OooO0oo interfaceC0154OooO0oo = this.f9OooO00o.f590OooO0OO;
        if (interfaceC0154OooO0oo != null) {
            ((C0164OooO0OO) interfaceC0154OooO0oo).OooO00o();
        }
        this.f9OooO00o.OooOO0.removeAllViews();
    }
}
