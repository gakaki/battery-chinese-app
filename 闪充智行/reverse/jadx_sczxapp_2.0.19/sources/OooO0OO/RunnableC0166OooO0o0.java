package OooO0oO;

import android.util.Log;
import com.xtao.barcodescan.ui.ScanPreviewActivity;
import com.xtao.barcodescan.view.ScanResultPointView;
import java.util.ArrayList;

/* JADX INFO: renamed from: OooO0oO.OooO0o0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class RunnableC0166OooO0o0 implements Runnable {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ArrayList f61OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public final /* synthetic */ OooO0o f62OooO0O0;

    public RunnableC0166OooO0o0(OooO0o oooO0o, ArrayList arrayList) {
        this.f62OooO0O0 = oooO0o;
        this.f61OooO00o = arrayList;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Log.d("ttttt", "decodeAbleBitmap w:" + this.f62OooO0O0.f60OooO0O0.f63OooO00o.f64OooO00o.getWidth() + "  h:" + this.f62OooO0O0.f60OooO0O0.f63OooO00o.f64OooO00o.getHeight());
        Log.d("ttttt", "result_point_view w:" + this.f62OooO0O0.f60OooO0O0.f63OooO00o.f65OooO0O0.f574OooO0o.getWidth() + "  h:" + this.f62OooO0O0.f60OooO0O0.f63OooO00o.f65OooO0O0.f574OooO0o.getHeight());
        ScanPreviewActivity scanPreviewActivity = this.f62OooO0O0.f60OooO0O0.f63OooO00o.f65OooO0O0;
        ScanResultPointView scanResultPointView = scanPreviewActivity.f577OooO0oo;
        scanPreviewActivity.f574OooO0o.getWidth();
        int height = this.f62OooO0O0.f60OooO0O0.f63OooO00o.f65OooO0O0.f574OooO0o.getHeight();
        scanResultPointView.OooOOOO = true;
        scanResultPointView.OooOOOo = height;
        RunnableC0168OooO0oo runnableC0168OooO0oo = this.f62OooO0O0.f60OooO0O0.f63OooO00o;
        runnableC0168OooO0oo.f65OooO0O0.f577OooO0oo.OooO00o(runnableC0168OooO0oo.f64OooO00o, this.f61OooO00o);
        this.f62OooO0O0.f60OooO0O0.f63OooO00o.f65OooO0O0.f577OooO0oo.setVisibility(0);
    }
}
