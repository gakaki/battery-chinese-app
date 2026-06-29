package OooO0oO;

import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import com.xtao.barcodescan.ui.ScanPreviewActivity;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class OooOO0 implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ScanPreviewActivity f66OooO00o;

    public OooOO0(ScanPreviewActivity scanPreviewActivity) {
        this.f66OooO00o = scanPreviewActivity;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        ScanPreviewActivity scanPreviewActivity = this.f66OooO00o;
        WeakReference weakReference = ScanPreviewActivity.OooOO0O;
        scanPreviewActivity.getClass();
        Intent intent = new Intent();
        intent.addFlags(268435456);
        intent.setAction("android.settings.APPLICATION_DETAILS_SETTINGS");
        intent.setData(Uri.fromParts("package", scanPreviewActivity.getPackageName(), null));
        scanPreviewActivity.startActivity(intent);
    }
}
