package OooO0oO;

import com.google.android.gms.tasks.OnSuccessListener;
import java.util.List;

/* JADX INFO: renamed from: OooO0oO.OooO0oO, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0167OooO0oO implements OnSuccessListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ RunnableC0168OooO0oo f63OooO00o;

    public C0167OooO0oO(RunnableC0168OooO0oo runnableC0168OooO0oo) {
        this.f63OooO00o = runnableC0168OooO0oo;
    }

    @Override // com.google.android.gms.tasks.OnSuccessListener
    public final void onSuccess(Object obj) {
        this.f63OooO00o.f65OooO0O0.runOnUiThread(new OooO0o(this, (List) obj));
    }
}
