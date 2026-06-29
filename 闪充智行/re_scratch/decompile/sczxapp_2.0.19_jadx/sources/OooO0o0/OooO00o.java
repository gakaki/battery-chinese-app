package OooO0O0;

import android.util.Log;
import com.google.android.gms.tasks.OnFailureListener;

/* JADX INFO: loaded from: classes.dex */
public final class OooO00o implements OnFailureListener {
    @Override // com.google.android.gms.tasks.OnFailureListener
    public final void onFailure(Exception exc) {
        Log.e("======", "onFailure---:" + exc.toString());
    }
}
