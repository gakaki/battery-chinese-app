package OooO0oO;

import android.util.Log;
import com.google.android.gms.tasks.OnFailureListener;

/* JADX INFO: renamed from: OooO0oO.OooO0Oo, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0165OooO0Oo implements OnFailureListener {
    @Override // com.google.android.gms.tasks.OnFailureListener
    public final void onFailure(Exception exc) {
        Log.e("======", "onFailure---:" + exc.toString());
    }
}
