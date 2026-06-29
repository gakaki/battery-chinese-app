package com.xtao.barcodescan.module;

import OooO0Oo.C0156OooO00o;
import OooO0o.OooO00o;
import OooO0o.OooO0O0;
import OooO0o.OooO0OO;
import android.R;
import android.app.Activity;
import android.content.Intent;
import android.text.TextUtils;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.ui.component.WXImage;
import com.xtao.barcodescan.ui.ScanPreviewActivity;
import java.util.HashSet;
import java.util.Objects;

/* JADX INFO: loaded from: classes2.dex */
public class BarcodeScan {
    private static final String TAG = "BarcodeScan";
    public static volatile HashSet<Integer> codeFormats = new HashSet<>();
    private ScanResultCallback mCallbackScanResult;

    public void scanBarCode(Activity activity, JSONObject jSONObject, final ScanResultCallback scanResultCallback) {
        Boolean bool;
        Objects.toString(jSONObject);
        this.mCallbackScanResult = scanResultCallback;
        Boolean bool2 = jSONObject.getBoolean("showVibrate");
        if (bool2 == null) {
            bool2 = Boolean.FALSE;
        }
        Boolean bool3 = bool2;
        Boolean bool4 = jSONObject.getBoolean("showBeep");
        if (bool4 == null) {
            bool4 = Boolean.TRUE;
        }
        Boolean bool5 = bool4;
        Boolean bool6 = jSONObject.getBoolean("showPhotoAlbum");
        if (bool6 == null) {
            bool6 = Boolean.TRUE;
        }
        Boolean bool7 = bool6;
        Boolean bool8 = jSONObject.getBoolean("photoAlbumPickEnable");
        if (bool8 == null) {
            bool8 = Boolean.FALSE;
        }
        Boolean bool9 = bool8;
        Boolean bool10 = jSONObject.getBoolean("showLightController");
        if (bool10 == null) {
            bool10 = Boolean.TRUE;
        }
        Boolean bool11 = bool10;
        Boolean bool12 = jSONObject.getBoolean("supportZoom");
        if (bool12 == null) {
            bool12 = Boolean.FALSE;
        }
        Boolean bool13 = bool12;
        String string = jSONObject.getString("scanColor");
        String str = TextUtils.isEmpty(string) ? "#FF0000" : string;
        String string2 = jSONObject.getString("supportedFormats");
        codeFormats.clear();
        if (!TextUtils.isEmpty(string2)) {
            String[] strArrSplit = string2.split("#");
            int length = strArrSplit.length;
            int i = 0;
            while (i < length) {
                try {
                    bool = bool3;
                    try {
                        codeFormats.add(Integer.valueOf(Integer.parseInt(strArrSplit[i])));
                    } catch (Exception e) {
                        e = e;
                        e.printStackTrace();
                        codeFormats.clear();
                    }
                } catch (Exception e2) {
                    e = e2;
                    bool = bool3;
                }
                i++;
                bool3 = bool;
            }
        }
        Boolean bool14 = bool3;
        String string3 = jSONObject.getString("hintText");
        if (TextUtils.isEmpty(string3)) {
            string3 = "请扫二维码/条形码";
        }
        String string4 = jSONObject.getString("hintTextColor");
        String str2 = TextUtils.isEmpty(string4) ? "#FF0000" : string4;
        int integer = jSONObject.getInteger("hintTextSize");
        if (integer == null) {
            integer = 14;
        }
        Boolean bool15 = jSONObject.getBoolean("useScanStarPoint");
        if (bool15 == null) {
            bool15 = Boolean.FALSE;
        }
        Integer integer2 = jSONObject.getInteger("starPointScanLineColumn");
        if (integer2 == null) {
            integer2 = 30;
        }
        Integer integer3 = jSONObject.getInteger("starPointScanLineHeight");
        if (integer3 == null) {
            integer3 = 300;
        }
        Integer num = integer;
        Boolean bool16 = jSONObject.getBoolean("fullScreenScan");
        if (bool16 == null) {
            bool16 = Boolean.FALSE;
        }
        Boolean bool17 = bool16;
        String string5 = jSONObject.getString("lightOnHintText");
        if (TextUtils.isEmpty(string5)) {
            string5 = "打开闪光灯";
        }
        String string6 = jSONObject.getString("lightOffHintText");
        if (TextUtils.isEmpty(string6)) {
            string6 = "关闭闪光灯";
        }
        if (activity != null) {
            OooO00o oooO00o = new OooO00o();
            oooO00o.f24OooO0OO = bool14.booleanValue();
            oooO00o.f23OooO0O0 = bool5.booleanValue();
            oooO00o.f22OooO00o = bool7.booleanValue();
            oooO00o.OooOOo = bool9.booleanValue();
            oooO00o.OooOO0 = bool11.booleanValue();
            oooO00o.OooOO0o = str2;
            oooO00o.OooOOO0 = num.intValue();
            oooO00o.OooOO0O = string3;
            oooO00o.f25OooO0Oo = str;
            oooO00o.OooOOOO = bool13.booleanValue();
            oooO00o.f27OooO0o0 = bool15.booleanValue() ? OooO0O0.Grid : OooO0O0.Line;
            oooO00o.f29OooO0oo = integer2.intValue();
            oooO00o.f21OooO = integer3.intValue();
            oooO00o.OooOOO = bool17.booleanValue();
            oooO00o.OooOOo0 = string6;
            oooO00o.OooOOOo = string5;
            OooO0OO oooO0OO = new OooO0OO(oooO00o);
            OooO0Oo.OooO0O0 oooO0O0 = new OooO0Oo.OooO0O0() { // from class: com.xtao.barcodescan.module.BarcodeScan.1
                @Override // OooO0Oo.OooO0O0
                public void onActivityResult(int i2, Intent intent) {
                    if (i2 == 0) {
                        String stringExtra = intent.getStringExtra("INTENT_KEY_RESULT_SUCCESS");
                        JSONObject jSONObject2 = new JSONObject();
                        jSONObject2.put("statusCode", (Object) WXImage.SUCCEED);
                        jSONObject2.put("scanResults", (Object) JSONArray.parseArray(stringExtra));
                        scanResultCallback.onResult(jSONObject2.toJSONString());
                        return;
                    }
                    if (i2 == 1) {
                        String stringExtra2 = intent.getStringExtra("INTENT_KEY_RESULT_ERROR");
                        JSONObject jSONObject3 = new JSONObject();
                        jSONObject3.put("statusCode", (Object) stringExtra2);
                        scanResultCallback.onResult(jSONObject3.toJSONString());
                        return;
                    }
                    if (i2 != 2) {
                        return;
                    }
                    JSONObject jSONObject4 = new JSONObject();
                    jSONObject4.put("statusCode", (Object) "canceled");
                    scanResultCallback.onResult(jSONObject4.toJSONString());
                }
            };
            Intent intent = new Intent(activity.getApplicationContext(), (Class<?>) ScanPreviewActivity.class);
            intent.putExtra("INTENT_KEY_CONFIG_MODEL", oooO0OO);
            new C0156OooO00o(activity).f19OooO00o.OooO00o(intent, oooO0O0);
            activity.overridePendingTransition(oooO0OO.f33OooO, R.anim.fade_out);
        }
    }

    public void scanBarCode(final Activity activity, final String str, final ScanResultCallback scanResultCallback) {
        activity.runOnUiThread(new Runnable() { // from class: com.xtao.barcodescan.module.BarcodeScan.2
            @Override // java.lang.Runnable
            public void run() {
                BarcodeScan.this.scanBarCode(activity, JSONObject.parseObject(str), scanResultCallback);
            }
        });
    }
}
