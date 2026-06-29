package OooO;

import OooO0oO.C0164OooO0OO;
import android.content.Intent;
import android.view.View;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.JSONObject;
import com.google.mlkit.vision.barcode.common.Barcode;
import com.xtao.barcodescan.ui.ScanPreviewActivity;
import com.xtao.barcodescan.view.ScanResultPointView;
import java.lang.ref.WeakReference;

/* JADX INFO: renamed from: OooO.OooO0oO, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class ViewOnClickListenerC0153OooO0oO implements View.OnClickListener {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final /* synthetic */ Barcode f10OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public final /* synthetic */ ScanResultPointView f11OooO0O0;

    public ViewOnClickListenerC0153OooO0oO(ScanResultPointView scanResultPointView, Barcode barcode) {
        this.f11OooO0O0 = scanResultPointView;
        this.f10OooO00o = barcode;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        InterfaceC0154OooO0oo interfaceC0154OooO0oo = this.f11OooO0O0.f590OooO0OO;
        if (interfaceC0154OooO0oo != null) {
            Barcode barcode = this.f10OooO00o;
            C0164OooO0OO c0164OooO0OO = (C0164OooO0OO) interfaceC0154OooO0oo;
            JSONArray jSONArray = new JSONArray();
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("codeType", (Object) Integer.valueOf(barcode.getFormat()));
                jSONObject.put("codeValue", (Object) barcode.getDisplayValue());
                jSONObject.put("valueType", (Object) Integer.valueOf(barcode.getValueType()));
                jSONArray.add(jSONObject);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            ScanPreviewActivity scanPreviewActivity = c0164OooO0OO.f58OooO00o;
            String jSONString = jSONArray.toJSONString();
            WeakReference weakReference = ScanPreviewActivity.OooOO0O;
            scanPreviewActivity.getClass();
            Intent intent = new Intent();
            intent.putExtra("INTENT_KEY_RESULT_SUCCESS", jSONString);
            scanPreviewActivity.setResult(0, intent);
            scanPreviewActivity.OooO00o();
        }
    }
}
