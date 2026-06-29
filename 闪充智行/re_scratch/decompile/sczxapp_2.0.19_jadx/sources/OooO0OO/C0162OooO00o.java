package OooO0oO;

import android.content.Intent;
import android.graphics.Bitmap;
import android.util.Log;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.JSONObject;
import com.google.mlkit.vision.barcode.common.Barcode;
import com.xtao.barcodescan.ui.ScanPreviewActivity;
import com.xtao.barcodescan.view.ScanResultPointView;
import java.util.List;

/* JADX INFO: renamed from: OooO0oO.OooO00o, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0162OooO00o implements OooO0OO.OooO00o {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ ScanPreviewActivity f56OooO00o;

    public C0162OooO00o(ScanPreviewActivity scanPreviewActivity) {
        this.f56OooO00o = scanPreviewActivity;
    }

    @Override // OooO0OO.OooO00o
    public final void OooO00o(Bitmap bitmap, List list) {
        ScanResultPointView scanResultPointView = this.f56OooO00o.f577OooO0oo;
        scanResultPointView.OooOOOO = false;
        scanResultPointView.OooOOOo = 0;
        scanResultPointView.OooO00o(bitmap, list);
        this.f56OooO00o.f577OooO0oo.setVisibility(0);
        if (list.size() == 1) {
            ((Barcode) list.get(0)).toString();
            Barcode barcode = (Barcode) list.get(0);
            JSONArray jSONArray = new JSONArray();
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("codeType", (Object) Integer.valueOf(barcode.getFormat()));
                jSONObject.put("codeValue", (Object) barcode.getDisplayValue());
                jSONObject.put("valueType", (Object) Integer.valueOf(barcode.getValueType()));
                jSONArray.add(jSONObject);
            } catch (JSONException e) {
                Log.e("xt-log".concat(C0162OooO00o.class.getName()), "e:" + e.getLocalizedMessage());
            }
            ScanPreviewActivity scanPreviewActivity = this.f56OooO00o;
            String jSONString = jSONArray.toJSONString();
            scanPreviewActivity.getClass();
            Intent intent = new Intent();
            intent.putExtra("INTENT_KEY_RESULT_SUCCESS", jSONString);
            scanPreviewActivity.setResult(0, intent);
            scanPreviewActivity.OooO00o();
        }
    }
}
