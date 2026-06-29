package OooO0oO;

import android.content.Intent;
import android.util.Log;
import android.widget.Toast;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.JSONObject;
import com.google.mlkit.vision.barcode.common.Barcode;
import com.xtao.barcodescan.module.BarcodeScan;
import com.xtao.barcodescan.ui.ScanPreviewActivity;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class OooO0o implements Runnable {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ List f59OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public final /* synthetic */ C0167OooO0oO f60OooO0O0;

    public OooO0o(C0167OooO0oO c0167OooO0oO, List list) {
        this.f60OooO0O0 = c0167OooO0oO;
        this.f59OooO00o = list;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Log.e("======", "barcodes.size():" + this.f59OooO00o.size());
        if (this.f59OooO00o.size() == 0) {
            this.f60OooO0O0.f63OooO00o.f65OooO0O0.f573OooO0Oo.OooOO0.f17OooO0OO = true;
            Toast.makeText(this.f60OooO0O0.f63OooO00o.f65OooO0O0.f570OooO00o, "未找到二维码或者条形码", 0).show();
            return;
        }
        ArrayList<Barcode> arrayList = new ArrayList();
        for (Barcode barcode : this.f59OooO00o) {
            barcode.getDisplayValue();
            barcode.getRawValue();
            if (BarcodeScan.codeFormats.isEmpty() || BarcodeScan.codeFormats.contains(Integer.valueOf(barcode.getFormat()))) {
                arrayList.add(barcode);
            }
        }
        if (this.f60OooO0O0.f63OooO00o.f65OooO0O0.f572OooO0OO.OooOo00 && arrayList.size() >= 2) {
            this.f60OooO0O0.f63OooO00o.f65OooO0O0.runOnUiThread(new RunnableC0166OooO0o0(this, arrayList));
            return;
        }
        JSONArray jSONArray = new JSONArray();
        for (Barcode barcode2 : arrayList) {
            Log.e("======", "value:" + barcode2.getDisplayValue());
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("codeType", (Object) Integer.valueOf(barcode2.getFormat()));
                jSONObject.put("codeValue", (Object) barcode2.getDisplayValue());
                jSONObject.put("valueType", (Object) Integer.valueOf(barcode2.getValueType()));
                jSONArray.add(jSONObject);
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        ScanPreviewActivity scanPreviewActivity = this.f60OooO0O0.f63OooO00o.f65OooO0O0;
        String jSONString = jSONArray.toJSONString();
        scanPreviewActivity.getClass();
        Intent intent = new Intent();
        intent.putExtra("INTENT_KEY_RESULT_SUCCESS", jSONString);
        scanPreviewActivity.setResult(0, intent);
        scanPreviewActivity.OooO00o();
    }
}
