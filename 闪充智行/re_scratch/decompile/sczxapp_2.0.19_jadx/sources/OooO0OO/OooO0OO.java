package OooO0Oo;

import android.app.Fragment;
import android.content.Intent;
import android.os.Bundle;
import android.util.SparseArray;

/* JADX INFO: loaded from: classes.dex */
public final class OooO0OO extends Fragment {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final SparseArray f20OooO00o = new SparseArray();

    public final void OooO00o(Intent intent, OooO0O0 oooO0O0) {
        this.f20OooO00o.put(oooO0O0.hashCode(), oooO0O0);
        startActivityForResult(intent, oooO0O0.hashCode());
    }

    @Override // android.app.Fragment
    public final void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        OooO0O0 oooO0O0 = (OooO0O0) this.f20OooO00o.get(i);
        this.f20OooO00o.remove(i);
        if (oooO0O0 != null) {
            oooO0O0.onActivityResult(i2, intent);
        }
    }

    @Override // android.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setRetainInstance(true);
    }
}
