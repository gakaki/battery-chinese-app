package OooO0Oo;

import android.app.Activity;
import android.app.FragmentManager;

/* JADX INFO: renamed from: OooO0Oo.OooO00o, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0156OooO00o {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final OooO0OO f19OooO00o;

    public C0156OooO00o(Activity activity) {
        FragmentManager fragmentManager = activity.getFragmentManager();
        OooO0OO oooO0OO = (OooO0OO) fragmentManager.findFragmentByTag("on_act_result_event_dispatcher");
        if (oooO0OO == null) {
            oooO0OO = new OooO0OO();
            fragmentManager.beginTransaction().add(oooO0OO, "on_act_result_event_dispatcher").commitAllowingStateLoss();
            fragmentManager.executePendingTransactions();
        }
        this.f19OooO00o = oooO0OO;
    }
}
