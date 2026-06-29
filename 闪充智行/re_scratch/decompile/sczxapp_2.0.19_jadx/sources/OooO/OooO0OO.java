package OooO;

import OooO0oO.C0163OooO0O0;
import android.view.View;
import com.xtao.barcodescan.view.ScanActionMenuView;

/* JADX INFO: loaded from: classes.dex */
public final class OooO0OO implements View.OnClickListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ScanActionMenuView f8OooO00o;

    public OooO0OO(ScanActionMenuView scanActionMenuView) {
        this.f8OooO00o = scanActionMenuView;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        InterfaceC0151OooO0Oo interfaceC0151OooO0Oo = this.f8OooO00o.f586OooO0oo;
        if (interfaceC0151OooO0Oo != null) {
            ((C0163OooO0O0) interfaceC0151OooO0Oo).f57OooO00o.OooO0O0();
        }
    }
}
