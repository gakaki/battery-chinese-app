package OooO0O0;

import android.graphics.Bitmap;
import com.google.android.gms.tasks.OnSuccessListener;
import com.google.mlkit.vision.barcode.common.Barcode;
import com.xtao.barcodescan.module.BarcodeScan;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class OooO0OO implements OnSuccessListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ Bitmap f13OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public final /* synthetic */ C0155OooO0Oo f14OooO0O0;

    public OooO0OO(C0155OooO0Oo c0155OooO0Oo, Bitmap bitmap) {
        this.f14OooO0O0 = c0155OooO0Oo;
        this.f13OooO00o = bitmap;
    }

    @Override // com.google.android.gms.tasks.OnSuccessListener
    public final void onSuccess(Object obj) {
        List<Barcode> list = (List) obj;
        if (list.size() != 0 && this.f14OooO0O0.f17OooO0OO) {
            this.f14OooO0O0.f17OooO0OO = false;
            ArrayList arrayList = new ArrayList();
            for (Barcode barcode : list) {
                barcode.getDisplayValue();
                barcode.getRawValue();
                if (!BarcodeScan.codeFormats.isEmpty() && BarcodeScan.codeFormats.contains(Integer.valueOf(barcode.getFormat()))) {
                    arrayList.add(barcode);
                }
            }
            if (BarcodeScan.codeFormats.isEmpty()) {
                OooO0OO.OooO00o oooO00o = this.f14OooO0O0.f15OooO00o;
                if (oooO00o != null) {
                    oooO00o.OooO00o(this.f13OooO00o, list);
                }
            } else if (arrayList.isEmpty()) {
                this.f14OooO0O0.f17OooO0OO = true;
                return;
            } else {
                OooO0OO.OooO00o oooO00o2 = this.f14OooO0O0.f15OooO00o;
                if (oooO00o2 != null) {
                    oooO00o2.OooO00o(this.f13OooO00o, arrayList);
                }
            }
            arrayList.clear();
        }
    }
}
